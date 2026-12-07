#!/usr/bin/env python3
"""Generate source-synchronized PS1 classroom extracts from the authoritative manuscript."""
from __future__ import annotations

import argparse
import re
from pathlib import Path


def unique_index(source: str, marker: str, label: str) -> int:
    first = source.find(marker)
    if first < 0 or source.find(marker, first + len(marker)) >= 0:
        raise SystemExit(f"Expected exactly one {label} marker; refusing ambiguous extraction.")
    return first


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--gantt-template", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument("--source-commit", default="local")
    args = parser.parse_args()

    source = args.source.read_text(encoding="utf-8")
    commit = args.source_commit if re.fullmatch(r"[0-9a-f]{40}", args.source_commit) else "uncommitted-local-build"

    chapter_i = unique_index(source, "#align(center)[#heading(level: 1, numbering: none)[CHAPTER I:", "Chapter I")
    chapter_ii = unique_index(source, "#align(center)[#heading(level: 1, numbering: none)[CHAPTER II:", "Chapter II")
    chapter_iii = unique_index(source, "#align(center)[#heading(level: 1, numbering: none)[CHAPTER III:", "Chapter III")
    references = unique_index(source, "#align(center)[#heading(level: 1, numbering: none)[REFERENCES]]", "References")
    introduction = unique_index(source, "== Introduction\n", "Introduction section")
    theoretical = unique_index(source, "== Theoretical Framework\n", "Theoretical Framework section")
    conceptual = unique_index(source, "== Conceptual Framework\n", "Conceptual Framework section")
    statement_of_problem = unique_index(source, "== Statement of the Problem\n", "Statement of the Problem section")

    positions = [chapter_i, introduction, theoretical, conceptual, statement_of_problem, chapter_ii, chapter_iii, references]
    if positions != sorted(positions):
        raise SystemExit("Manuscript section markers are not in the expected Chapter I–III order.")
    if not (chapter_i < introduction < theoretical < conceptual < statement_of_problem < chapter_ii < chapter_iii < references):
        raise SystemExit("Extraction boundaries overlap or are out of order.")

    def clean_chunk(chunk: str) -> str:
        # Remove a trailing manuscript page break when the extracted section becomes standalone.
        return re.sub(r"(?:\s*#pagebreak\(\)\s*)+$", "", chunk).strip()

    chunks = {
        "introduction": clean_chunk(source[introduction:theoretical]),
        "theoretical-framework": clean_chunk(source[theoretical:conceptual]),
        "conceptual-framework": clean_chunk(source[conceptual:statement_of_problem]),
        "chapters-i-iii": clean_chunk(source[chapter_i:]),
    }
    if any(not chunk for chunk in chunks.values()):
        raise SystemExit("One or more manuscript extracts are empty.")
    if not chunks["chapters-i-iii"].startswith("#align(center)[#heading(level: 1, numbering: none)[CHAPTER I:"):
        raise SystemExit("Combined chapter extract does not begin at Chapter I.")
    if "CHAPTER III: METHODOLOGY" not in chunks["chapters-i-iii"] or "REFERENCES" not in chunks["chapters-i-iii"]:
        raise SystemExit("Combined chapter extract is missing Chapter III or References.")
    if "Statement of the Problem" in chunks["conceptual-framework"]:
        raise SystemExit("Conceptual Framework extract crossed into the next Chapter I section.")
    # Explicit header line breaks preserve the original wording while preventing narrow-column overlap.
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*Controlled feedstock and operating conditions*]", "[*Controlled feedstock and operating* #linebreak() *conditions*]")
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*Independent variable*]", "[*Independent* #linebreak() *variable*]")
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*System response / dependent variables*]", "[*System response / dependent* #linebreak() *variables*]")

    args.output_dir.mkdir(parents=True, exist_ok=True)
    for stale_source in args.output_dir.glob("*.typ"):
        stale_source.unlink()

    preamble = f'''// Generated from manuscript/revised_proposal.typ. Do not edit this build output.
#import "../../research/research-contract.typ": *
#let source_commit = "{commit}"
#set page(
  paper: "a4",
  margin: 18mm,
  numbering: "1",
  header: context align(right)[#text(size: 8pt, fill: luma(90))[PROJECT STUDY 1 | SOURCE-SYNCHRONIZED EXTRACT]],
  footer: context align(center)[#text(size: 8pt)[Source commit: #source_commit · Page #counter(page).display("1")]],
)
#set text(font: "Arial", size: 12pt, lang: "en", hyphenate: false, spacing: 100%, top-edge: "ascender", bottom-edge: "descender")
#show math.equation: set text(font: "New Computer Modern Math", size: 12pt)
#show math.frac: it => math.display(it)
#set par(justify: false, leading: 0.12em, spacing: 0.45em, first-line-indent: 1em)
#set heading(numbering: none)
#show heading.where(level: 1): set text(size: 12pt, weight: "bold")
#show heading.where(level: 2): set text(size: 12pt, weight: "bold")
#show heading.where(level: 3): set text(size: 12pt, weight: "bold", style: "italic")
#set table(stroke: none, column-gutter: 1em, row-gutter: 1em, inset: (x: 2pt, y: 1pt), align: left)
#set table.cell(breakable: false)
#set list(marker: "–", indent: 1.2em, body-indent: 0.45em)
#set enum(numbering: "1.")
'''
    for name, chunk in chunks.items():
        cover = ""
        if name == "chapters-i-iii":
            cover = '''#align(center)[
  #v(18mm)
  #text(size: 12pt, weight: "bold")[REPUBLIC OF THE PHILIPPINES]
  #v(3mm)
  #text(size: 12pt, weight: "bold")[EULOGIO “AMANG” RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY]
  #v(2mm)
  #text(size: 12pt)[Nagtahan, Sampaloc, Manila 1008]
  #v(2mm)
  #text(size: 12pt, weight: "bold")[COLLEGE OF ENGINEERING]
  #v(24mm)
  #block(width: 100%)[
    #align(center)[
      #text(size: 11pt, weight: "bold")[DESIGN, FABRICATION, AND EXPERIMENTAL EVALUATION OF AN INTEGRATED]
      #v(1mm)
      #text(size: 11pt, weight: "bold")[WASTE COOKING OIL-FIRED BOILER–STEAM-EXPANDER SYSTEM:]
      #v(1mm)
      #text(size: 11pt, weight: "bold")[EFFECT OF ATOMIZER-INLET WCO TEMPERATURE ON SHAFT POWER]
    ]
  ]
  #v(10mm)
  #text(size: 12pt, weight: "bold")[CHAPTERS I–III]
  #v(3mm)
  #text(size: 12pt)[A Project Study 1 Proposal]
  #v(14mm)
  #text(size: 12pt, weight: "bold")[Submitted by:]
  #v(2mm)
  #text(size: 12pt)[Barotilla, Mark Neil C.]
  #v(1mm)
  #text(size: 12pt)[Dangka, Iman E.]
  #v(1mm)
  #text(size: 12pt)[Enriquez, Ernest Jan]
  #v(1mm)
  #text(size: 12pt)[Malgapo, Mark Justin]
  #v(12mm)
  #text(size: 12pt)[December 2026]
]
#pagebreak()
'''
        if name == "chapters-i-iii":
            section_preamble = preamble.replace("margin: 18mm", "margin: 20mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.15em, spacing: 0.65em")
        else:
            section_preamble = preamble.replace("size: 12pt", "size: 10pt").replace("margin: 18mm", "margin: 15mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.1em, spacing: 0.35em")
        (args.output_dir / f"{name}.typ").write_text(section_preamble + cover + chunk + "\n", encoding="utf-8")

    gantt = args.gantt_template.read_text(encoding="utf-8")
    if gantt.count("__SOURCE_COMMIT__") != 1:
        raise SystemExit("Gantt source must contain exactly one __SOURCE_COMMIT__ provenance token.")
    (args.output_dir / "gantt.typ").write_text(gantt.replace("__SOURCE_COMMIT__", commit), encoding="utf-8")

    expected = {"introduction", "theoretical-framework", "conceptual-framework", "chapters-i-iii", "gantt"}
    generated = {path.stem for path in args.output_dir.glob("*.typ")}
    if generated != expected:
        raise SystemExit(f"Generated source set mismatch: expected {sorted(expected)}, got {sorted(generated)}")
    for path in args.output_dir.glob("*.typ"):
        text = path.read_text(encoding="utf-8")
        if commit not in text or "__SOURCE_COMMIT__" in text:
            raise SystemExit(f"Missing or unresolved provenance in {path.name}")
    print(f"Generated {len(expected)} source-synchronized Typst documents from {args.source}; source commit {commit}.")


if __name__ == "__main__":
    main()
