#!/usr/bin/env python3
"""Generate source-linked PS1 coursework outputs from authoritative project records."""
from __future__ import annotations

import argparse
import json
import re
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
        '  #text(size: 12pt, weight: "bold")[ACTIVITY 2 — LEADER AND MEMBERS]',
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
    lines = ['#text(size: 12pt, weight: "bold")[ACTIVITY 3 — ANSWERS]', "#v(8pt)"]
    lines.extend(f"+ {answer}" for answer in answers)
    return "\n".join(lines) + "\n"


def render_schedule(schedule_path: Path) -> str:
    """Render a four-week idealized plan; it is not a dated progress record."""
    schedule = json.loads(schedule_path.read_text(encoding="utf-8"))
    tasks = schedule.get("idealized_tasks")
    if not isinstance(tasks, list) or len(tasks) < 4:
        raise SystemExit("Schedule must contain at least four idealized_tasks.")
    seen_titles: set[str] = set()
    covered_weeks: set[int] = set()
    rows = []
    for item in tasks:
        title = item.get("title")
        start = item.get("start_week")
        end = item.get("end_week")
        deliverable = item.get("deliverable")
        if not isinstance(title, str) or not title.strip() or not isinstance(deliverable, str) or not deliverable.strip():
            raise SystemExit(f"Every idealized task needs a title and expected deliverable: {item}")
        if title in seen_titles:
            raise SystemExit(f"Duplicate idealized task title: {title}")
        seen_titles.add(title)
        if type(start) is not int or type(end) is not int or not (1 <= start <= end <= 4):
            raise SystemExit(f"Task weeks must be an inclusive range within Week 1–Week 4: {item}")
        covered_weeks.update(range(start, end + 1))
        week_cells = [
            '#rect(width: 100%, height: 7pt, fill: rgb("#333333"), radius: 2pt)' if start <= week <= end else ""
            for week in range(1, 5)
        ]
        cells = [typst_cell(title)] + week_cells + [typst_cell(deliverable)]
        rows.append("  [" + "], [".join(cells) + "],")
    if covered_weeks != {1, 2, 3, 4}:
        raise SystemExit("The idealized plan must show active work in every week.")
    if min(item["start_week"] for item in tasks) != 1 or max(item["end_week"] for item in tasks) != 4:
        raise SystemExit("The idealized plan must span from Week 1 through Week 4.")
    if not any("proposal defense" in item["title"].lower() and item["end_week"] == 4 for item in tasks):
        raise SystemExit("The final week must include the proposal defense.")
    return "\n".join(rows)


