#!/usr/bin/env python3
"""Rendered-PDF regression checks for the manuscript cover and native Figure 1."""

from __future__ import annotations

import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

import fitz

# Poppler reports the masthead text boxes at a 14 pt pitch with a 1 pt
# glyph-box gap for the pinned Typst 0.15.1 / Poppler build. The tolerance
# allows only PDF-coordinate rounding, not a different layout.
MASTHEAD_PITCH_PT = 14.0
MASTHEAD_GAP_PT = 1.0
TITLE_PITCH_PT = 16.0
PITCH_TOLERANCE_PT = 0.25
GAP_TOLERANCE_PT = 0.25
PDF_PAGE_BOUNDS_TOLERANCE_PT = 0.5
# Allow a 1 mm glyph-outline overhang beyond the typographic text area; keep
# the physical PDF page-edge bound stricter so actual clipping still fails.
PDF_CONTENT_MARGIN_TOLERANCE_PT = 3.0
GLYPH_INTERSECTION_TOLERANCE_PT = 0.1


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


def check_outline_font_size(pdf: Path):
    document = fitz.open(pdf)
    active = False
    checked_pages = 0
    for page in document:
        page_text = page.get_text()
        if "TABLE OF CONTENTS" in page_text:
            active = True
        if active and "LIST OF FIGURES" in page_text:
            break
        if not active:
            continue
        checked_pages += 1
        for block in page.get_text("dict")["blocks"]:
            if block.get("type") != 0:
                continue
            for line in block.get("lines", []):
                for span in line.get("spans", []):
                    text = span.get("text", "").strip()
                    if not text or span["bbox"][3] >= page.rect.height - 30:
                        continue
                    require(
                        abs(span["size"] - 10.0) <= 0.15,
                        f"table of contents must use its specified 10 pt exception; found {span['size']:.2f} pt in {text!r}",
                    )
    require(checked_pages >= 1, "table of contents section was not found")
    document.close()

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


def check_no_line_collisions(page: ET.Element, label: str, pdf: Path, page_number: int):
    # PDF line rectangles include font ascender/descender extents. Compare glyph
    # boxes instead; only different-size glyph pairs are exempt for intentional
    # mathematical super/subscripts. Same-size glyph overlap across baselines is
    # a real line collision and must remain visible to this check.
    document = fitz.open(pdf)
    trace_page = document[page_number - 1]
    trace_spans = trace_page.get_texttrace()
    span_labels = {
        span["seqno"]: "".join(chr(char_code) for char_code, _, _, _ in span["chars"] if char_code > 32)
        for span in trace_spans
    }
    glyphs = [
        (chr(char_code), fitz.Rect(bbox), span["seqno"], span["size"], origin)
        for span in trace_spans
        for char_code, glyph_id, origin, bbox in span["chars"]
        if char_code > 32
    ]
    document.close()
    glyphs.sort(key=lambda glyph: (glyph[1].y0, glyph[1].x0))
    for index, (left_text, left, left_seq, left_size, left_origin) in enumerate(glyphs):
        for right_text, right, right_seq, right_size, right_origin in glyphs[index + 1:]:
            if right.y0 >= left.y1:
                break
            if left_seq == right_seq or abs(left_size - right_size) > 0.25:
                continue
            intersection = left & right
            if intersection.is_empty or intersection.width <= GLYPH_INTERSECTION_TOLERANCE_PT or intersection.height <= 0.5:
                continue
            raise SystemExit(
                f"Typography regression: intersecting same-size glyphs on {label}: "
                f"{left_text!r} / {right_text!r}; "
                f"font-size={left_size:.2f} pt; baseline={left_origin[1]:.2f} pt; "
                f"left-run={span_labels.get(left_seq, '')!r}; right-run={span_labels.get(right_seq, '')!r}; "
                f"intersection={tuple(intersection)!r}; "
                f"left={tuple(left)!r}; right={tuple(right)!r}"
            )


