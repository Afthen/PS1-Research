#!/usr/bin/env python3
"""Empirically optimize RRL table column ratios from a Typst-generated PDF.

Requires PyMuPDF. Example:
  python scripts/optimize-rrl-columns.py revised_proposal.pdf --start-page 12 --end-page 16

The optimizer detects three-column table grids, measures rendered words and row
geometry, calibrates natural word spacing against the current PDF, then searches
column-width allocations for the minimum aggregate predicted row height. The
result is a layout candidate that must still be compiled and visually checked.
"""
from __future__ import annotations

import argparse
import collections
import statistics
from pathlib import Path

try:
    import fitz
except ImportError as exc:
    raise SystemExit(
        "Missing dependency: install with "
        "`pip install -r scripts/requirements-layout.txt`."
    ) from exc


def line_segments(page):
    horizontal = []
    vertical = []
    for drawing in page.get_drawings():
        for item in drawing.get("items", []):
            if item[0] != "l":
                continue
            a, b = item[1], item[2]
            if abs(a.y - b.y) < 0.15 and abs(a.x - b.x) > 400:
                horizontal.append((round(a.y, 2), min(a.x, b.x), max(a.x, b.x)))
            elif abs(a.x - b.x) < 0.15 and abs(a.y - b.y) > 100:
                vertical.append((round(a.x, 2), min(a.y, b.y), max(a.y, b.y)))
    return horizontal, vertical


def cluster_count(values, tolerance=2.0):
    groups = []
    for value in sorted(values):
        if not groups or value - groups[-1][-1] > tolerance:
            groups.append([value])
        else:
            groups[-1].append(value)
    return len(groups)


def detect_table_chunks(document, start_page, end_page):
    chunks = []
    for page_index in range(start_page - 1, min(end_page, len(document))):
        page = document[page_index]
        horizontal, vertical = line_segments(page)
        grouped = collections.defaultdict(list)
        for x, y0, y1 in vertical:
            grouped[(round(y0, 1), round(y1, 1))].append(x)
        for (y0, y1), xs in grouped.items():
            xs = sorted(set(round(x, 2) for x in xs))
            if len(xs) != 4 or xs[-1] - xs[0] < 400:
                continue
            ys = sorted({
                y for y, x0, x1 in horizontal
                if abs(x0 - xs[0]) < 1 and abs(x1 - xs[-1]) < 1
                and y0 - 1 <= y <= y1 + 1
            })
            if len(ys) < 2:
                continue
            rows = []
            page_words = page.get_text("words")
            for ya, yb in zip(ys[:-1], ys[1:]):
                cells = []
                for x0, x1 in zip(xs[:-1], xs[1:]):
                    selected = [
                        word for word in page_words
                        if x0 + 2 <= (word[0] + word[2]) / 2 <= x1 - 2
                        and ya + 2 <= (word[1] + word[3]) / 2 <= yb - 2
                    ]
                    selected.sort(key=lambda word: ((word[1] + word[3]) / 2, word[0]))
                    cells.append(selected)
                rows.append({"bounds": (ya, yb), "cells": cells})
            chunks.append({"page": page_index + 1, "xs": xs, "rows": rows})
    return sorted(
        chunks,
        key=lambda chunk: (chunk["page"], chunk["xs"][0], chunk["rows"][0]["bounds"][0]),
    )


def fit_row_metrics(chunks):
    points = []
    for chunk in chunks:
        for row in chunk["rows"]:
            actual = max(
                cluster_count([(word[1] + word[3]) / 2 for word in cell])
                for cell in row["cells"]
            )
            ya, yb = row["bounds"]
            points.append((actual, yb - ya))
    mean_lines = statistics.mean(lines for lines, _ in points)
    mean_height = statistics.mean(height for _, height in points)
    denominator = sum((lines - mean_lines) ** 2 for lines, _ in points)
    line_height = sum(
        (lines - mean_lines) * (height - mean_height)
        for lines, height in points
    ) / denominator
    vertical_padding = mean_height - line_height * mean_lines
    return line_height, vertical_padding


def make_word_widths(chunks):
    widths = collections.defaultdict(list)
    for chunk in chunks:
        for row in chunk["rows"]:
            for cell in row["cells"]:
                for word in cell:
                    widths[word[4]].append(word[2] - word[0])
    return {word: statistics.median(values) for word, values in widths.items()}


def wrapped_lines(words, usable_width, widths, space_width):
    if not words:
        return 0
    lines = 1
    used = 0.0
    for word in words:
        width = widths.get(word[4], max(4.0, len(word[4]) * 5.0))
        if used == 0:
            used = width
        elif used + space_width + width <= usable_width:
            used += space_width + width
        else:
            lines += 1
            used = width
    return lines


