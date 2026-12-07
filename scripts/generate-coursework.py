#!/usr/bin/env python3
"""Generate source-synchronized PS1 classroom extracts from the authoritative manuscript."""
from __future__ import annotations

import argparse
import re
import textwrap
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
    # Shorten standalone table headers while retaining the full original labels in a nearby note.
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*Controlled feedstock and operating conditions*]", "[*Controlled conditions*]")
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*System response / dependent variables*]", "[*Measured responses*]")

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
    cover_match = re.search(r"#align\(center\)\[\s*#v\(18mm\)", source[:chapter_i])
    cover_start = cover_match.start() if cover_match else -1
    if cover_start < 0 or cover_start >= chapter_i:
        raise SystemExit("Could not locate the manuscript cover before Chapter I.")
    cover_break = source.find("#pagebreak()", cover_start)
    if cover_break < 0:
        raise SystemExit("The manuscript cover page has no terminating page break.")
    cover_source = source[cover_start:cover_break]
    cover_blocks = re.findall(r"#text\(([^)]*)\)\[([\s\S]*?)\]", cover_source)
    if len(cover_blocks) < 10:
        raise SystemExit(f"Manuscript cover extraction found only {len(cover_blocks)} text blocks.")

    cover_lines = ["#align(center)[", "  #set text(spacing: 100%)", "  #v(18mm)"]
    for options, raw_text in cover_blocks:
        value = " ".join(raw_text.split())
        if not value:
            continue
        if value.startswith("December "):
            cover_lines.append("  #v(16mm)")
        for line in textwrap.wrap(value, width=54, break_long_words=False, break_on_hyphens=False):
            cover_lines.append(f"  #text({options})[{line}] \\")
        if value == "COLLEGE OF ENGINEERING":
            cover_lines.append("  #v(24mm)")
        elif "hyphenate: false" in options:
            cover_lines.append("  #v(12mm)")
        elif value.startswith("In Partial Fulfillment"):
            cover_lines.append("  #v(14mm)")
        elif value == "Engr. Mark Nino Javier":
            cover_lines.append("  #v(8mm)")
    cover_lines.extend(["]", "#pagebreak()"])
    source_cover = "\n".join(cover_lines) + "\n"

    chapter_preamble = preamble.replace("margin: 18mm", "margin: 20mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.15em, spacing: 0.65em")
    chapter_preamble = chapter_preamble.replace(
        'spacing: 100%, top-edge: "ascender", bottom-edge: "descender"',
        'top-edge: "ascender", bottom-edge: "descender"'
    )
    chapter_preamble += '''
#show: document => context {
  let cap_i_height = measure(text(top-edge: "cap-height", bottom-edge: "baseline")[I]).height
  assert(cap_i_height > 0pt, message: "Capital-I word-spacing measurement must be positive.")
  set text(spacing: cap_i_height)
  document
}
'''
    for name, chunk in chunks.items():
        if name == "chapters-i-iii":
            # Reuse the manuscript's exact layout preamble and cover so the extracted
            # submission PDF retains the same typography and title-page composition.
            document = chapter_preamble + source_cover + chunk + "\n"
        else:
            section_preamble = preamble.replace("size: 12pt", "size: 10pt").replace("margin: 18mm", "margin: 15mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.1em, spacing: 0.35em")
            document = section_preamble + chunk + "\n"
        (args.output_dir / f"{name}.typ").write_text(document, encoding="utf-8")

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
