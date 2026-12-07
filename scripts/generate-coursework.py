#!/usr/bin/env python3
"""Generate source-linked PS1 coursework outputs from authoritative project records."""
from __future__ import annotations

import argparse
import json
import re
import shutil
from datetime import date
from pathlib import Path


def unique_index(source: str, marker: str, label: str) -> int:
    first = source.find(marker)
    if first < 0 or source.find(marker, first + len(marker)) >= 0:
        raise SystemExit(f"Expected exactly one {label} marker; refusing ambiguous extraction.")
    return first


def typst_cell(value: str) -> str:
    return value.replace("\\", "\\\\").replace("]", "\\]")


def contract_values(path: Path) -> dict[str, str]:
    source = path.read_text(encoding="utf-8")
    values: dict[str, str] = {}
    names = (
        "system_description", "system_path", "feedstock_scope",
        "independent_variable", "primary_outcome", "secondary_outcome",
        "no_generator_scope",
    )
    for name in names:
        match = re.search(rf'^#let {name} = ("(?:\\.|[^"\\])*")\s*$', source, re.M)
        if not match:
            raise SystemExit(f"Research contract is missing a string definition for {name}.")
        values[name] = json.loads(match.group(1))
    return values


def typst_text(value: str) -> str:
    return value.replace("\\", "\\\\").replace("#", "\\#").replace("[", "\\[").replace("]", "\\]")


def copy_referenced_assets(chunks: dict[str, str], source_dir: Path, output_dir: Path) -> list[Path]:
    """Copy local image assets referenced by extracted Typst sections beside generated sources."""
    copied: dict[str, Path] = {}
    for chunk_name, chunk in chunks.items():
        for match in re.finditer(r'\\bimage\\(\\s*"([^"]+)"', chunk):
            relative = Path(match.group(1))
            if relative.is_absolute() or ".." in relative.parts:
                raise SystemExit(f"{chunk_name} references an unsafe or non-relative image path: {relative}")
            source_asset = source_dir / relative
            if not source_asset.is_file():
                raise SystemExit(f"{chunk_name} references a missing image asset: {source_asset}")
            destination = output_dir / relative
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source_asset, destination)
            copied[relative.as_posix()] = destination
    return list(copied.values())


def render_activity2(cover_blocks: list[tuple[str, str]]) -> str:
    title = next((raw for options, raw in cover_blocks if "hyphenate: false" in options), None)
    if title is None:
        raise SystemExit("Could not derive the project title from the manuscript cover.")
    submitter_index = next((i for i, (_options, raw) in enumerate(cover_blocks) if " ".join(raw.split()) == "Submitted by:"), None)
    if submitter_index is None:
        raise SystemExit("Could not locate the manuscript's Submitted by roster.")
    roster_parts = [" ".join(raw.split()) for _options, raw in cover_blocks[submitter_index + 1:] if " ".join(raw.split()) and not " ".join(raw.split()).startswith("December ")]
    # The cover roster is a two-column Typst table: surname cell, then given-name cell.
    if len(roster_parts) == 8:
        names = [f"{roster_parts[i]} {roster_parts[i + 1]}" for i in range(0, 8, 2)]
    else:
        names = roster_parts
    if len(names) != 4 or not any("Malgapo" in name for name in names):
        raise SystemExit(f"Expected exactly four manuscript authors including Malgapo; found {names}.")
    leader = next(name for name in names if "Malgapo" in name)
    members = [name for name in names if name != leader]
    expected_members = {"Barotilla", "Dangka", "Enriquez"}
    if {surname for surname in expected_members if any(surname in name for name in members)} != expected_members:
        raise SystemExit(f"Activity 2 manuscript roster does not contain the three owner-specified members: {members}.")
    lines = [
        "#align(center)[",
        '  #text(size: 16pt, weight: "bold")[ACTIVITY 2 — LEADER AND MEMBERS]',
        "  #v(12pt)",
        '  #text(weight: "bold")[Project Title] #linebreak()',
        f"  {typst_text(' '.join(title.split()))}",
        "  #v(14pt)",
        '  #text(weight: "bold")[Leader] #linebreak()',
        f"  {typst_text(leader)}",
        "  #v(10pt)",
        '  #text(weight: "bold")[Members] #linebreak()',
    ]
    lines.extend(f"  {typst_text(name)} #linebreak()" for name in members)
    lines.append("]")
    return "\n".join(lines) + "\n"


