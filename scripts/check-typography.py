#!/usr/bin/env python3
"""Rendered-PDF regression checks for the manuscript cover and native Figure 1."""

from __future__ import annotations

import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path


def local_name(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def descendants(element: ET.Element, name: str):
    return [node for node in element.iter() if local_name(node.tag) == name]


def text_of_line(line: ET.Element) -> str:
    return " ".join((word.text or "").strip() for word in descendants(line, "word")).strip()


def line_geometry(line: ET.Element):
    return tuple(float(line.attrib[key]) for key in ("xMin", "yMin", "xMax", "yMax"))


def read_pages(pdf: Path):
    if not pdf.is_file() or pdf.stat().st_size == 0:
        raise SystemExit(f"Typography check: missing or empty PDF: {pdf}")
    result = subprocess.run(
        ["pdftotext", "-bbox-layout", str(pdf), "-"],
        check=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        encoding="utf-8",
    )
    root = ET.fromstring(result.stdout)
    return descendants(root, "page")


def page_lines(page: ET.Element):
    return [
        (text_of_line(line), line_geometry(line))
        for line in descendants(page, "line")
        if text_of_line(line)
    ]


def require(condition: bool, message: str):
    if not condition:
        raise SystemExit(f"Typography regression: {message}")


def check_cover(manuscript: Path):
    pages = read_pages(manuscript)
    require(bool(pages), "manuscript PDF has no pages")
    lines = page_lines(pages[0])

    expected = [
        "REPUBLIC OF THE PHILIPPINES",
        'EULOGIO "AMANG" RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY',
        "Nagtahan, Sampaloc, Manila 1008",
        "COLLEGE OF ENGINEERING",
    ]
    found = [text for text, _ in lines if text in expected]
    require(found == expected, f"cover masthead is not exactly four ordered lines: {found!r}")

    masthead_geometry = [
        geometry for text, geometry in lines if text in expected
    ]
    baseline_steps = [
        masthead_geometry[i + 1][1] - masthead_geometry[i][1]
        for i in range(3)
    ]
    require(
        min(baseline_steps) >= 13.5 and max(baseline_steps) - min(baseline_steps) <= 0.25,
        f"masthead line rhythm is inconsistent: {baseline_steps!r} pt",
    )

    blocks = descendants(pages[0], "block")
    title_block = None
    for block in blocks:
        block_lines = [
            (text_of_line(line), line_geometry(line))
            for line in descendants(block, "line")
            if text_of_line(line)
        ]
        combined = " ".join(text for text, _ in block_lines)
        if combined.startswith("DESIGN, FABRICATION") and "SHAFT POWER" in combined:
            title_block = block_lines
            break
    require(title_block is not None, "wrapped bold cover title was not found")
    title_steps = [
        title_block[i + 1][1][1] - title_block[i][1][1]
        for i in range(len(title_block) - 1)
    ]
    title_gaps = [
        title_block[i + 1][1][1] - title_block[i][1][3]
        for i in range(len(title_block) - 1)
    ]
    require(len(title_block) >= 2, "cover title no longer wraps; regression fixture is ineffective")
    require(
        min(title_steps) >= 14.5 and min(title_gaps) >= 0,
        f"wrapped bold title lines collide or have insufficient leading: steps={title_steps!r}, gaps={title_gaps!r}",
    )
    return pages


def check_no_line_collisions(page: ET.Element, label: str):
    records = page_lines(page)
    for i, (left_text, left) in enumerate(records):
        for right_text, right in records[i + 1 :]:
            x_overlap = min(left[2], right[2]) - max(left[0], right[0])
            y_overlap = min(left[3], right[3]) - max(left[1], right[1])
            if x_overlap > 2 and y_overlap > 0.5:
                raise SystemExit(
                    f"Typography regression: overlapping rendered lines on {label}: "
                    f"{left_text!r} / {right_text!r} (overlap {y_overlap:.2f} pt)"
                )


def check_schematic(manuscript_pages, chapter_iii: Path):
    main_index = next(
        (
            i for i, page in enumerate(manuscript_pages)
            if any(text == "DECLARED SYSTEM BOUNDARY" for text, _ in page_lines(page))
        ),
        None,
    )
    require(main_index is not None, "native schematic is missing from the manuscript PDF")
    check_no_line_collisions(manuscript_pages[main_index], f"manuscript page {main_index + 1}")

    chapter_pages = read_pages(chapter_iii)
    chapter_index = next(
        (
            i for i, page in enumerate(chapter_pages)
            if any(text == "DECLARED SYSTEM BOUNDARY" for text, _ in page_lines(page))
        ),
        None,
    )
    require(chapter_index is not None, "native schematic is missing from the generated Chapter III PDF")
    page = chapter_pages[chapter_index]
    lines = page_lines(page)
    check_no_line_collisions(page, f"Chapter III page {chapter_index + 1}")

    caption = [
        geometry for text, geometry in lines
        if text.startswith("Figure 1:") or (
            caption_started(lines, text) and False
        )
    ]
    caption_block = next(
        (
            block for block in descendants(page, "block")
            if any(text_of_line(line).startswith("Figure 1:") for line in descendants(block, "line"))
        ),
        None,
    )
    require(caption_block is not None, "Chapter III Figure 1 caption is missing")
    caption_lines = [
        line_geometry(line)
        for line in descendants(caption_block, "line")
        if text_of_line(line)
    ]
    footer = [
        geometry for text, geometry in lines
        if text.startswith("Page ")
    ]
    require(bool(caption_lines) and bool(footer), "Chapter III figure caption or page footer is missing")
    require(
        caption_lines[-1][3] + 6 <= footer[0][1],
        "Chapter III schematic caption collides with the page-number footer",
    )


def caption_started(_lines, _text):
    # Kept deliberately inert; caption grouping is handled from the PDF block below.
    return False


def main():
    if len(sys.argv) != 3:
        raise SystemExit("Usage: check-typography.py MANUSCRIPT.pdf CHAPTER-III.pdf")
    manuscript = Path(sys.argv[1])
    chapter_iii = Path(sys.argv[2])
    manuscript_pages = check_cover(manuscript)
    check_schematic(manuscript_pages, chapter_iii)
    print("Rendered typography checks passed: four-line masthead, non-colliding bold title, and native schematic fit.")


if __name__ == "__main__":
    main()