def check_caption_footer_clearance(page: ET.Element, label: str):
    caption_block = next(
        (
            block for block in descendants(page, "block")
            if any(text_of_line(line).startswith("Figure 1:") for line in descendants(block, "line"))
        ),
        None,
    )
    page_width = float(page.attrib["width"])
    page_height = float(page.attrib["height"])
    footer_lines = [
        (text_of_line(line), line_geometry(line))
        for line in descendants(page, "line")
        if (text_of_line(line).startswith("Page ") or text_of_line(line).isdigit())
        and line_geometry(line)[1] >= page_height - 45
        and abs((line_geometry(line)[0] + line_geometry(line)[2]) / 2 - page_width / 2) <= 40
    ]
    caption_lines = [
        (text_of_line(line), line_geometry(line))
        for line in descendants(caption_block, "line")
        if text_of_line(line)
    ] if caption_block is not None else []
    require(
        bool(caption_lines) and bool(footer_lines)
        and caption_lines[-1][1][3] + 3 <= footer_lines[0][1][1],
        f"{label} Figure 1 caption collides with the page-number footer: "
        f"caption={caption_lines[-1][0]!r} bottom={caption_lines[-1][1][3]:.2f} pt; "
        f"footer={footer_lines[0][0]!r} top={footer_lines[0][1][1]:.2f} pt; "
        f"clearance={footer_lines[0][1][1] - caption_lines[-1][1][3]:.2f} pt",
    )


def check_schematic_box_clearance(pdf: Path, page_number: int):
    document = fitz.open(pdf)
    page = document[page_number - 1]
    panels = []
    for drawing in page.get_drawings():
        stroke_width = drawing.get("width") or 0.5
        for item in drawing.get("items", []):
            if item[0] == "re":
                rect = item[1]
                if rect.width >= 100 and rect.height >= 20:
                    panels.append((rect, stroke_width))
    require(bool(panels), "schematic must expose measurable bordered panel geometry")
    glyphs = pdf_text_glyphs(page)
    for panel_index, (rect, stroke_width) in enumerate(panels, start=1):
        clearance = max(0.6, stroke_width / 2 + 0.2)
        for text, glyph, sequence in glyphs:
            horizontal_overlap = min(rect.x1, glyph.x1) - max(rect.x0, glyph.x0)
            if horizontal_overlap <= 2.0:
                continue
            for edge_name, edge_y in (("top", rect.y0), ("bottom", rect.y1)):
                if glyph.y0 - clearance <= edge_y <= glyph.y1 + clearance:
                    nearby_lines = [
                        (line_text, tuple(line_rect))
                        for line_text, line_rect in pdf_text_spans(page)
                        if abs(line_rect.y0 - glyph.y0) < 2.0
                    ]
                    raise SystemExit(
                        f"Typography regression: schematic panel {panel_index} {edge_name} border "
                        f"intersects or crowds {text!r}; edge_y={edge_y:.2f} pt, "
                        f"panel_rect={tuple(rect)!r}, glyph_bbox={tuple(glyph)!r}, "
                        f"nearby_lines={nearby_lines!r}, clearance={clearance:.2f} pt"
                    )
    document.close()


def check_schematic(manuscript_pages, manuscript_pdf: Path, chapter_iii: Path):
    main_index = next(
        (
            i for i, page in enumerate(manuscript_pages)
            if any(text == "DECLARED SYSTEM BOUNDARY" for text, _ in page_lines(page))
        ),
        None,
    )
    require(main_index is not None, "native schematic is missing from the manuscript PDF")
    main_page = manuscript_pages[main_index]
    for page_number, page in enumerate(manuscript_pages, start=1):
        check_no_line_collisions(page, f"manuscript page {page_number}", manuscript_pdf, page_number)
    check_caption_footer_clearance(main_page, f"manuscript page {main_index + 1}")
    check_schematic_box_clearance(manuscript_pdf, main_index + 1)

    chapter_pages = read_pages(chapter_iii)
    for page_number, page in enumerate(chapter_pages, start=1):
        check_no_line_collisions(page, f"Chapter III page {page_number}", chapter_iii, page_number)
    chapter_index = next(
        (
            i for i, page in enumerate(chapter_pages)
            if any(text == "DECLARED SYSTEM BOUNDARY" for text, _ in page_lines(page))
        ),
        None,
    )
    require(chapter_index is not None, "native schematic is missing from the generated Chapter III PDF")
    chapter_page = chapter_pages[chapter_index]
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