def predicted_height(chunks, column_widths, widths, space_width, line_height, inset_sum):
    total = 0.0
    for chunk in chunks:
        for row in chunk["rows"]:
            lines = [
                wrapped_lines(cell, column_widths[index] - inset_sum, widths, space_width)
                for index, cell in enumerate(row["cells"])
            ]
            total += max(lines) * line_height + inset_sum
    return total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path)
    parser.add_argument("--start-page", type=int, default=12, help="First PDF page (1-based).")
    parser.add_argument("--end-page", type=int, default=16, help="Last PDF page (1-based).")
    parser.add_argument("--min-first", type=float, default=70)
    parser.add_argument("--max-first", type=float, default=150)
    parser.add_argument("--min-second", type=float, default=130)
    parser.add_argument("--max-second", type=float, default=250)
    parser.add_argument("--min-third", type=float, default=130)
    parser.add_argument("--step", type=float, default=1)
    parser.add_argument("--space-min", type=float, default=2)
    parser.add_argument("--space-max", type=float, default=6)
    parser.add_argument("--space-step", type=float, default=0.1)
    parser.add_argument("--fr-total", type=float, default=6.0)
    args = parser.parse_args()

    document = fitz.open(args.pdf)
    chunks = detect_table_chunks(document, args.start_page, args.end_page)
    if not chunks:
        raise SystemExit("No matching three-column table grids found in the selected page range.")

    total_width = statistics.mean(
        chunk["xs"][-1] - chunk["xs"][0] for chunk in chunks
    )
    current_widths = [
        statistics.mean(chunk["xs"][index + 1] - chunk["xs"][index] for chunk in chunks)
        for index in range(3)
    ]
    widths = make_word_widths(chunks)
    line_height, inset_sum = fit_row_metrics(chunks)

    # Calibrate natural word-space width by matching current PDF line wraps.
    actual_cells = [
        cell for chunk in chunks for row in chunk["rows"] for cell in row["cells"]
    ]
    actual_counts = [
        cluster_count([(word[1] + word[3]) / 2 for word in cell])
        for cell in actual_cells
    ]
    calibration = []
    space_steps = int(round((args.space_max - args.space_min) / args.space_step))
    for index in range(space_steps + 1):
        space = args.space_min + index * args.space_step
        predicted = []
        for chunk in chunks:
            for row in chunk["rows"]:
                predicted.extend(
                    wrapped_lines(cell, current_widths[column] - inset_sum, widths, space)
                    for column, cell in enumerate(row["cells"])
                )
        mismatch = sum(actual != estimate for actual, estimate in zip(actual_counts, predicted))
        calibration.append((mismatch, space))
    mismatch, space_width = min(calibration)

    current_height = predicted_height(
        chunks, current_widths, widths, space_width, line_height, inset_sum
    )
    best = None
    first_steps = int(round((args.max_first - args.min_first) / args.step))
    second_steps = int(round((args.max_second - args.min_second) / args.step))
    for first_index in range(first_steps + 1):
        first = args.min_first + first_index * args.step
        for second_index in range(second_steps + 1):
            second = args.min_second + second_index * args.step
            third = total_width - first - second
            if third < args.min_third:
                continue
            candidate = (first, second, third)
            height = predicted_height(
                chunks, candidate, widths, space_width, line_height, inset_sum
            )
            if best is None or height < best[0]:
                best = (height, candidate)
    if best is None:
        raise SystemExit("No candidate met the requested minimum column widths.")

    best_height, best_widths = best
    fr = tuple(width / total_width * args.fr_total for width in best_widths)
    current_fr = tuple(width / total_width * args.fr_total for width in current_widths)
    reduction = current_height - best_height
    print(f"Detected table chunks: {len(chunks)} across pages {args.start_page}-{args.end_page}")
    print(f"Measured table width: {total_width:.2f} pt")
    print(f"Derived line height: {line_height:.2f} pt; vertical cell padding: {inset_sum:.2f} pt")
    print(f"Calibrated word-space: {space_width:.2f} pt; wrap mismatches: {mismatch}/{len(actual_cells)}")
    print(f"Current widths: {tuple(round(value, 2) for value in current_widths)} pt; fr={tuple(round(value, 3) for value in current_fr)}")
    print(f"Best widths:    {tuple(round(value, 2) for value in best_widths)} pt; fr={tuple(round(value, 3) for value in fr)}")
    print(f"Predicted aggregate row height: {current_height:.2f} -> {best_height:.2f} pt ({reduction:.2f} pt, {100 * reduction / current_height:.2f}% reduction)")
    print("This text-wrap model is a candidate selector, not a substitute for compiling and visually inspecting the candidate PDF.")


if __name__ == "__main__":
    main()
