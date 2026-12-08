#!/usr/bin/env python3
"""Measure visible defense-slide gaps in PDF points and rendered pixels."""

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


def lines_for_page(pdf: Path, page_number: int) -> list[Line]:
    result = subprocess.run(
        ["pdftotext", "-f", str(page_number), "-l", str(page_number), "-bbox-layout", str(pdf), "-"],
        check=True, capture_output=True, text=True, encoding="utf-8",
    )
    root = ET.fromstring(result.stdout)
    page = next(node for node in root.iter() if node.tag.endswith("page"))
    output = []
    for node in page.iter():
        if not node.tag.endswith("line"):
            continue
        words = [w.text or "" for w in node.iter() if w.tag.endswith("word")]
        text = " ".join(words).strip()
        if text:
            output.append(Line(text, *(float(node.attrib[k]) for k in ("xMin", "yMin", "xMax", "yMax"))))
    return output


def find(lines: list[Line], prefix: str) -> Line:
    found = next((line for line in lines if line.text.startswith(prefix)), None)
    require(found is not None, f"could not locate PDF text line {prefix!r}")
    return found


def ink_rows(image: Image.Image, line: Line) -> tuple[int, int]:
    x0 = max(0, int((line.x0 - 2) * SCALE))
    x1 = min(image.width, int((line.x1 + 2) * SCALE) + 1)
    crop = image.crop((x0, 0, x1, image.height)).convert("L")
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
    expected = line.y0 * SCALE
    selected = min(groups, key=lambda group: abs((group[0] + group[-1]) / 2 - expected))
    return selected[0], selected[-1]

def report_gap(label: str, image: Image.Image, first: Line, second: Line, target_pt: float, tolerance_pt: float) -> None:
    a0, a1 = ink_rows(image, first)
    b0, b1 = ink_rows(image, second)
    pixel_gap = b0 - a1 - 1
    visible_pt = pixel_gap / SCALE
    bbox_gap = second.y0 - first.y1
    print(
        f"{label}: visible={visible_pt:.2f} pt ({pixel_gap}px); "
        f"PDF-text-box={bbox_gap:.2f} pt; "
        f"raster-bounds=({a0}:{a1})→({b0}:{b1})"
    )
    require(
        abs(visible_pt - target_pt) <= tolerance_pt,
        f"{label} visible gap {visible_pt:.2f} pt is outside {target_pt:.2f} ± {tolerance_pt:.2f} pt",
    )


def main() -> None:
    if len(sys.argv) != 2:
        raise SystemExit("Usage: check-defense-spacing.py presentation.pdf")
    pdf = Path(sys.argv[1])
    require(pdf.is_file() and pdf.stat().st_size > 0, f"missing presentation PDF: {pdf}")

    with tempfile.TemporaryDirectory(prefix="defense-spacing-") as temp:
        prefix = str(Path(temp) / "slide")
        subprocess.run(
            ["pdftoppm", "-f", "4", "-l", "5", "-png", "-r", str(DPI), str(pdf), prefix],
            check=True, capture_output=True,
        )
        slide4 = Image.open(f"{prefix}-04.png").convert("L")
        slide5 = Image.open(f"{prefix}-05.png").convert("L")
        p4 = lines_for_page(pdf, 4)
        p5 = lines_for_page(pdf, 5)

        report_gap(
            "Body line gap", slide4,
            find(p4, "Studies address waste-oil variability"),
            find(p4, "combustion behavior. These establish"),
            8.0, 1.0,
        )
        report_gap(
            "Kicker-to-card-title gap", slide4,
            find(p4, "FUEL & COMBUSTION"),
            find(p4, "WCO properties and preheating"),
            13.0, 1.5,
        )
        report_gap(
            "Card-title-to-body gap", slide4,
            find(p4, "WCO properties and preheating"),
            find(p4, "Studies address waste-oil variability"),
            13.0, 1.5,
        )
        report_gap(
            "Flow-title-to-detail gap", slide5,
            find(p5, "WCO temperature"),
            find(p5, "Measured before atomizer"),
            13.0, 1.5,
        )

        down = find(p5, "↓")
        top_stage = find(p5, "Delivery + spray")
        bottom_stage = find(p5, "Combustion")
        stage_center = (top_stage.x0 + top_stage.x1 + bottom_stage.x0 + bottom_stage.x1) / 4
        arrow_center = (down.x0 + down.x1) / 2
        horizontal_error = abs(arrow_center - stage_center)
        turn_midpoint = (
            find(p5, "Mass flow + atomization").y1 + bottom_stage.y0
        ) / 2
        arrow_midpoint = (down.y0 + down.y1) / 2
        vertical_error = abs(arrow_midpoint - turn_midpoint)
        print(
            f"Down-arrow alignment: horizontal error={horizontal_error:.2f} pt; "
            f"vertical error={vertical_error:.2f} pt"
        )
        require(horizontal_error <= 2.0, "down arrow is not centered on the right-hand stage column")
        require(vertical_error <= 3.0, "down arrow is not centered in the inter-stage vertical gap")


if __name__ == "__main__":
    main()