def pdf_text_spans(page):
    spans = []
    for block in page.get_text("dict")["blocks"]:
        if block.get("type") != 0:
            continue
        for line in block.get("lines", []):
            for span in line.get("spans", []):
                text = span.get("text", "").strip()
                if text:
                    spans.append((text, fitz.Rect(span["bbox"])))
    return spans


def pdf_text_glyphs(page):
    glyphs = []
    for span in page.get_texttrace():
        for char_code, glyph_id, origin, bbox in span["chars"]:
            if char_code <= 32:
                continue
            glyphs.append((chr(char_code), fitz.Rect(bbox), span["seqno"]))
    return glyphs

def horizontal_strokes(page, minimum_length=150.0):
    raw = []
    for drawing in page.get_drawings():
        for item in drawing.get("items", []):
            if item[0] == "l":
                start, end = item[1], item[2]
                if abs(start.y - end.y) <= 0.25 and abs(end.x - start.x) >= 1.0:
                    raw.append((min(start.x, end.x), max(start.x, end.x), (start.y + end.y) / 2))
            elif item[0] == "re":
                rect = item[1]
                if rect.height <= 0.75 and rect.width >= 1.0:
                    raw.append((rect.x0, rect.x1, (rect.y0 + rect.y1) / 2))

    # Cell-edge strokes can be emitted as one segment per cell. Merge touching
    # collinear segments before applying the full-table-rule length threshold.
    raw.sort(key=lambda stroke: (stroke[2], stroke[0]))
    merged = []
    for x0, x1, y in raw:
        match = next(
            (
                index for index in range(len(merged) - 1, -1, -1)
                if abs(merged[index][2] - y) <= 0.35 and x0 <= merged[index][1] + 1.0
            ),
            None,
        )
        if match is None:
            merged.append([x0, x1, y])
        else:
            merged[match][0] = min(merged[match][0], x0)
            merged[match][1] = max(merged[match][1], x1)
            merged[match][2] = (merged[match][2] + y) / 2
    return [(x0, x1, y) for x0, x1, y in merged if x1 - x0 >= minimum_length]


def check_rendered_geometry(pdf: Path, label: str, page_margin_pt: float = 0.0):
    document = fitz.open(pdf)
    require(document.page_count > 0, f"{label} has no rendered pages")
    total_long_strokes = 0
    for page_number, page in enumerate(document, start=1):
        bounds = page.rect
        spans = pdf_text_spans(page)
        trace = page.get_texttrace()
        span_text = {
            item["seqno"]: "".join(chr(char[0]) for char in item["chars"] if char[0] > 32)
            for item in trace
        }
        glyph_origins = {
            (item["seqno"], char[0]): char[2]
            for item in trace
            for char in item["chars"]
            if char[0] > 32
        }
        glyphs = pdf_text_glyphs(page)
        for text, rect, sequence in glyphs:
            require(
                rect.x0 >= bounds.x0 - PDF_PAGE_BOUNDS_TOLERANCE_PT
                and rect.y0 >= bounds.y0 - PDF_PAGE_BOUNDS_TOLERANCE_PT
                and rect.x1 <= bounds.x1 + PDF_PAGE_BOUNDS_TOLERANCE_PT
                and rect.y1 <= bounds.y1 + PDF_PAGE_BOUNDS_TOLERANCE_PT,
                f"{label} page {page_number}: visible glyph exceeds page bounds: {text!r} at {tuple(rect)!r}",
            )
            require(
                rect.x0 >= page_margin_pt - PDF_CONTENT_MARGIN_TOLERANCE_PT
                and rect.x1 <= bounds.x1 - page_margin_pt + PDF_CONTENT_MARGIN_TOLERANCE_PT,
                f"{label} page {page_number}: visible glyph exceeds the declared horizontal page margins: "
                f"{text!r} in span {span_text.get(sequence, '')!r} "
                f"origin={glyph_origins.get((sequence, ord(text)), None)!r} at {tuple(rect)!r}",
            )
        footer_spans = [
            (text, rect) for text, rect in spans
            if re.fullmatch(r"(?:\d+|[ivxlcdm]+)", text.strip(), re.I)
            and rect.y0 >= bounds.y1 - 45
            and abs((rect.x0 + rect.x1) / 2 - bounds.width / 2) <= 40
        ]
        for footer_text, footer_rect in footer_spans:
            for text, rect in spans:
                if text == footer_text and rect == footer_rect:
                    continue
                expanded_footer = fitz.Rect(
                    footer_rect.x0 - 1, footer_rect.y0 - 1,
                    footer_rect.x1 + 1, footer_rect.y1 + 1,
                )
                require(
                    not expanded_footer.intersects(rect),
                    f"{label} page {page_number}: page-number footer collides with {text!r}",
                )
        strokes = horizontal_strokes(page)
        total_long_strokes += len(strokes)
        for x0, x1, y in strokes:
            for text, rect, sequence in glyphs:
                x_overlap = min(x1, rect.x1) - max(x0, rect.x0)
                if x_overlap > 2.0 and rect.y0 + 0.2 < y < rect.y1 - 0.2:
                    raise SystemExit(
                        f"Typography regression: {label} page {page_number}: "
                        f"horizontal rule intersects text {text!r}; "
                        f"rule=({x0:.2f},{y:.2f})–({x1:.2f},{y:.2f}), "
                        f"text_bbox={tuple(rect)!r}"
                    )
    document.close()
    return total_long_strokes


