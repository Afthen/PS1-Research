#!/usr/bin/env python3
"""Measure rendered defense-slide glyph gaps and flow-arrow placement."""

from __future__ import annotations

import re
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from pathlib import Path

from PIL import Image
import fitz

DPI = 300
SCALE = DPI / 72
RULE_DPI = 600
RULE_SCALE = RULE_DPI / 72
INK_THRESHOLD = 80


@dataclass(frozen=True)
class Line:
    text: str
    x0: float
    y0: float
    x1: float
    y1: float


def require(ok: bool, message: str) -> None:
    if not ok:
        raise SystemExit(f"Defense spacing regression: {message}")


def page_lines(pdf: Path, page_number: int) -> list[Line]:
    result = subprocess.run(
        ["pdftotext", "-f", str(page_number), "-l", str(page_number), "-bbox-layout", str(pdf), "-"],
        check=True, capture_output=True, text=True, encoding="utf-8",
    )
    root = ET.fromstring(result.stdout)
    page = next(node for node in root.iter() if node.tag.endswith("page"))
    output = []
    for node in page.iter():
        if node.tag.endswith("line"):
            words = [word.text or "" for word in node.iter() if word.tag.endswith("word")]
            text = " ".join(words).strip()
            if text:
                output.append(Line(text, *(float(node.attrib[key]) for key in ("xMin", "yMin", "xMax", "yMax"))))
    return output


def find(lines: list[Line], prefix: str) -> Line:
    line = next((item for item in lines if item.text.startswith(prefix)), None)
    require(line is not None, f"missing PDF text line {prefix!r}")
    return line


def pixel_bands(image: Image.Image, x0_pt: float, x1_pt: float, y0_px: int, y1_px: int, scale: float = SCALE) -> list[tuple[int, int]]:
    x0 = max(0, int(x0_pt * scale))
    x1 = min(image.width, int(x1_pt * scale) + 1)
    crop = image.crop((x0, y0_px, x1, y1_px)).convert("L")
    active = [
        y for y in range(crop.height)
        if any(crop.getpixel((x, y)) >= INK_THRESHOLD for x in range(crop.width))
    ]
    groups: list[list[int]] = []
    for y in active:
        if not groups or y > groups[-1][-1] + 1:
            groups.append([y])
        else:
            groups[-1].append(y)
    return [(y0_px + group[0], y0_px + group[-1]) for group in groups]


def report_gap(label: str, first: Line, second: Line,
               first_band: tuple[int, int], second_band: tuple[int, int],
               target_pt: float, tolerance_pt: float, scale: float = SCALE) -> None:
    pixels = second_band[0] - first_band[1] - 1
    visible_pt = pixels / scale
    bbox_gap = second.y0 - first.y1
    print(f"{label}: visible={visible_pt:.2f} pt ({pixels}px); PDF-text-box={bbox_gap:.2f} pt")
    require(
        abs(visible_pt - target_pt) <= tolerance_pt,
        f"{label} visible gap {visible_pt:.2f} pt is outside {target_pt:.2f} ± {tolerance_pt:.2f} pt",
    )


def check_page_geometry(pdf: Path) -> None:
    result = subprocess.run(["pdfinfo", str(pdf)], check=True, capture_output=True, text=True)
    pages = re.search(r"^Pages:\s+(\d+)$", result.stdout, re.MULTILINE)
    size = re.search(r"^Page size:\s+([0-9.]+) x ([0-9.]+) pts$", result.stdout, re.MULTILINE)
    require(pages is not None and int(pages.group(1)) == 12, "defense deck must contain exactly 12 slides")
    require(size is not None, "PDF page dimensions could not be read")
    width, height = map(float, size.groups())
    require(abs(width - 1152.0) <= 0.05 and abs(height - 648.0) <= 0.05,
            f"defense page must be exactly 16 × 9 in (1152 × 648 pt); got {width:.3f} × {height:.3f} pt")



def pdf_page_spans(pdf: Path, page_number: int):
    document = fitz.open(pdf)
    page = document[page_number - 1]
    spans = [
        (span.get("text", "").strip(), span)
        for block in page.get_text("dict")["blocks"]
        if "lines" in block
        for line in block["lines"]
        for span in line["spans"]
        if span.get("text", "").strip()
    ]
    return spans