def render_activity3(template_path: Path, facts: dict[str, str]) -> str:
    rendered = template_path.read_text(encoding="utf-8")
    for key, value in facts.items():
        rendered = rendered.replace("{{" + key + "}}", value)
    unresolved = re.findall(r"\{\{[^{}]+\}\}", rendered)
    if unresolved:
        raise SystemExit(f"Unresolved Activity 3 research-contract tokens: {unresolved}")
    paragraphs = [part.strip() for part in re.split(r"\n\s*\n", rendered.strip()) if part.strip()]
    if len(paragraphs) != 3:
        raise SystemExit(f"Activity 3 must contain exactly three answer paragraphs; found {len(paragraphs)}.")
    answers = []
    for index, paragraph in enumerate(paragraphs, start=1):
        match = re.match(rf"^{index}\.\s*(.*)$", paragraph, re.S)
        if not match:
            raise SystemExit(f"Activity 3 answer {index} is missing its expected numbered prefix.")
        answers.append(typst_text(" ".join(match.group(1).split())))
    lines = ['#text(size: 16pt, weight: "bold")[ACTIVITY 3 — ANSWERS]', "#v(8pt)"]
    lines.extend(f"+ {answer}" for answer in answers)
    return "\n".join(lines) + "\n"


def render_schedule(schedule_path: Path) -> tuple[str, str]:
    schedule = json.loads(schedule_path.read_text(encoding="utf-8"))
    dated = schedule.get("dated_milestones")
    future = schedule.get("future_work")
    if not isinstance(dated, list) or not dated or not isinstance(future, list):
        raise SystemExit("Schedule must contain dated_milestones and future_work arrays.")
    rows = []
    seen = set()
    for item in dated:
        when = date.fromisoformat(item["date"])
        if when.year != 2026 or not item.get("title") or not item.get("source") or not item.get("source_label") or not item.get("basis"):
            raise SystemExit(f"Incomplete or out-of-scope dated milestone: {item}")
        if item["date"] in seen:
            raise SystemExit(f"Duplicate dated milestone: {item['date']}")
        seen.add(item["date"])
        month_cells = []
        for month in range(8, 13):
            month_cells.append('#circle(radius: 4pt, fill: rgb("#333333"))' if when.month == month else "")
        evidence = f'{item["date"]} · {item["status"]} · {item["source_label"]}'
        cells = [typst_cell(item["title"])] + month_cells + [typst_cell(evidence)]
        rows.append("  [" + "], [".join(cells) + "],")
    future_rows = []
    for item in sorted(future, key=lambda x: x["sequence"]):
        if item.get("date") is not None or not item.get("source") or not item.get("source_label") or not item.get("status"):
            raise SystemExit(f"Future work must remain explicitly undated and sourced: {item}")
        title = typst_cell(item["title"])
        status = typst_cell(item["status"] + " · " + item["source_label"])
        future_rows.append(f"  [{title}], [{status}],")
    return "\n".join(rows), "\n".join(future_rows)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--gantt-template", type=Path, required=True)
    parser.add_argument("--activity3-template", type=Path, required=True)
    parser.add_argument("--schedule", type=Path, required=True)
    parser.add_argument("--research-contract", type=Path, required=True)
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
        return re.sub(r"(?:\s*#pagebreak\(\)\s*)+$", "", chunk).strip()

    chunks = {
        "activity-4-frameworks": clean_chunk(source[introduction:statement_of_problem]),
        "chapter-i": clean_chunk(source[chapter_i:chapter_ii]),
        "chapter-ii": clean_chunk(source[chapter_ii:chapter_iii]),
        "chapter-iii": clean_chunk(source[chapter_iii:references]),
    }
    if any(not chunk for chunk in chunks.values()):
        raise SystemExit("One or more requested manuscript extracts are empty.")
    for chapter, marker in (
        ("chapter-i", "#align(center)[#heading(level: 1, numbering: none)[CHAPTER I:"),
        ("chapter-ii", "#align(center)[#heading(level: 1, numbering: none)[CHAPTER II:"),
        ("chapter-iii", "#align(center)[#heading(level: 1, numbering: none)[CHAPTER III:"),
    ):
        if not chunks[chapter].startswith(marker):
            raise SystemExit(f"{chapter} extract does not begin at its chapter boundary.")
    if "#align(center)[#heading(level: 1, numbering: none)[CHAPTER II:" in chunks["chapter-i"] or "#align(center)[#heading(level: 1, numbering: none)[CHAPTER III:" in chunks["chapter-ii"] or "#align(center)[#heading(level: 1, numbering: none)[REFERENCES]]" in chunks["chapter-iii"]:
        raise SystemExit("A chapter extraction crossed into an adjacent chapter or references.")
    frameworks = chunks["activity-4-frameworks"]
    if not (frameworks.startswith("== Introduction\n") and "== Theoretical Framework\n" in frameworks and "== Conceptual Framework\n" in frameworks):
        raise SystemExit("Activity 4 combined extract is missing one of its three required framework sections.")
    if "== Statement of the Problem\n" in frameworks or "#align(center)[#heading(level: 1, numbering: none)[CHAPTER II:" in frameworks:
        raise SystemExit("Activity 4 combined extract crossed beyond the three requested sections.")
    chunks["activity-4-frameworks"] = frameworks.replace("[*Controlled feedstock and operating conditions*]", "[*Controlled conditions*]")
    chunks["activity-4-frameworks"] = chunks["activity-4-frameworks"].replace("[*System response / dependent variables*]", "[*Measured responses*]")
    chunks["activity-4-frameworks"] = chunks["activity-4-frameworks"].replace("\n#table(", "\n#v(0.5em)\n#table(")

    args.output_dir.mkdir(parents=True, exist_ok=True)
    for stale_source in args.output_dir.glob("*.typ"):
        stale_source.unlink()

    copied_assets = copy_referenced_assets(chunks, args.source.parent, args.output_dir)
    if copied_assets:
        print("Copied referenced Typst assets: " + ", ".join(path.relative_to(args.output_dir).as_posix() for path in copied_assets))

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
#set text(font: "Arial", size: 12pt, lang: "en", hyphenate: false, top-edge: "ascender", bottom-edge: "descender")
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

    chapter_preamble = preamble.replace("margin: 18mm", "margin: 20mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.15em, spacing: 0.65em")
    section_preamble = preamble.replace("size: 12pt", "size: 10pt").replace("margin: 18mm", "margin: 15mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.1em, spacing: 0.35em")
    activity_preamble = preamble.replace("size: 12pt", "size: 11pt").replace("margin: 18mm", "margin: 20mm")

    facts = contract_values(args.research_contract)
    milestone_rows, future_rows = render_schedule(args.schedule)
    gantt = args.gantt_template.read_text(encoding="utf-8")
    for token, value in {
        "__SOURCE_COMMIT__": commit,
        "__SYSTEM_DESCRIPTION__": typst_cell(facts["system_description"]),
        "__MILESTONE_ROWS__": milestone_rows,
        "__FUTURE_ROWS__": future_rows,
    }.items():
        if gantt.count(token) != 1:
            raise SystemExit(f"Gantt template must contain exactly one {token} token.")
        gantt = gantt.replace(token, value)
    (args.output_dir / "activity-1-gantt.typ").write_text(gantt, encoding="utf-8")

    (args.output_dir / "activity-2-leader-members.typ").write_text(
        activity_preamble + render_activity2(cover_blocks), encoding="utf-8"
    )
    (args.output_dir / "activity-3-answers.typ").write_text(
        activity_preamble + render_activity3(args.activity3_template, facts), encoding="utf-8"
    )
    (args.output_dir / "activity-4-frameworks.typ").write_text(
        section_preamble + chunks["activity-4-frameworks"] + "\n", encoding="utf-8"
    )

    for name in ("chapter-i", "chapter-ii", "chapter-iii"):
        chunk = chunks[name]
        body = f'''#context {{
  let cap_i_height = measure(text(top-edge: "cap-height", bottom-edge: "baseline")[I]).height
  assert(cap_i_height > 0pt, message: "Capital-I word-spacing measurement must be positive.")
  set text(spacing: cap_i_height)
  [
{chunk}
  ]
}}
'''
        (args.output_dir / f"{name}.typ").write_text(chapter_preamble + body, encoding="utf-8")

    expected_typst = {
        "activity-1-gantt", "activity-2-leader-members", "activity-3-answers",
        "activity-4-frameworks", "chapter-i", "chapter-ii", "chapter-iii",
    }
    generated_typst = {path.stem for path in args.output_dir.glob("*.typ")}
    if generated_typst != expected_typst:
        raise SystemExit(f"Generated Typst source set mismatch: expected {sorted(expected_typst)}, got {sorted(generated_typst)}")
    for path in args.output_dir.glob("*.typ"):
        generated = path.read_text(encoding="utf-8")
        if commit not in generated or "__SOURCE_COMMIT__" in generated:
            raise SystemExit(f"Missing or unresolved source provenance in {path.name}")
    print(f"Generated seven grouped coursework PDFs from the manuscript, research contract, and Activity 3 template at {commit}.")


if __name__ == "__main__":
    main()