def check_table_fixture(fixture: Path):
    document = fitz.open(fixture)
    require(document.page_count >= 3, "table fixture must cover multi-page overflow and a short table near a page break")
    all_text = [page.get_text() for page in document]
    header_a = sum(page_text.count("HEADER-A-UNIQUE") for page_text in all_text)
    header_b = sum(page_text.count("HEADER-B-UNIQUE") for page_text in all_text)
    require(header_a == 1 and header_b == 1,
            f"multi-page table headers must appear exactly once; got A={header_a}, B={header_b}")
    rows = sum(page_text.count("ROW-") for page_text in all_text)
    require(rows == 30, f"table fixture lost or duplicated data rows: expected 30, got {rows}")

    short_data_pages = [i for i, page_text in enumerate(all_text) if "SHORT-TABLE-DATA-UNIQUE" in page_text]
    short_caption_pages = [i for i, page_text in enumerate(all_text) if "SHORT-TABLE-CAPTION-UNIQUE" in page_text]
    short_header_a_pages = [i for i, page_text in enumerate(all_text) if "SHORT-COL-A-UNIQUE" in page_text]
    short_header_b_pages = [i for i, page_text in enumerate(all_text) if "SHORT-COL-B-UNIQUE" in page_text]
    anchor_pages = [i for i, page_text in enumerate(all_text) if "SHORT-TABLE-ANCHOR" in page_text]
    require(len(short_data_pages) == 1 and len(short_caption_pages) == 1
            and len(short_header_a_pages) == 1 and len(short_header_b_pages) == 1
            and len(anchor_pages) == 1,
            "short-table page-break fixture lost or duplicated its anchor, header, data row, or caption")
    short_page = short_data_pages[0]
    require(short_caption_pages[0] == short_page
            and short_header_a_pages[0] == short_page
            and short_header_b_pages[0] == short_page,
            "short-table header, final data row, and caption must remain on the same page")
    require(anchor_pages[0] < short_page,
            "short table must move off the deliberately crowded page")
    require(len(horizontal_strokes(document[anchor_pages[0]])) == 0,
            "short-table top/header/bottom rules must not be stranded on the preceding page")
    require(len(horizontal_strokes(document[short_page])) == 3,
            "short table must move as one fragment with exactly three rules")

    strokes = [stroke for page in document for stroke in horizontal_strokes(page)]
    require(
        len(strokes) == 6,
        f"two tables must render exactly six rules total (three each); found {len(strokes)}",
    )
    for page_number, page in enumerate(document, start=1):
        for x0, x1, y in horizontal_strokes(page):
            for text, rect, sequence in pdf_text_glyphs(page):
                x_overlap = min(x1, rect.x1) - max(x0, rect.x0)
                if x_overlap > 2.0 and rect.y0 + 0.2 < y < rect.y1 - 0.2:
                    raise SystemExit(
                        f"Typography regression: table fixture page {page_number}: "
                        f"rule intersects {text!r} at y={y:.2f} pt"
                    )
    document.close()