def check_type_scale(pdf: Path) -> None:
    document = fitz.open(pdf)
    observed = {
        round(span["size"], 1)
        for page in document
        for block in page.get_text("dict")["blocks"]
        if "lines" in block
        for line in block["lines"]
        for span in line["spans"]
        if span.get("text", "").strip()
    }
    required = {13.0, 21.0, 34.0, 89.0}
    missing = required - observed
    require(not missing, f"next-Fibonacci PDF font sizes missing: {sorted(missing)}; observed {sorted(observed)}")
    print(f"PDF font-size roles: {sorted(required)} pt; additional extracted sizes: {sorted(observed - required)}")


def matching_line_size(pdf: Path, page_number: int, prefix: str) -> float:
    line = find(page_lines(pdf, page_number), prefix)
    spans = pdf_page_spans(pdf, page_number)
    matching = []
    line_center_y = (line.y0 + line.y1) / 2
    for _, span in spans:
        x0, y0, x1, y1 = span["bbox"]
        horizontal_overlap = min(x1, line.x1) - max(x0, line.x0)
        span_center_y = (y0 + y1) / 2
        if horizontal_overlap > 0.5 and abs(span_center_y - line_center_y) <= 2.0:
            matching.append(round(span["size"], 1))
    require(bool(matching), f"could not map PDF line to text spans for equation pairing: {prefix!r}")
    sizes = set(matching)
    require(len(sizes) == 1, f"connected text line has mixed PDF font sizes: {prefix!r}: {sorted(sizes)}")
    return matching[0]


def math_lines(pdf: Path, page_number: int) -> list[tuple[Line, float]]:
    lines = page_lines(pdf, page_number)
    spans = pdf_page_spans(pdf, page_number)
    raw = []
    for line in lines:
        matching = [
            round(span["size"], 1)
            for _, span in spans
            if "math" in span.get("font", "").casefold()
            and min(span["bbox"][2], line.x1) - max(span["bbox"][0], line.x0) > 0.5
            and min(span["bbox"][3], line.y1) - max(span["bbox"][1], line.y0) > 0.25
        ]
        if matching:
            raw.append((line, max(matching)))
    raw.sort(key=lambda item: item[0].y0)

    # A stacked fraction can be extracted as separate PDF lines (numerator
    # and denominator). Merge overlapping vertical boxes into one equation.
    clusters: list[tuple[Line, float]] = []
    for line, size in raw:
        if clusters and line.y0 <= clusters[-1][0].y1 + 0.5:
            previous, previous_size = clusters[-1]
            clusters[-1] = (
                Line(
                    f"{previous.text} {line.text}",
                    min(previous.x0, line.x0),
                    min(previous.y0, line.y0),
                    max(previous.x1, line.x1),
                    max(previous.y1, line.y1),
                ),
                max(previous_size, size),
            )
        else:
            clusters.append((line, size))
    return clusters


def check_math_size_matches_connected_text(pdf: Path) -> None:
    # Map each equation to its own extracted PDF line; do not merely check that
    # the page contains both sizes somewhere, which could allow swapped formulas.
    equations9 = math_lines(pdf, 9)
    require(len(equations9) == 2, f"slide 9 must contain exactly two math lines; found {len(equations9)}")
    title_size = matching_line_size(pdf, 9, "Measure torque and speed at the shaft.")
    support_size = matching_line_size(pdf, 9, "Measure force at")
    primary_math_size = equations9[0][1]
    supporting_math_size = equations9[1][1]
    require(
        primary_math_size == title_size,
        f"primary equation size does not match its connected title: equation={primary_math_size} pt, title={title_size} pt",
    )
    require(
        supporting_math_size == support_size,
        f"supporting equation size does not match its connected supporting text: equation={supporting_math_size} pt, text={support_size} pt",
    )

    equations12 = math_lines(pdf, 12)
    require(len(equations12) == 1, f"slide 12 must contain exactly one math line; found {len(equations12)}")
    title12_size = matching_line_size(pdf, 12, "Count every input once. Compare synchronized output.")
    require(
        equations12[0][1] == title12_size,
        f"efficiency equation size does not match its connected title: equation={equations12[0][1]} pt, title={title12_size} pt",
    )
    print(
        "Equation font-size pairing: slide 9 primary/supporting equations match "
        f"{title_size}/{support_size} pt connected text; slide 12 equation matches {title12_size} pt title."
    )


