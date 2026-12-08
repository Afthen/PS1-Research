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

DPI = 150
SCALE = DPI / 72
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


def pixel_bands(image: Image.Image, x0_pt: float, x1_pt: float, y0_px: int, y1_px: int) -> list[tuple[int, int]]:
    x0 = max(0, int(x0_pt * SCALE))
    x1 = min(image.width, int(x1_pt * SCALE) + 1)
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
               target_pt: float, tolerance_pt: float) -> None:
    pixels = second_band[0] - first_band[1] - 1
    visible_pt = pixels / SCALE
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


def check_rule_element_gap(pdf: Path, image: Image.Image) -> None:
    # Find the actual full-width divider stroke, then measure the nearest text
    # glyph above and below it. Decorative panel borders are not glyph targets.
    x0, x1 = int(45 * SCALE), int(1107 * SCALE)
    y_start, y_end = int(150 * SCALE), min(image.height, int(1100 * SCALE))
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

    text_bands = [(line, line_ink_band(image, line)) for line in page_lines(pdf, 2)]
    above = [(line, band) for line, band in text_bands if band[1] < rule_top]
    below = [(line, band) for line, band in text_bands if band[0] > rule_bottom]
    require(above and below, "slide 2 divider must have text glyphs on both sides")
    above_line, above_band = max(above, key=lambda item: item[1][1])
    below_line, below_band = min(below, key=lambda item: item[1][0])
    upper_gap = (rule_top - above_band[1] - 1) / SCALE
    lower_gap = (below_band[0] - rule_bottom - 1) / SCALE
    print(f"Divider row band: {rule_top}–{rule_bottom}px; nearest upper glyph={above_line.text!r} {above_band}; lower glyph={below_line.text!r} {below_band}")
    print(f"Divider element: upper visible clearance={upper_gap:.2f} pt; lower visible clearance={lower_gap:.2f} pt")
    require(abs(upper_gap - 13.0) <= 1.5, f"divider upper visible clearance {upper_gap:.2f} pt is not 13 ± 1.5 pt")
    require(abs(lower_gap - 13.0) <= 1.5, f"divider lower visible clearance {lower_gap:.2f} pt is not 13 ± 1.5 pt")


def next_line_in_column(lines: list[Line], current: Line) -> Line:
    candidates = [
        item for item in lines
        if item.y0 > current.y0 + 1.0 and abs(item.x0 - current.x0) <= 3.0
    ]
    require(bool(candidates), f"no following line found in the same text column after {current.text!r}")
    return min(candidates, key=lambda item: item.y0)


def line_ink_band(image: Image.Image, line: Line) -> tuple[int, int]:
    # PDF line boxes can overlap vertically; identify the raster band nearest
    # the text line's PDF-box center rather than treating its box as glyph ink.
    bands = pixel_bands(image, line.x0 - 2, line.x1 + 2, 0, image.height)
    require(bool(bands), f"no raster glyph bands found for {line.text!r}")
    target = (line.y0 + line.y1) * SCALE / 2
    band = min(bands, key=lambda item: abs((item[0] + item[1]) / 2 - target))
    print(f"Glyph line {line.text!r}: PDF box=({line.y0:.2f}, {line.y1:.2f}) pt; selected raster band={band}")
    return band


def main() -> None:
    if len(sys.argv) != 2:
        raise SystemExit("Usage: check-defense-spacing.py presentation.pdf")
    pdf = Path(sys.argv[1])
    require(pdf.is_file() and pdf.stat().st_size > 0, f"missing PDF: {pdf}")
    check_page_geometry(pdf)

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
                   line_ink_band(slide1, hero_first), line_ink_band(slide1, hero_second), 8.0, 1.0)

        slide2_prefix = str(Path(temp) / "slide2")
        subprocess.run(
            ["pdftoppm", "-f", "2", "-l", "2", "-png", "-r", str(DPI), str(pdf), slide2_prefix],
            check=True, capture_output=True,
        )
        check_rule_element_gap(pdf, Image.open(f"{slide2_prefix}-02.png").convert("L"))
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
                   line_ink_band(slide4, body4), line_ink_band(slide4, body4_next), 8.0, 1.0)
        report_gap("Kicker to card title", kicker4, title4,
                   line_ink_band(slide4, kicker4), line_ink_band(slide4, title4), 13.0, 1.5)
        report_gap("Card title to body", title4, body4,
                   line_ink_band(slide4, title4), line_ink_band(slide4, body4), 13.0, 1.5)

        flow_title = find(p5, "WCO temperature")
        flow_detail = find(p5, "Measured before atomizer")
        report_gap("Flow title to detail", flow_title, flow_detail,
                   line_ink_band(slide5, flow_title), line_ink_band(slide5, flow_detail), 13.0, 1.5)

        paragraph1 = find(p11, "Measure fuel mass flow")
        paragraph2 = find(p11, "Synchronize torque")
        paragraph3 = find(p11, "A new independent run")
        report_gap("Paragraph separation", paragraph1, paragraph2,
                   line_ink_band(slide11, paragraph1), line_ink_band(slide11, paragraph2), 13.0, 1.5)
        report_gap("Paragraph separation 2", paragraph2, paragraph3,
                   line_ink_band(slide11, paragraph2), line_ink_band(slide11, paragraph3), 13.0, 1.5)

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
        right_bands = pixel_bands(slide5, 760, 900, 260, 600)
        print(f"Right-stage raster ink bands: {right_bands!r}")
        require(len(right_bands) >= 5, f"right-stage raster bands missing arrow or stage labels: {right_bands!r}")
        detail_band, arrow_band, next_title_band = right_bands[1], right_bands[2], right_bands[3]
        gap_midpoint = (detail_band[1] + next_title_band[0]) / 2
        arrow_pixel_midpoint = (arrow_band[0] + arrow_band[1]) / 2
        arrow_pixel_delta_pt = (arrow_pixel_midpoint - gap_midpoint) / SCALE
        print(f"Down arrow: horizontal PDF-box error={x_error:.2f} pt; vertical raster delta={arrow_pixel_delta_pt:.2f} pt")
        require(x_error <= 5.0, "down arrow is not centered on the right-hand stage column (PDF glyph-box side bearings allowed)")
        require(abs(arrow_pixel_delta_pt) <= 1.0, "down arrow visible ink is not centered in the inter-stage gap")


if __name__ == "__main__":
    main()