def measure_rendered_logo_optical_offsets(pdf: Path) -> tuple[float, float]:
    document = fitz.open(pdf)
    page = document[0]
    masthead_lines = [
        "REPUBLIC OF THE PHILIPPINES",
        'EULOGIO "AMANG" RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY',
        "Nagtahan, Sampaloc, Manila 1008",
        "COLLEGE OF ENGINEERING",
    ]
    boxes = [page.search_for(line) for line in masthead_lines]
    require(all(boxes), "calibration PDF masthead text must remain searchable")
    masthead = fitz.Rect(boxes[0][0])
    for group in boxes[1:]:
        masthead |= fitz.Rect(group[0])
    masthead_center = (masthead.y0 + masthead.y1) / 2
    image_rects = [rect for image in page.get_images(full=True) for rect in page.get_image_rects(image[0])]
    require(len(image_rects) >= 2, "calibration PDF must contain two logo image placements")
    left = [rect for rect in image_rects if (rect.x0 + rect.x1) / 2 < page.rect.width / 2]
    right = [rect for rect in image_rects if (rect.x0 + rect.x1) / 2 > page.rect.width / 2]
    require(left and right, "calibration logo placements must flank the masthead")
    pixmap = page.get_pixmap(matrix=fitz.Matrix(3, 3), alpha=False)
    samples, channels = pixmap.samples, pixmap.n
    offsets = []
    for name, candidates in (("EARIST", left), ("PSME", right)):
        frame = max(candidates, key=lambda rect: rect.width * rect.height)
        x0, x1 = max(0, int(frame.x0 * 3)), min(pixmap.width, int(frame.x1 * 3 + 0.999))
        y0, y1 = max(0, int(frame.y0 * 3)), min(pixmap.height, int(frame.y1 * 3 + 0.999))
        visible_y = []
        for y in range(y0, y1):
            for x in range(x0, x1):
                index = (y * pixmap.width + x) * channels
                if min(samples[index], samples[index + 1], samples[index + 2]) < 245:
                    visible_y.append(y)
        require(len(visible_y) >= 50, f"{name} logo mark is not visible in the calibration PDF")
        visible_center = (min(visible_y) + max(visible_y) + 1) / 6
        offsets.append(visible_center - masthead_center)
    document.close()
    return tuple(offsets)

def check_manuscript_typography_tokens(source: Path):
    text = source.read_text(encoding="utf-8")
    module_text = (source.parent / "typography.typ").read_text(encoding="utf-8")
    required_module_tokens = (
        "#let page-margin = 20mm",
        "#let body-text-size = 12pt",
        "#let body-leading = 0.5em",
        "#let body-paragraph-spacing = 0.5em",
        "#let body-first-line-indent = 2em",
        "#let heading-block-above = 2em",
        "#let heading-block-below = 0.5em",
        "#let chapter-heading-block-below = 1em",
        "#let post-table-gap = 2em",
        "#let cover-masthead-font-size = 10pt",
        "#let cover-title-paragraph-spacing = 0pt",
        "#let cover-title-paragraph-spacing = 0pt",
        "#let outline-text-size = 10pt",
    )
    for token in required_module_tokens:
        require(token in module_text, f"owner typography contract is missing or changed: {token}")
    require("below: post-table-gap" in text, "the manuscript must apply the owner-approved 2 em post-table gap")
    require("spacing: cover-title-paragraph-spacing" in text, "the cover title must use its named paragraph-spacing reset")
    require("#set text(size: outline-text-size)" in text, "the table of contents must use the shared 10 pt token")

def check_schematic_heading_flow(repo_root: Path):
    text = (repo_root / "manuscript/figures/proposed-system-schematic.typ").read_text(encoding="utf-8")
    start = text.find("DECLARED SYSTEM BOUNDARY")
    end = text.find("#grid(", start)
    require(start >= 0 and end > start, "schematic boundary-heading section is missing")
    heading_section = text[start - 250:end]
    require(heading_section.count("#block(width: 100%)") == 2,
            "the two compact schematic boundary headings must be independent block-level elements")
    require(heading_section.count("#v(boundary-title-gap)") == 2,
            "both schematic boundary headings must use the shared measured-flow gap")