def check_semantic_spacing_fixture(pdf: Path) -> None:
    info = subprocess.run(["pdfinfo", str(pdf)], check=True, capture_output=True, text=True).stdout
    pages = re.search(r"^Pages:\s+(\d+)$", info, re.MULTILINE)
    require(pages is not None and int(pages.group(1)) == 2,
            "semantic-spacing fixture must contain the measurement page and rendered-text page")
    with tempfile.TemporaryDirectory(prefix="semantic-spacing-") as temp:
        prefix = str(Path(temp) / "fixture")
        subprocess.run(
            ["pdftoppm", "-f", "2", "-l", "2", "-png", "-r", str(RULE_DPI), str(pdf), prefix],
            check=True, capture_output=True,
        )
        rendered = list(Path(temp).glob("fixture-*.png"))
        require(len(rendered) == 1, f"expected one rendered fixture page, found {len(rendered)}")
        image = Image.open(rendered[0]).convert("L")
        lines = page_lines(pdf, 2)
        cases = (
            ("PAIR89-A", "PAIR55-B", 89.0, 55.0, 55.0),
            ("PAIR34-A", "PAIR21-B", 34.0, 21.0, 21.0),
            ("PAIR21-C", "PAIR13-D", 21.0, 13.0, 13.0),
            ("PAIR13-E", "PAIR13-F", 13.0, 13.0, 8.0),
            ("PAIR21-G", "PAIR21-H", 21.0, 21.0, 13.0),
            ("PAIR34-I", "PAIR34-J", 34.0, 34.0, 21.0),
            ("GRID-OUTSIDE-FIRST", "GRID-FIRST", 34.0, 21.0, 21.0),
            ("GRID-LAST", "GRID-OUTSIDE-LAST", 13.0, 21.0, 13.0),
        )
        for first_prefix, second_prefix, first_size, second_size, target in cases:
            first = find(lines, first_prefix)
            second = find(lines, second_prefix)
            actual_first_size = matching_line_size(pdf, 2, first_prefix)
            actual_second_size = matching_line_size(pdf, 2, second_prefix)
            require(actual_first_size == first_size,
                    f"{first_prefix} expected {first_size} pt but rendered at {actual_first_size} pt")
            require(actual_second_size == second_size,
                    f"{second_prefix} expected {second_size} pt but rendered at {actual_second_size} pt")
            report_gap(
                f"Semantic text pair {first_prefix} → {second_prefix}",
                first,
                second,
                line_ink_band(image, first, RULE_SCALE),
                line_ink_band(image, second, RULE_SCALE),
                target,
                0.25,
                RULE_SCALE,
            )
    print("Production semantic-object fixture: all Fibonacci text-size transitions and equal-size pairs match max-collapsing visible margins.")

def check_slide_six_content(pdf: Path) -> None:
    lines = page_lines(pdf, 6)
    content = " ".join(line.text for line in lines)
    required = (
        "WCO preheating",
        "Atomization and spray",
        "Waste-oil combustion",
        "Boiler and steam systems",
        "External-combustion power concepts",
        "Measured raw-WCO atomizer-inlet temperature",
        "Direct shaft-power-versus-load response",
        "With synchronized all-input energy accounting",
        "No claim that the architecture",
        "Contribution is limited to one characterized batch",
    )
    missing = [item for item in required if item not in content]
    require(not missing, f"slide 6 lost approved research-gap content: {missing}")
    out_of_page = [
        (line.text, (line.x0, line.y0, line.x1, line.y1))
        for line in lines
        if line.x0 < -0.5 or line.y0 < -0.5 or line.x1 > 1152.5 or line.y1 > 648.5
    ]
    require(not out_of_page, f"slide 6 has text outside the page: {out_of_page[:3]}")
    print("Slide 6 content audit: all five prior-work areas, study measurement, and both scope caveats retained.")