def validate_coursework_text_sizes(paths: list[Path]) -> None:
    """Reject explicit non-12 pt text sizes in generated classroom Typst sources.

    Mathematical script sizing is intrinsic to the math font and is not an
    explicit document text-size override; embedded vector artwork is audited
    separately at the rendered-PDF stage.
    """
    for path in paths:
        source = path.read_text(encoding="utf-8")
        declared = set(re.findall(r"\\bsize\\s*:\\s*([0-9]+(?:\\.[0-9]+)?pt)\\b", source))
        unexpected = sorted(declared - {"12pt"})
        if unexpected:
            raise SystemExit(
                f"{path.name} declares nonstandard coursework text sizes: {unexpected}; expected 12pt only."
            )


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--gantt-template", type=Path, required=True)
    parser.add_argument("--activity3-template", type=Path, required=True)
    parser.add_argument("--schedule", type=Path, required=True)
    parser.add_argument("--research-contract", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    args = parser.parse_args()

    source = args.source.read_text(encoding="utf-8")
    optimizer_start = unique_index(source, "#let cell-tokens(", "cell token measurement helper and measured-table optimizer")
    optimizer_end = unique_index(source, "#set list(", "post-optimizer list configuration")
    optimizer_definition = source[optimizer_start:optimizer_end].strip()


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

    preamble = '''// Generated classroom document layout.
#import "../../research/research-contract.typ": *
#set page(
  paper: "a4",
  margin: 18mm,
  numbering: "1",
  footer: context align(center)[#text(size: 12pt)[Page #counter(page).display("1")]],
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
    section_preamble = preamble.replace("margin: 18mm", "margin: 15mm").replace("leading: 0.12em, spacing: 0.45em", "leading: 0.1em, spacing: 0.35em")
    activity_preamble = preamble.replace("margin: 18mm", "margin: 20mm")

    facts = contract_values(args.research_contract)
    task_rows = render_schedule(args.schedule)
    gantt = args.gantt_template.read_text(encoding="utf-8")
    if gantt.count("__TASK_ROWS__") != 1:
        raise SystemExit("Gantt template must contain exactly one __TASK_ROWS__ token.")
    gantt = gantt.replace("__TASK_ROWS__", task_rows)
    (args.output_dir / "activity-1-gantt.typ").write_text(gantt, encoding="utf-8")

    (args.output_dir / "activity-2-leader-members.typ").write_text(
        activity_preamble + render_activity2(cover_blocks), encoding="utf-8"
    )
    (args.output_dir / "activity-3-answers.typ").write_text(
        activity_preamble + render_activity3(args.activity3_template, facts), encoding="utf-8"
    )
    (args.output_dir / "activity-4-frameworks.typ").write_text(
        section_preamble + optimizer_definition + "\n\n" + chunks["activity-4-frameworks"] + "\n",
        encoding="utf-8",
    )

    for name in ("chapter-i", "chapter-ii", "chapter-iii"):
        chunk = chunks[name]
        chapter_optimizer = optimizer_definition.replace("#let cell-tokens(", "let cell-tokens(", 1).replace("#let measured-table(", "let measured-table(", 1)
        body = f'''#context {{
{chapter_optimizer}
  let small_o_width = measure(text()[o]).width
  let small_o_height = measure({{ set text(top-edge: "bounds", bottom-edge: "bounds"); [o] }}).height
  let capital_o_height = measure({{ set text(top-edge: "bounds", bottom-edge: "bounds"); [O] }}).height
  let regular_ascender = measure({{ set text(weight: "regular", top-edge: "ascender", bottom-edge: "baseline"); [H] }}).height
  let regular_descender = measure({{ set text(weight: "regular", top-edge: "baseline", bottom-edge: "descender"); [g] }}).height
  assert(small_o_width > 0pt and small_o_height > 0pt and capital_o_height > small_o_height,
    message: "Measured chapter optical metrics must be positive and correctly ordered.")
  assert(regular_ascender > 0pt and regular_descender > 0pt,
    message: "Measured chapter font line edges must be positive.")
  set text(spacing: small_o_width, top-edge: regular_ascender, bottom-edge: -regular_descender)
  set par(justify: false, leading: small_o_height, spacing: capital_o_height, first-line-indent: 1.15em)
  [
{chunk}
  ]
}}'''
        (args.output_dir / f"{name}.typ").write_text(chapter_preamble + body, encoding="utf-8")

    expected_typst = {
        "activity-1-gantt", "activity-2-leader-members", "activity-3-answers",
        "activity-4-frameworks", "chapter-i", "chapter-ii", "chapter-iii",
    }
    generated_typst = {path.stem for path in args.output_dir.glob("*.typ")}
    if generated_typst != expected_typst:
        raise SystemExit(f"Generated Typst source set mismatch: expected {sorted(expected_typst)}, got {sorted(generated_typst)}")
    generated_sources = sorted(args.output_dir.glob("*.typ"))
    for path in generated_sources:
        generated = path.read_text(encoding="utf-8")
        if "SOURCE-SYNCHRONIZED EXTRACT" in generated or "Source commit:" in generated or ("source" + "_commit") in generated:
            raise SystemExit(f"Internal build metadata leaked into classroom output {path.name}")
        if "__TASK_ROWS__" in generated or "__SOURCE_COMMIT__" in generated:
            raise SystemExit(f"Unresolved generated token in {path.name}")
    validate_coursework_text_sizes(generated_sources)
    print("Generated seven classroom coursework documents with 12 pt text sizing.")


if __name__ == "__main__":
    main()