def check_coursework_typography_contract(repo_root: Path):
    generator = (repo_root / "scripts/generate-coursework.py").read_text(encoding="utf-8")
    gantt = (repo_root / "coursework/gantt.typ").read_text(encoding="utf-8")
    require(
        '#import "../../manuscript/typography.typ": *' in generator,
        "generated coursework must import the shared typography and table contract",
    )
    require(
        '#import "/manuscript/typography.typ": *' in gantt,
        "standalone Gantt template must import the shared typography contract",
    )
    require("size: coursework-font-size" in generator,
            "generated coursework must inherit the shared coursework-font-size token")
    require("size: body-text-size" in gantt,
            "standalone Gantt template must inherit the shared body-text-size token")
    for token in (
        "margin: coursework-page-margin",
        "leading: coursework-leading",
        "spacing: coursework-spacing",
        "first-line-indent: coursework-first-line-indent",
    ):
        require(token in generator, f"generated coursework preamble is missing shared token: {token}")
    module = (repo_root / "manuscript/typography.typ").read_text(encoding="utf-8")
    manuscript = (repo_root / "manuscript/revised_proposal.typ").read_text(encoding="utf-8")
    require("#let post-table-gap = 2em" in module and "below: post-table-gap" in manuscript,
            "the manuscript must retain its shared post-table spacing contract")
    require("chapter_preamble + chunk" in generator and "set text(spacing:" not in generator,
            "generated chapter content must inherit the shared chapter preamble without local optical-metric overrides")
    require("small_o_width" not in generator and "capital_o_height" not in generator,
            "generated coursework must not derive replacement typography from ad-hoc glyph metrics")
    require("margin: 18mm" not in generator and "leading: 0.12em" not in generator,
            "generated coursework must not retain its former divergent margins or line spacing")

def check_logo_source_contract(source: Path):
    text = source.read_text(encoding="utf-8")
    if source.name == "typography-logo-negative.typ":
        require(
            "move(dy: 8pt)" not in text and "#institutional-masthead()" in text,
            "logo placement must not use literal optical offsets; use the shared institutional-masthead component",
        )
        return

    repo_root = Path(__file__).resolve().parents[1]
    module_text = (repo_root / "manuscript/typography.typ").read_text(encoding="utf-8")
    require("#institutional-masthead()" in text,
            "the cover must use the shared institutional-masthead page-element component")
    require("#let institutional-masthead() = context" in module_text,
            "the shared typography module must define the institutional masthead component")
    require("masthead-height = measure(school-masthead).height" in module_text,
            "logo frame height must derive from the measured masthead")
    require("columns: (1fr, auto, 1fr)" in module_text and "align: horizon + center" in module_text,
            "cover logos and masthead must use equal side tracks around a vertically centered masthead")
    require("width: masthead-height" in module_text and "height: masthead-height" in module_text and 'fit: "contain"' in module_text,
            "cover logos must preserve intrinsic proportions at the measured masthead height")
    require("assert(measure(earist-logo).height == masthead-height" in module_text
            and "assert(measure(psme-logo).height == masthead-height" in module_text,
            "Typst must assert both logo frames equal the measured masthead height")
    require(
        'let earist-logo-optical-offset = float(sys.inputs.at("earist-logo-optical-offset-pt")) * point-unit' in module_text
        and 'let psme-logo-optical-offset = float(sys.inputs.at("psme-logo-optical-offset-pt")) * point-unit' in module_text
        and "move(dy: -earist-logo-optical-offset)" in module_text
        and "move(dy: -psme-logo-optical-offset)" in module_text,
        "logo placement must use offsets measured from the neutral rendered PDF",
    )
    require('fit: "cover"' not in text and "move(dy: 8pt)" not in text,
            "logo placement must not crop-to-cover or use literal optical offsets")