def check_rule_element_gap(pdf: Path, image: Image.Image, scale: float = SCALE) -> None:
    # Find the actual full-width divider stroke, then measure the nearest text
    # glyph above and below it. Decorative panel borders are not glyph targets.
    x0, x1 = int(45 * scale), int(1107 * scale)
    anchors = page_lines(pdf, 2)
    upper_anchor = find(anchors, "characterized.")
    lower_anchor = find(anchors, "Does atomizer-inlet WCO temperature")
    y_start = max(0, int((upper_anchor.y0 - 10) * scale))
    y_end = min(image.height, int((lower_anchor.y1 + 10) * scale))
    candidates = []
    for y in range(y_start, y_end):
        run = longest = 0
        for x in range(x0, x1):
            active = image.getpixel((x, y)) >= INK_THRESHOLD
            run = run + 1 if active else 0
            longest = max(longest, run)
        if longest >= int((x1 - x0) * 0.75):
            candidates.append((y, longest))
    require(bool(candidates), "slide 2 full-width divider was not found in rendered pixels")
    groups = []
    for y, length in candidates:
        if not groups or y > groups[-1][-1][0] + 1:
            groups.append([(y, length)])
        else:
            groups[-1].append((y, length))
    rule_group = max(groups, key=lambda group: (max(item[1] for item in group), len(group)))
    rule_top, rule_bottom = rule_group[0][0], rule_group[-1][0]

    text_bands = [(line, line_ink_band(image, line, scale)) for line in page_lines(pdf, 2)]
    above = [(line, band) for line, band in text_bands if band[1] < rule_top]
    below = [(line, band) for line, band in text_bands if band[0] > rule_bottom]
    require(above and below, "slide 2 divider must have text glyphs on both sides")
    above_line, above_band = max(above, key=lambda item: item[1][1])
    below_line, below_band = min(below, key=lambda item: item[1][0])
    upper_gap = (rule_top - above_band[1] - 1) / scale
    lower_gap = (below_band[0] - rule_bottom - 1) / scale
    print(f"Divider row band: {rule_top}–{rule_bottom}px; nearest upper glyph={above_line.text!r} {above_band}; lower glyph={below_line.text!r} {below_band}")
    print(f"Divider element: upper visible clearance={upper_gap:.2f} pt; lower visible clearance={lower_gap:.2f} pt")
    require(abs(upper_gap - 13.0) <= 0.5, f"divider upper visible clearance {upper_gap:.2f} pt is not 13 ± 0.5 pt")
    require(abs(lower_gap - 21.0) <= 0.5, f"divider lower visible clearance {lower_gap:.2f} pt is not 21 ± 0.5 pt")


def next_line_in_column(lines: list[Line], current: Line) -> Line:
    candidates = [
        item for item in lines
        if item.y0 > current.y0 + 1.0 and abs(item.x0 - current.x0) <= 3.0
    ]
    require(bool(candidates), f"no following line found in the same text column after {current.text!r}")
    return min(candidates, key=lambda item: item.y0)


def line_ink_band(image: Image.Image, line: Line, scale: float = SCALE) -> tuple[int, int]:
    # PDF line boxes can overlap vertically; identify the raster band nearest
    # the text line's PDF-box center rather than treating its box as glyph ink.
    y0 = max(0, int((line.y0 - 5) * scale))
    y1 = min(image.height, int((line.y1 + 5) * scale) + 1)
    bands = pixel_bands(image, line.x0 - 2, line.x1 + 2, y0, y1, scale)
    require(bool(bands), f"no raster glyph bands found for {line.text!r}")
    target = (line.y0 + line.y1) * scale / 2
    band = min(bands, key=lambda item: abs((item[0] + item[1]) / 2 - target))
    print(f"Glyph line {line.text!r}: PDF box=({line.y0:.2f}, {line.y1:.2f}) pt; selected raster band={band}")
    return band


