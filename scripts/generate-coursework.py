#!/usr/bin/env python3
"""Generate source-linked PS1 coursework outputs from authoritative project records."""
from __future__ import annotations

import argparse
import json
import re
import textwrap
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
    names = ("feedstock_scope", "independent_variable", "primary_outcome",
             "secondary_outcome", "no_generator_scope")
    for name in names:
        definitions = [line.partition("=")[2].strip() for line in source.splitlines() if line.startswith(f"#let {name} =")]
        if len(definitions) != 1:
            raise SystemExit(f"Research contract must define {name} exactly once.")
        values[name] = json.loads(definitions[0])
        if not match:
            raise SystemExit(f"Research contract is missing a string definition for {name}.")
        values[name] = json.loads(match.group(1))
    return values


def render_roles(path: Path) -> str:
    source = path.read_text(encoding="utf-8")
    marker = "## 10. Name mapping and acceptance"
    if source.count(marker) != 1:
        raise SystemExit("Expected exactly one canonical role name-mapping section.")
    section = source.split(marker, 1)[1].split("## 11.", 1)[0]
    rows = re.findall(
        r'^\|\s*([^|]+?)\s*\|\s*Member\s+(\d+)\s+—\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|$',
        section, re.M
    )
    if len(rows) != 4 or {int(row[1]) for row in rows} != {1, 2, 3, 4}:
        raise SystemExit("Canonical role charter must map exactly four named members to roles 1–4.")
    return "".join(
        f"- {name.strip()} — {role.strip()} (Member {slot})\n"
        for name, slot, role, _status in sorted(rows, key=lambda row: int(row[1]))
    )


def render_activity3(template_path: Path, facts: dict[str, str]) -> str:
    rendered = template_path.read_text(encoding="utf-8")
    for key, value in facts.items():
        rendered = rendered.replace("{{" + key + "}}", value)
    unresolved = re.findall(r"\{\{[^{}]+\}\}", rendered)
    if unresolved:
        raise SystemExit(f"Unresolved Activity 3 research-contract tokens: {unresolved}")
    if not rendered.startswith("1. ") or "\n2. " not in rendered or "\n3. " not in rendered:
        raise SystemExit("Activity 3 must remain a plain three-item numbered Markdown list.")
    return rendered.rstrip() + "\n"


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
        if when.year != 2026 or not item.get("title") or not item.get("source") or not item.get("basis"):
            raise SystemExit(f"Incomplete or out-of-scope dated milestone: {item}")
        if item["date"] in seen:
            raise SystemExit(f"Duplicate dated milestone: {item['date']}")
        seen.add(item["date"])
        month_cells = []
        for month in range(8, 13):
            month_cells.append('#circle(radius: 4pt, fill: rgb("#333333"))' if when.month == month else "")
        evidence = f'{item["date"]} · {item["status"]} · {item["source"]}'
        cells = [typst_cell(item["title"])] + month_cells + [typst_cell(evidence)]
        rows.append("  [" + "], [".join(cells) + "],")
    future_rows = []
    for item in sorted(future, key=lambda x: x["sequence"]):
        if item.get("date") is not None or not item.get("source") or not item.get("status"):
            raise SystemExit(f"Future work must remain explicitly undated and sourced: {item}")
        title = typst_cell(item["title"])
        status = typst_cell(item["status"] + " · " + item["source"])
        future_rows.append(f"  [{title}], [{status}],")
    return "\n".join(rows), "\n".join(future_rows)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--gantt-template", type=Path, required=True)
    parser.add_argument("--team-roles", type=Path, required=True)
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
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*Controlled feedstock and operating conditions*]", "[*Controlled conditions*]")
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*System response / dependent variables*]", "[*Measured responses*]")
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("\n#table(", "\n#v(0.5em)\n#table(")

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
    cover_lines = ["#align(center)[", "  #set par(leading: 0.65em)", "  #v(18mm)"]
    for options, raw_text in cover_blocks:
        value = " ".join(raw_text.split())
        if not value:
            continue
        if value.startswith("December "):
            cover_lines.append("  #v(16mm)")
        for line in textwrap.wrap(value, width=40, break_long_words=False, break_on_hyphens=False):
            cover_lines.append(f"  #text({options})[{line}]")
            cover_lines.append("  #v(1mm)")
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
    for name, chunk in chunks.items():
        if name == "chapters-i-iii":
            body = f'''#context {{
  let cap_i_height = measure(text(top-edge: "cap-height", bottom-edge: "baseline")[I]).height
  assert(cap_i_height > 0pt, message: "Capital-I word-spacing measurement must be positive.")
  set text(spacing: cap_i_height)
  [
{chunk}
  ]
}}
'''
            document = chapter_preamble + source_cover + body
        else:
            section_preamble = preamble.replace("size: 12pt", "size: 10pt").replace("margin: 18mm", "margin: 15mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.1em, spacing: 0.35em")
            document = section_preamble + chunk + "\n"
        (args.output_dir / f"{name}.typ").write_text(document, encoding="utf-8")

    milestone_rows, future_rows = render_schedule(args.schedule)
    gantt = args.gantt_template.read_text(encoding="utf-8")
    for token, value in {
        "__SOURCE_COMMIT__": commit,
        "__MILESTONE_ROWS__": milestone_rows,
        "__FUTURE_ROWS__": future_rows,
    }.items():
        if gantt.count(token) != 1:
            raise SystemExit(f"Gantt template must contain exactly one {token} token.")
        gantt = gantt.replace(token, value)
    (args.output_dir / "gantt.typ").write_text(gantt, encoding="utf-8")

    facts = contract_values(args.research_contract)
    (args.output_dir / "activity-2-team-roles.md").write_text(render_roles(args.team_roles), encoding="utf-8")
    (args.output_dir / "activity-3-prototype-validation.md").write_text(
        render_activity3(args.activity3_template, facts), encoding="utf-8"
    )

    expected_typst = {"introduction", "theoretical-framework", "conceptual-framework", "chapters-i-iii", "gantt"}
    generated_typst = {path.stem for path in args.output_dir.glob("*.typ")}
    if generated_typst != expected_typst:
        raise SystemExit(f"Generated Typst source set mismatch: expected {sorted(expected_typst)}, got {sorted(generated_typst)}")
    for path in args.output_dir.glob("*.typ"):
        generated = path.read_text(encoding="utf-8")
        if commit not in generated or "__SOURCE_COMMIT__" in generated:
            raise SystemExit(f"Missing or unresolved source provenance in {path.name}")
    for path in args.output_dir.glob("*.md"):
        generated = path.read_text(encoding="utf-8")
        if "{{" in generated or "}}" in generated:
            raise SystemExit(f"Unresolved template token in {path.name}")
    print(f"Generated five Typst documents and two Markdown activity responses from manuscript, research contract, team-role charter, and schedule sources at {commit}.")