def check_logo_masthead_alignment(pdf: Path):
    document = fitz.open(pdf)
    page = document[0]
    masthead_lines = [
        "REPUBLIC OF THE PHILIPPINES",
        'EULOGIO "AMANG" RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY',
        "Nagtahan, Sampaloc, Manila 1008",
        "COLLEGE OF ENGINEERING",
    ]
    boxes = [page.search_for(line) for line in masthead_lines]
    require(all(boxes), "cover masthead text must remain searchable for alignment checks")
    masthead = fitz.Rect(boxes[0][0])
    for group in boxes[1:]:
        masthead |= fitz.Rect(group[0])
    masthead_center = (masthead.y0 + masthead.y1) / 2
    image_rects = [rect for image in page.get_images(full=True) for rect in page.get_image_rects(image[0])]
    require(len(image_rects) >= 2,
            f"cover must contain two independently placed logo images; found {len(image_rects)} image placements")
    left_logos = [rect for rect in image_rects if (rect.x0 + rect.x1) / 2 < page.rect.width / 2]
    right_logos = [rect for rect in image_rects if (rect.x0 + rect.x1) / 2 > page.rect.width / 2]
    require(left_logos and right_logos, "cover logo image placements must flank the page-centered masthead")
    pixmap = page.get_pixmap(matrix=fitz.Matrix(3, 3), alpha=False)
    samples = pixmap.samples
    channels = pixmap.n
    for name, candidates in (("EARIST", left_logos), ("PSME", right_logos)):
        frame = max(candidates, key=lambda rect: rect.width * rect.height)
        x0 = max(0, int(frame.x0 * 3))
        x1 = min(pixmap.width, int(frame.x1 * 3 + 0.999))
        y0 = max(0, int(frame.y0 * 3))
        y1 = min(pixmap.height, int(frame.y1 * 3 + 0.999))
        visible = []
        for y in range(y0, y1):
            for x in range(x0, x1):
                offset = (y * pixmap.width + x) * channels
                if min(samples[offset], samples[offset + 1], samples[offset + 2]) < 245:
                    visible.append((x, y))
        require(len(visible) >= 50, f"{name} logo image frame contains no sufficiently visible mark")
        visible_center = (min(y for _, y in visible) + max(y for _, y in visible) + 1) / 6
        require(
            abs(visible_center - masthead_center) <= 2.5,
            f"{name} visible logo mark is vertically misaligned with masthead: "
            f"visible_center={visible_center:.2f} pt, masthead_center={masthead_center:.2f} pt",
        )
    document.close()

def check_literal_header_rules(source: Path):
    text = source.read_text(encoding="utf-8")
    require("table.header(repeat: true" not in text,
            "manuscript source must not repeat table headers on continuation pages")


def check_shared_table_source(source: Path, module: Path):
    manuscript_text = source.read_text(encoding="utf-8")
    module_text = module.read_text(encoding="utf-8")
    measured_count = manuscript_text.count("measured-table(")
    header_count = manuscript_text.count("table.header(")
    require(measured_count > 0, "manuscript must use the shared measured-table component")
    require(measured_count == header_count,
            f"every measured table must have one header input; found {measured_count} tables and {header_count} headers")
    require("#table(" not in manuscript_text,
            "raw Typst tables are prohibited in the manuscript; use the shared measured-table component")
    require("repeat: true" not in manuscript_text and "repeat: true" not in module_text,
            "manuscript tables must not repeat headers on continuation pages")
    require(module_text.count("line(length: 100%, stroke: rule-stroke)") == 4,
            "shared table source must define two header rules and mutually exclusive single-row/continuation bottom-rule branches")
    require("let final-block = if has-continuation" in module_text
            and "let final-data-row = if has-continuation" in module_text
            and "block(width: 100%, breakable: false)" in module_text,
            "the final data row and bottom rule must share an unbreakable page-flow fragment")
    require("table.header(" not in module_text and "table.hline(" not in module_text,
            "shared table output must not use repeating headers or per-fragment table rules")
    require("block(width: 100%, breakable: false)" in module_text
            and "block(width: 100%, breakable: true)" in module_text,
            "header/first-row and continuation data must have distinct page-flow contracts")
    require("header-vertical-inset = cap-height * table-header-clearance-in-cap-heights" in module_text and "table-header-clearance-in-cap-heights = 2" in module_text,
            "header text clearance must derive from measured cap height")
    schematic_text = (source.parent / "figures/proposed-system-schematic.typ").read_text(encoding="utf-8")
    require("let boundary-title-gap = measure(" in schematic_text and "boundary-title-gap(compact)" not in schematic_text,
            "schematic title separation must derive from the measured heading font metrics")
    require('rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))' in module_text,
            "table rule thickness must derive from the measured font stem")


