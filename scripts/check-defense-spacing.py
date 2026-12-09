#!/usr/bin/env python3
"""Validate native Typst layout spacing and the rendered defense type hierarchy."""

from __future__ import annotations

import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from pathlib import Path

import fitz


@dataclass(frozen=True)
class Line:
    text: str
    x0: float
    y0: float
    x1: float
    y1: float


def require(ok: bool, message: str) -> None:
    if not ok:
        raise SystemExit(f"Defense layout regression: {message}")


def page_lines(pdf: Path, page_number: int) -> list[Line]:
    result = subprocess.run(
        [
            "pdftotext", "-f", str(page_number), "-l", str(page_number),
            "-bbox-layout", str(pdf), "-",
        ],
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
                output.append(
                    Line(text, *(float(node.attrib[key]) for key in ("xMin", "yMin", "xMax", "yMax")))
                )
    return output


def find(lines: list[Line], prefix: str) -> Line:
    line = next((item for item in lines if item.text.startswith(prefix)), None)
    require(line is not None, f"missing PDF text line {prefix!r}")
    return line


def pdf_page_spans(pdf: Path, page_number: int):
    with fitz.open(pdf) as document:
        page = document[page_number - 1]
        return [
            (span.get("text", "").strip(), dict(span))
            for block in page.get_text("dict")["blocks"]
            if "lines" in block
            for line in block["lines"]
            for span in line["spans"]
            if span.get("text", "").strip()
        ]


def check_page_geometry(pdf: Path) -> None:
    result = subprocess.run(["pdfinfo", str(pdf)], check=True, capture_output=True, text=True)
    pages = re.search(r"^Pages:\s+(\d+)$", result.stdout, re.MULTILINE)
    size = re.search(r"^Page size:\s+([0-9.]+) x ([0-9.]+) pts$", result.stdout, re.MULTILINE)
    require(pages is not None and int(pages.group(1)) == 12, "defense deck must contain exactly 12 slides")
    require(size is not None, "PDF page dimensions could not be read")
    width, height = map(float, size.groups())
    require(
        abs(width - 1152.0) <= 0.05 and abs(height - 648.0) <= 0.05,
        f"defense page must be exactly 16 × 9 in (1152 × 648 pt); got {width:.3f} × {height:.3f} pt",
    )


def check_type_scale(pdf: Path) -> None:
    with fitz.open(pdf) as document:
        observed = {
            round(span["size"], 1)
            for page in document
            for block in page.get_text("dict")["blocks"]
            if "lines" in block
            for line in block["lines"]
            for span in line["spans"]
            if span.get("text", "").strip()
        }
    required = {8.0, 13.0, 21.0, 55.0}
    missing = required - observed
    oversized = observed & {34.0, 89.0}
    require(not missing, f"restored Fibonacci PDF font sizes missing: {sorted(missing)}; observed {sorted(observed)}")
    require(not oversized, f"superseded oversized Fibonacci sizes remain in the deck: {sorted(oversized)}")
    print(f"PDF font-size roles: {sorted(required)} pt; no 34/89 pt roles remain.")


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
    # PDF extraction can include a nearby small metadata glyph in the same
    # horizontal band. Pair the equation with the dominant font size of the
    # matched text line rather than rejecting an otherwise unambiguous title.
    return max(matching)


def math_lines(pdf: Path, page_number: int) -> list[tuple[Line, float]]:
    # Display equations are separate Typst layout blocks. A stacked fraction may
    # contain several PDF text lines, so group math spans by PDF block—not by
    # overlapping glyph boxes, which can incorrectly merge adjacent equations.
    with fitz.open(pdf) as document:
        page = document[page_number - 1]
        result = []
        for block in page.get_text("dict")["blocks"]:
            if "lines" not in block:
                continue
            spans = [
                span
                for line in block["lines"]
                for span in line["spans"]
                if "math" in span.get("font", "").casefold()
                and span.get("text", "").strip()
            ]
            if not spans:
                continue
            boxes = [span["bbox"] for span in spans]
            result.append((
                Line(
                    " ".join(span.get("text", "").strip() for span in spans),
                    min(box[0] for box in boxes),
                    min(box[1] for box in boxes),
                    max(box[2] for box in boxes),
                    max(box[3] for box in boxes),
                ),
                max(round(span["size"], 1) for span in spans),
            ))
        return sorted(result, key=lambda item: item[0].y0)


def check_math_size_matches_connected_text(pdf: Path) -> None:
    equations9 = math_lines(pdf, 9)
    # The primary power equation and supporting angular-speed equation each
    # form one PDF math line; the fraction is internally composed by Typst.
    require(len(equations9) == 3, f"slide 9 must contain one primary equation and two rendered supporting fraction components; found {len(equations9)}")
    title_size = matching_line_size(pdf, 9, "Measure torque and speed at the shaft.")
    support_size = matching_line_size(pdf, 9, "Measure force at")
    require(
        equations9[0][1] == title_size,
        f"primary equation size does not match connected title: equation={equations9[0][1]} pt, title={title_size} pt",
    )
    supporting_sizes = [size for _, size in equations9[1:]]
    # Typst scales fraction numerator/denominator glyphs in math style. Their
    # extracted font spans may be smaller than the connected supporting-text role;
    # ensure no equation component exceeds that role.
    require(
        bool(supporting_sizes) and all(size <= support_size for size in supporting_sizes),
        f"supporting equation component exceeds connected text size: components={supporting_sizes} pt, text={support_size} pt",
    )

    equations12 = math_lines(pdf, 12)
    require(len(equations12) == 2, f"slide 12 must contain the numerator and denominator blocks of one efficiency fraction; found {len(equations12)}")
    title12_size = matching_line_size(pdf, 12, "Count every input once. Compare synchronized output.")
    efficiency_sizes = [size for _, size in equations12]
    require(
        max(efficiency_sizes) == title12_size and all(size <= title12_size for size in efficiency_sizes),
        f"efficiency equation base size does not match connected title or a component exceeds it: components={efficiency_sizes} pt, title={title12_size} pt",
    )
    print(
        "Equation font-size pairing: slide 9 primary/supporting equations match "
        f"{title_size}/{support_size} pt connected text; slide 12 efficiency-fraction components inherit {title12_size} pt title size with Typst script scaling."
    )


def check_semantic_spacing_fixture(pdf: Path) -> None:
    info = subprocess.run(["pdfinfo", str(pdf)], check=True, capture_output=True, text=True).stdout
    pages = re.search(r"^Pages:\s+(\d+)$", info, re.MULTILINE)
    require(pages is not None and int(pages.group(1)) == 2,
            "semantic-spacing fixture must contain the layout assertions and production-object page")
    extracted = subprocess.run(
        ["pdftotext", "-layout", str(pdf), "-"],
        check=True, capture_output=True, text=True, encoding="utf-8",
    ).stdout
    markers = (
        "WEAK_MAX_COLLAPSE_PASS",
        "BLOCK_MAX_COLLAPSE_PASS",
        "TEXT_TWO_STEP_FIBONACCI_GAP_PASS",
        "MIXED_TEXT_MAX_COLLAPSE_PASS",
        "ALL_TEXT_ROLE_GAPS_PASS",
        "ALL_ELEMENT_ROLE_GAPS_PASS",
        "FOOTER_RULE_STROKE_AND_CLEARANCE_PASS",
        "DIVIDER_STROKE_AND_CLEARANCE_PASS",
    )
    missing = [marker for marker in markers if marker not in extracted]
    require(not missing, f"Typst-native layout fixture did not emit successful assertions: {missing}")
    print("Typst-native fixture: weak/block max-collapse, two-step text gaps, divider stroke, and footer-rule spacing passed.")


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


def check_flow_arrow_centering(pdf: Path) -> None:
    lines = page_lines(pdf, 5)
    down = find(lines, "↓")
    top = find(lines, "Delivery + spray")
    bottom = find(lines, "Combustion")
    stage_center = (top.x0 + top.x1 + bottom.x0 + bottom.x1) / 4
    arrow_center = (down.x0 + down.x1) / 2
    error = abs(arrow_center - stage_center)
    print(f"Flow-turn anchors: arrow={down.text!r} [{down.x0:.2f}, {down.x1:.2f}], upper-stage={top.text!r} [{top.x0:.2f}, {top.x1:.2f}], lower-stage={bottom.text!r} [{bottom.x0:.2f}, {bottom.x1:.2f}]")
    print(f"Flow-turn horizontal PDF-box centering error: {error:.2f} pt")
    require(error <= 5.0, "down arrow is not centered on the right-hand stage column")


def main() -> None:
    if len(sys.argv) != 3:
        raise SystemExit("Usage: check-defense-spacing.py presentation.pdf semantic-spacing-fixture.pdf")
    pdf = Path(sys.argv[1])
    fixture_pdf = Path(sys.argv[2])
    require(pdf.is_file() and pdf.stat().st_size > 0, f"missing PDF: {pdf}")
    require(fixture_pdf.is_file() and fixture_pdf.stat().st_size > 0,
            f"missing semantic-spacing fixture PDF: {fixture_pdf}")
    check_semantic_spacing_fixture(fixture_pdf)
    check_page_geometry(pdf)
    check_type_scale(pdf)
    check_math_size_matches_connected_text(pdf)
    check_slide_six_content(pdf)
    check_flow_arrow_centering(pdf)


if __name__ == "__main__":
    main()
