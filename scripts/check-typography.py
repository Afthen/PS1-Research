#!/usr/bin/env python3
"""Rendered-PDF regression checks for the manuscript cover and native Figure 1."""

from __future__ import annotations

import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

# Poppler reports the masthead text boxes at a 14 pt pitch with a 1 pt
# glyph-box gap for the pinned Typst 0.15.1 / Poppler build. The tolerance
# allows only PDF-coordinate rounding, not a different layout.
MASTHEAD_PITCH_PT = 14.0
MASTHEAD_GAP_PT = 1.0
TITLE_PITCH_PT = 16.0
PITCH_TOLERANCE_PT = 0.25
GAP_TOLERANCE_PT = 0.25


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


def require_pitch(steps, expected: float, label: str):
    require(bool(steps), f"{label} has no inter-line pitch to verify")
    require(
        all(abs(step - expected) <= PITCH_TOLERANCE_PT for step in steps),
        f"{label} baseline pitch must be {expected:.2f} ± {PITCH_TOLERANCE_PT:.2f} pt; got {steps!r}",
    )


def require_nonoverlap(gaps, label: str):
    require(
        all(gap >= 0 for gap in gaps),
        f"{label} rendered text boxes overlap: {gaps!r} pt",
    )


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

    masthead_geometry = [geometry for text, geometry in lines if text in expected]
    masthead_steps = [
        masthead_geometry[i + 1][1] - masthead_geometry[i][1]
        for i in range(3)
    ]
    masthead_gaps = [
        masthead_geometry[i + 1][1] - masthead_geometry[i][3]
        for i in range(3)
    ]
    require_pitch(masthead_steps, MASTHEAD_PITCH_PT, "cover masthead")
    require_nonoverlap(masthead_gaps, "cover masthead")
    require(
        all(abs(gap - MASTHEAD_GAP_PT) <= GAP_TOLERANCE_PT for gap in masthead_gaps),
        f"cover masthead text-box gap must be {MASTHEAD_GAP_PT:.2f} ± {GAP_TOLERANCE_PT:.2f} pt; got {masthead_gaps!r}",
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
    require(len(title_block) >= 2, "cover title no longer wraps; regression fixture is ineffective")
    title_steps = [
        title_block[i + 1][1][1] - title_block[i][1][1]
        for i in range(len(title_block) - 1)
    ]
    title_gaps = [
        title_block[i + 1][1][1] - title_block[i][1][3]
        for i in range(len(title_block) - 1)
    ]
    require_pitch(title_steps, TITLE_PITCH_PT, "wrapped bold cover title")
    require_nonoverlap(title_gaps, "wrapped bold cover title")
    return pages


def caption_and_footer_texts(page: ET.Element):
    caption_texts = set()
    footer_texts = set()
    for block in descendants(page, "block"):
        texts = [text_of_line(line) for line in descendants(block, "line") if text_of_line(line)]
        if any(text.startswith("Figure 1:") for text in texts):
            caption_texts.update(texts)
        if any(text.startswith("Page ") or text.isdigit() for text in texts):
            footer_texts.update(texts)
    return caption_texts, footer_texts


def check_no_line_collisions(page: ET.Element, label: str):
    caption_texts, footer_texts = caption_and_footer_texts(page)
    records = [
        (text, geometry) for text, geometry in page_lines(page)
        if text not in caption_texts and text not in footer_texts
    ]
    for i, (left_text, left) in enumerate(records):
        for right_text, right in records[i + 1 :]:
            x_overlap = min(left[2], right[2]) - max(left[0], right[0])
            y_overlap = min(left[3], right[3]) - max(left[1], right[1])
            if x_overlap > 2 and y_overlap > 0.5:
                raise SystemExit(
                    f"Typography regression: overlapping rendered lines on {label}: "
                    f"{left_text!r} / {right_text!r} (overlap {y_overlap:.2f} pt)"
                )


def check_caption_footer_clearance(page: ET.Element, label: str):
    caption_block = next(
        (
            block for block in descendants(page, "block")
            if any(text_of_line(line).startswith("Figure 1:") for line in descendants(block, "line"))
        ),
        None,
    )
    footer_lines = [
        line_geometry(line)
        for line in descendants(page, "line")
        if text_of_line(line).startswith("Page ") or text_of_line(line).isdigit()
    ]
    caption_lines = [
        line_geometry(line)
        for line in descendants(caption_block, "line")
        if text_of_line(line)
    ] if caption_block is not None else []
    require(
        bool(caption_lines) and bool(footer_lines)
        and caption_lines[-1][3] + 3 <= footer_lines[0][1],
        f"{label} Figure 1 caption collides with the page-number footer",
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
    main_page = manuscript_pages[main_index]
    check_no_line_collisions(main_page, f"manuscript page {main_index + 1}")
    check_caption_footer_clearance(main_page, f"manuscript page {main_index + 1}")

    chapter_pages = read_pages(chapter_iii)
    chapter_index = next(
        (
            i for i, page in enumerate(chapter_pages)
            if any(text == "DECLARED SYSTEM BOUNDARY" for text, _ in page_lines(page))
        ),
        None,
    )
    require(chapter_index is not None, "native schematic is missing from the generated Chapter III PDF")
    chapter_page = chapter_pages[chapter_index]
    check_no_line_collisions(chapter_page, f"Chapter III page {chapter_index + 1}")
    check_caption_footer_clearance(chapter_page, f"Chapter III page {chapter_index + 1}")


def marked_run(lines, marker: str, all_markers: tuple[str, ...]):
    start = next((i for i, (text, _) in enumerate(lines) if text.startswith(marker)), None)
    require(start is not None, f"bold-wrap fixture is missing marker {marker!r}")
    end = next(
        (
            i for i in range(start + 1, len(lines))
            if any(lines[i][0].startswith(other) for other in all_markers)
        ),
        len(lines),
    )
    return lines[start:end]


def check_bold_wrap_fixture(fixture: Path):
    pages = read_pages(fixture)
    require(len(pages) == 1, f"bold-wrap fixture must render on exactly one page; got {len(pages)}")
    lines = page_lines(pages[0])
    markers = ("SINGLELINE:", "NARROWCASE:", "WIDECASE:")
    single = marked_run(lines, "SINGLELINE:", markers)
    narrow = marked_run(lines, "NARROWCASE:", markers)
    wide = marked_run(lines, "WIDECASE:", markers)

    require(len(single) == 1, f"single-line bold heading unexpectedly wrapped: {single!r}")
    require(len(narrow) > len(wide) >= 2, f"fixture widths did not produce distinct natural wrapping: narrow={len(narrow)}, wide={len(wide)}")
    block_gaps = [
        narrow[0][1][1] - single[-1][1][3],
        wide[0][1][1] - narrow[-1][1][3],
    ]
    require(
        all(gap >= 8.0 for gap in block_gaps),
        f"fixture test blocks collide or lack separation: {block_gaps!r} pt",
    )
    for label, run in (("narrow bold run", narrow), ("wide bold run", wide)):
        steps = [run[i + 1][1][1] - run[i][1][1] for i in range(len(run) - 1)]
        gaps = [run[i + 1][1][1] - run[i][1][3] for i in range(len(run) - 1)]
        require_pitch(steps, TITLE_PITCH_PT, label)
        require_nonoverlap(gaps, label)


def main():
    if len(sys.argv) != 4:
        raise SystemExit("Usage: check-typography.py MANUSCRIPT.pdf CHAPTER-III.pdf BOLD-WRAP-FIXTURE.pdf")
    manuscript = Path(sys.argv[1])
    chapter_iii = Path(sys.argv[2])
    fixture = Path(sys.argv[3])
    manuscript_pages = check_cover(manuscript)
    check_schematic(manuscript_pages, chapter_iii)
    check_bold_wrap_fixture(fixture)
    print("Rendered typography checks passed: exact masthead pitch, wrapped-bold fixtures at multiple widths, and native schematic fit.")


if __name__ == "__main__":
    main()