def expect_failure(label, check, expected_fragment):
    try:
        check()
    except SystemExit as error:
        require(expected_fragment in str(error),
                f"{label} failed for the wrong reason: {error}")
    else:
        raise SystemExit(f"Typography regression: negative fixture was not rejected: {label}")

def main():
    if len(sys.argv) == 3 and sys.argv[1] == "--measure-rendered-logo-optical-offsets":
        offsets = measure_rendered_logo_optical_offsets(Path(sys.argv[2]))
        print(" ".join(f"{offset:.6f}" for offset in offsets))
        return
    if len(sys.argv) != 9:
        raise SystemExit(
            "Usage: check-typography.py MANUSCRIPT.pdf CHAPTER-III.pdf "
            "BOLD-WRAP-FIXTURE.pdf TABLE-FIXTURE.pdf BAD-TABLE-FIXTURE.pdf "
            "BAD-LOGO-FIXTURE.pdf TEXT-OVERLAP-FIXTURE.pdf SCHEMATIC-BOX-FIXTURE.pdf"
        )
    manuscript = Path(sys.argv[1])
    chapter_iii = Path(sys.argv[2])
    bold_fixture = Path(sys.argv[3])
    table_fixture = Path(sys.argv[4])
    bad_table_fixture = Path(sys.argv[5])
    bad_logo_fixture = Path(sys.argv[6])
    text_overlap_fixture = Path(sys.argv[7])
    schematic_box_fixture = Path(sys.argv[8])
    fixture_source = (Path(__file__).resolve().parents[1] / "quality/fixtures/typography-text-overlap-negative.typ").read_text(encoding="utf-8")
    require(
        "FIRST-OVERLAP-UNIQUE" in fixture_source and "SECOND-OVERLAP-UNIQUE" in fixture_source,
        "adversarial text-overlap fixture must preserve both independently searchable markers",
    )
    repo_root = Path(__file__).resolve().parents[1]
    source = repo_root / "manuscript/revised_proposal.typ"
    module = repo_root / "manuscript/typography.typ"

    check_shared_table_source(source, module)
    manuscript_pages = check_cover(manuscript)
    check_outline_font_size(manuscript)
    check_schematic(manuscript_pages, manuscript, chapter_iii)
    check_bold_wrap_fixture(bold_fixture)
    check_manuscript_typography_tokens(source)
    check_coursework_typography_contract(repo_root)
    check_schematic_heading_flow(repo_root)
    check_logo_source_contract(source)
    check_logo_masthead_alignment(manuscript)
    margin_match = re.search(r"#let page-margin = ([0-9.]+)mm", (source.parent / "typography.typ").read_text(encoding="utf-8"))
    require(margin_match is not None, "declared page-margin token is missing")
    page_margin_pt = float(margin_match.group(1)) * 72 / 25.4
    manuscript_strokes = check_rendered_geometry(manuscript, "manuscript", page_margin_pt)
    chapter_strokes = check_rendered_geometry(chapter_iii, "Chapter III", page_margin_pt)
    check_table_fixture(table_fixture)
    expect_failure(
        "legacy table-header rule collision",
        lambda: check_rendered_geometry(bad_table_fixture, "negative table fixture"),
        "horizontal rule intersects text",
    )
    expect_failure(
        "misaligned cover logo source",
        lambda: check_logo_source_contract(repo_root / "quality/fixtures/typography-logo-negative.typ"),
        "literal optical offsets",
    )
    expect_failure(
        "misaligned rendered cover logo",
        lambda: check_logo_masthead_alignment(bad_logo_fixture),
        "visible logo mark is vertically misaligned",
    )
    expect_failure(
        "intersecting same-size glyphs",
        lambda: check_no_line_collisions(read_pages(text_overlap_fixture)[0], "negative text-overlap fixture", text_overlap_fixture, 1),
        "intersecting same-size glyphs",
    )
    expect_failure(
        "schematic panel border/title collision",
        lambda: check_schematic_box_clearance(schematic_box_fixture, 1),
        "panel 1 top border intersects",
    )

    print(
        "Rendered typography checks passed: shared Typst table contract, masthead pitch, "
        "visible logo alignment, all-page text/rule clearance and page bounds, bold wrapping, "
        "three-rule non-repeating multi-page and short-table fixtures, schematic panel clearance, and all negative fixtures."
    )


if __name__ == "__main__":
    main()
