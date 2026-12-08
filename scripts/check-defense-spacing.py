#!/usr/bin/env python3
"""Measure rendered defense-slide glyph gaps and flow-arrow placement."""

from __future__ import annotations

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


def main() -> None:
    if len(sys.argv) != 2:
        raise SystemExit("Usage: check-defense-spacing.py presentation.pdf")
    pdf = Path(sys.argv[1])
    require(pdf.is_file() and pdf.stat().st_size > 0, f"missing PDF: {pdf}")

    with tempfile.TemporaryDirectory(prefix="defense-spacing-") as temp:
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

        bands4 = pixel_bands(slide4, 40, 420, 220, 520)
        require(len(bands4) >= 5, f"unexpected slide-4 left-column ink bands: {bands4!r}")
        report_gap("Body line", find(p4, "Studies address waste-oil variability"),
                   find(p4, "combustion behavior. These establish"),
                   bands4[2], bands4[3], 8.0, 1.0)
        report_gap("Kicker to card title", find(p4, "FUEL & COMBUSTION"),
                   find(p4, "WCO properties and preheating"),
                   bands4[0], bands4[1], 13.0, 1.5)
        report_gap("Card title to body", find(p4, "WCO properties and preheating"),
                   find(p4, "Studies address waste-oil variability"),
                   bands4[1], bands4[2], 13.0, 1.5)

        bands5 = pixel_bands(slide5, 90, 250, 280, 480)
        require(len(bands5) >= 2, f"unexpected slide-5 first-stage ink bands: {bands5!r}")
        report_gap("Flow title to detail", find(p5, "WCO temperature"),
                   find(p5, "Measured before atomizer"),
                   bands5[0], bands5[1], 13.0, 1.5)

        bands11 = pixel_bands(slide11, 480, 920, 400, 700)
        print(f"Slide 11 right-column raster bands: {bands11!r}")
        require(len(bands11) >= 4, f"unexpected slide-11 paragraph ink bands: {bands11!r}")
        report_gap("Paragraph separation", find(p11, "Measure fuel mass flow"),
                   find(p11, "Synchronize torque"),
                   bands11[1], bands11[2], 13.0, 1.5)
        report_gap("Paragraph separation 2", find(p11, "Synchronize torque"),
                   find(p11, "A new independent run"),
                   bands11[2], bands11[3], 13.0, 1.5)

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