def main() -> None:
    if len(sys.argv) != 3:
        raise SystemExit("Usage: check-defense-spacing.py presentation.pdf semantic-spacing-fixture.pdf")
    pdf = Path(sys.argv[1])
    fixture_pdf = Path(sys.argv[2])
    require(pdf.is_file() and pdf.stat().st_size > 0, f"missing PDF: {pdf}")
    require(fixture_pdf.is_file() and fixture_pdf.stat().st_size > 0, f"missing semantic-spacing fixture PDF: {fixture_pdf}")
    check_semantic_spacing_fixture(fixture_pdf)
    check_page_geometry(pdf)
    check_type_scale(pdf)
    check_math_size_matches_connected_text(pdf)
    check_slide_six_content(pdf)

    with tempfile.TemporaryDirectory(prefix="defense-spacing-") as temp:
        slide1_prefix = str(Path(temp) / "slide1")
        subprocess.run(
            ["pdftoppm", "-f", "1", "-l", "1", "-png", "-r", str(DPI), str(pdf), slide1_prefix],
            check=True, capture_output=True,
        )
        slide1 = Image.open(f"{slide1_prefix}-01.png").convert("L")
        p1 = page_lines(pdf, 1)
        hero_first = find(p1, "From waste cooking oil")
        hero_second = find(p1, "to measured shaft power")
        report_gap("Hero title line", hero_first, hero_second,
                   line_ink_band(slide1, hero_first), line_ink_band(slide1, hero_second), 55.0, 0.5)

        slide2_prefix = str(Path(temp) / "slide2")
        subprocess.run(
            ["pdftoppm", "-f", "2", "-l", "2", "-png", "-r", str(RULE_DPI), str(pdf), slide2_prefix],
            check=True, capture_output=True,
        )
        check_rule_element_gap(pdf, Image.open(f"{slide2_prefix}-02.png").convert("L"), RULE_SCALE)
        prefix = str(Path(temp) / "slide")
        subprocess.run(
            ["pdftoppm", "-f", "4", "-l", "5", "-png", "-r", str(DPI), str(pdf), prefix],
            check=True, capture_output=True,
        )
        slide4 = Image.open(f"{prefix}-04.png").convert("L")
        slide5 = Image.open(f"{prefix}-05.png").convert("L")
        p4 = page_lines(pdf, 4)
        p5 = page_lines(pdf, 5)
        prefix11 = str(Path(temp) / "slide11")
        subprocess.run(
            ["pdftoppm", "-f", "11", "-l", "11", "-png", "-r", str(DPI), str(pdf), prefix11],
            check=True, capture_output=True,
        )
        slide11 = Image.open(f"{prefix11}-11.png").convert("L")
        p11 = page_lines(pdf, 11)

        kicker4 = find(p4, "FUEL & COMBUSTION")
        title4 = find(p4, "WCO properties and preheating")
        body4 = find(p4, "Studies address waste-oil variability")
        body4_next = next_line_in_column(p4, body4)
        report_gap("Body line", body4, body4_next,
                   line_ink_band(slide4, body4), line_ink_band(slide4, body4_next), 13.0, 0.5)
        report_gap("Kicker to card title", kicker4, title4,
                   line_ink_band(slide4, kicker4), line_ink_band(slide4, title4), 21.0, 0.5)
        report_gap("Card title to body", title4, body4,
                   line_ink_band(slide4, title4), line_ink_band(slide4, body4), 21.0, 0.5)

        flow_title = find(p5, "WCO temperature")
        flow_detail = find(p5, "Measured before atomizer")
        report_gap("Flow title to detail", flow_title, flow_detail,
                   line_ink_band(slide5, flow_title), line_ink_band(slide5, flow_detail), 21.0, 0.5)

        paragraph1 = find(p11, "Measure fuel mass flow")
        paragraph2 = find(p11, "Synchronize torque")
        paragraph3 = find(p11, "A new independent run")
        paragraph1_last = max(
            (line for line in p11 if line.y0 < paragraph2.y0 and abs(line.x0 - paragraph1.x0) <= 3.0),
            key=lambda line: line.y0,
        )
        paragraph2_last = max(
            (line for line in p11 if line.y0 < paragraph3.y0 and abs(line.x0 - paragraph2.x0) <= 3.0),
            key=lambda line: line.y0,
        )
        report_gap("Paragraph separation", paragraph1_last, paragraph2,
                   line_ink_band(slide11, paragraph1_last), line_ink_band(slide11, paragraph2), 13.0, 0.5)
        report_gap("Paragraph separation 2", paragraph2_last, paragraph3,
                   line_ink_band(slide11, paragraph2_last), line_ink_band(slide11, paragraph3), 13.0, 0.5)

        down = find(p5, "↓")
        top = find(p5, "Delivery + spray")
        bottom = find(p5, "Combustion")
        stage_center = (top.x0 + top.x1 + bottom.x0 + bottom.x1) / 4
        arrow_center = (down.x0 + down.x1) / 2
        x_error = abs(arrow_center - stage_center)
        middle = (find(p5, "Mass flow + atomization").y1 + bottom.y0) / 2
        arrow_middle = (down.y0 + down.y1) / 2
        y_delta = arrow_middle - middle
        y_error = abs(y_delta)
        detail_line = find(p5, "Mass flow + atomization")
        detail_band = line_ink_band(slide5, detail_line)
        arrow_band = line_ink_band(slide5, down)
        next_title_band = line_ink_band(slide5, bottom)
        gap_midpoint = (detail_band[1] + next_title_band[0]) / 2
        arrow_pixel_midpoint = (arrow_band[0] + arrow_band[1]) / 2
        arrow_pixel_delta_pt = (arrow_pixel_midpoint - gap_midpoint) / SCALE
        print(f"Down arrow: horizontal PDF-box error={x_error:.2f} pt; visible raster delta={arrow_pixel_delta_pt:.2f} pt")
        require(x_error <= 5.0, "down arrow is not centered on the right-hand stage column (PDF glyph-box side bearings allowed)")
        require(abs(arrow_pixel_delta_pt) <= 1.0, "down arrow visible ink is not centered in the inter-stage gap")


if __name__ == "__main__":
    main()