if __name__ == "__main__":
    main()
, source, re.M)
        if not match:
            raise SystemExit(f"Research contract is missing a string definition for {name}.")
        values[name] = json.loads(match.group(1))
    return values


def render_roles(path: Path) -> str:
    source = path.read_text(encoding="utf-8")
    marker = "## 10. Name mapping and acceptance"
    if source.count(marker) != 1:
        raise SystemExit("Expected exactly one canonical role name-mapping section.")
    section = source.split(marker, 1)[1].split("## 11.", 1)[0]
    rows = re.findall(
        r'^\|\s*([^|]+?)\s*\|\s*Member\s+(\d+)\s+—\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|$',
        section, re.M
    )
    if len(rows) != 4 or {int(row[1]) for row in rows} != {1, 2, 3, 4}:
        raise SystemExit("Canonical role charter must map exactly four named members to roles 1–4.")
    return "".join(
        f"- {name.strip()} — {role.strip()} (Member {slot})\n"
        for name, slot, role, _status in sorted(rows, key=lambda row: int(row[1]))
    )


def render_activity3(template_path: Path, facts: dict[str, str]) -> str:
    rendered = template_path.read_text(encoding="utf-8")
    for key, value in facts.items():
        rendered = rendered.replace("{{" + key + "}}", value)
    unresolved = re.findall(r"\{\{[^{}]+\}\}", rendered)
    if unresolved:
        raise SystemExit(f"Unresolved Activity 3 research-contract tokens: {unresolved}")
    if not rendered.startswith("1. ") or "\n2. " not in rendered or "\n3. " not in rendered:
        raise SystemExit("Activity 3 must remain a plain three-item numbered Markdown list.")
    return rendered.rstrip() + "\n"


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
        if when.year != 2026 or not item.get("title") or not item.get("source") or not item.get("basis"):
            raise SystemExit(f"Incomplete or out-of-scope dated milestone: {item}")
        if item["date"] in seen:
            raise SystemExit(f"Duplicate dated milestone: {item['date']}")
        seen.add(item["date"])
        month_cells = []
        for month in range(8, 13):
            month_cells.append('#circle(radius: 4pt, fill: rgb("#333333"))' if when.month == month else "")
        evidence = f'{item["date"]} · {item["status"]} · {item["source"]}'
        cells = [typst_cell(item["title"])] + month_cells + [typst_cell(evidence)]
        rows.append("  [" + "], [".join(cells) + "],")
    future_rows = []
    for item in sorted(future, key=lambda x: x["sequence"]):
        if item.get("date") is not None or not item.get("source") or not item.get("status"):
            raise SystemExit(f"Future work must remain explicitly undated and sourced: {item}")
        title = typst_cell(item["title"])
        status = typst_cell(item["status"] + " · " + item["source"])
        future_rows.append(f"  [{title}], [{status}],")
    return "\n".join(rows), "\n".join(future_rows)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--gantt-template", type=Path, required=True)
    parser.add_argument("--team-roles", type=Path, required=True)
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
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*Controlled feedstock and operating conditions*]", "[*Controlled conditions*]")
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("[*System response / dependent variables*]", "[*Measured responses*]")
    chunks["conceptual-framework"] = chunks["conceptual-framework"].replace("\n#table(", "\n#v(0.5em)\n#table(")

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
    cover_lines = ["#align(center)[", "  #set par(leading: 0.65em)", "  #v(18mm)"]
    for options, raw_text in cover_blocks:
        value = " ".join(raw_text.split())
        if not value:
            continue
        if value.startswith("December "):
            cover_lines.append("  #v(16mm)")
        for line in textwrap.wrap(value, width=40, break_long_words=False, break_on_hyphens=False):
            cover_lines.append(f"  #text({options})[{line}]")
            cover_lines.append("  #v(1mm)")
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
    for name, chunk in chunks.items():
        if name == "chapters-i-iii":
            body = f'''#context {{
  let cap_i_height = measure(text(top-edge: "cap-height", bottom-edge: "baseline")[I]).height
  assert(cap_i_height > 0pt, message: "Capital-I word-spacing measurement must be positive.")
  set text(spacing: cap_i_height)
  [
{chunk}
  ]
}}
'''
            document = chapter_preamble + source_cover + body
        else:
            section_preamble = preamble.replace("size: 12pt", "size: 10pt").replace("margin: 18mm", "margin: 15mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.1em, spacing: 0.35em")
            document = section_preamble + chunk + "\n"
        (args.output_dir / f"{name}.typ").write_text(document, encoding="utf-8")

    milestone_rows, future_rows = render_schedule(args.schedule)
    gantt = args.gantt_template.read_text(encoding="utf-8")
    for token, value in {
        "__SOURCE_COMMIT__": commit,
        "__MILESTONE_ROWS__": milestone_rows,
        "__FUTURE_ROWS__": future_rows,
    }.items():
        if gantt.count(token) != 1:
            raise SystemExit(f"Gantt template must contain exactly one {token} token.")
        gantt = gantt.replace(token, value)
    (args.output_dir / "gantt.typ").write_text(gantt, encoding="utf-8")

    facts = contract_values(args.research_contract)
    (args.output_dir / "activity-2-team-roles.md").write_text(render_roles(args.team_roles), encoding="utf-8")
    (args.output_dir / "activity-3-prototype-validation.md").write_text(
        render_activity3(args.activity3_template, facts), encoding="utf-8"
    )

    expected_typst = {"introduction", "theoretical-framework", "conceptual-framework", "chapters-i-iii", "gantt"}
    generated_typst = {path.stem for path in args.output_dir.glob("*.typ")}
    if generated_typst != expected_typst:
        raise SystemExit(f"Generated Typst source set mismatch: expected {sorted(expected_typst)}, got {sorted(generated_typst)}")
    for path in args.output_dir.glob("*.typ"):
        generated = path.read_text(encoding="utf-8")
        if commit not in generated or "__SOURCE_COMMIT__" in generated:
            raise SystemExit(f"Missing or unresolved source provenance in {path.name}")
    for path in args.output_dir.glob("*.md"):
        generated = path.read_text(encoding="utf-8")
        if "{{" in generated or "}}" in generated:
            raise SystemExit(f"Unresolved template token in {path.name}")
    print(f"Generated five Typst documents and two Markdown activity responses from manuscript, research contract, team-role charter, and schedule sources at {commit}.")


if __name__ == "__main__":
    main()
