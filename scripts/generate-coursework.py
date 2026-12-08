#!/usr/bin/env python3
"""Generate source-linked PS1 coursework outputs from authoritative project records."""
from __future__ import annotations

import argparse
import json
import re
import struct
import sys
from pathlib import Path



def u16(data: bytes, offset: int) -> int:
    return struct.unpack_from(">H", data, offset)[0]


def s16(data: bytes, offset: int) -> int:
    return struct.unpack_from(">h", data, offset)[0]


def u32(data: bytes, offset: int) -> int:
    return struct.unpack_from(">I", data, offset)[0]


def tables(data: bytes) -> dict[str, tuple[int, int]]:
    count = u16(data, 4)
    result = {}
    for index in range(count):
        offset = 12 + index * 16
        tag = data[offset:offset + 4].decode("ascii")
        result[tag] = (u32(data, offset + 8), u32(data, offset + 12))
    return result


def glyph_id(data: bytes, cmap_offset: int, cmap_length: int, codepoint: int) -> int:
    cmap = data[cmap_offset:cmap_offset + cmap_length]
    count = u16(cmap, 2)
    subtables = []
    for index in range(count):
        record = 4 + index * 8
        sub_offset = u32(cmap, record + 4)
        fmt = u16(cmap, sub_offset)
        if fmt in (4, 12):
            subtables.append((fmt, sub_offset))
    # Prefer format 12 for full Unicode, then format 4 for the BMP.
    for fmt, sub in sorted(subtables, reverse=True):
        if fmt == 12:
            groups = u32(cmap, sub + 12)
            lo, hi = 0, groups
            while lo < hi:
                mid = (lo + hi) // 2
                pos = sub + 16 + mid * 12
                first, last, start_gid = struct.unpack_from(">III", cmap, pos)
                if codepoint < first:
                    hi = mid
                elif codepoint > last:
                    lo = mid + 1
                else:
                    return start_gid + codepoint - first
        else:
            seg_count = u16(cmap, sub + 6) // 2
            end_pos = sub + 14
            start_pos = end_pos + 2 * seg_count + 2
            delta_pos = start_pos + 2 * seg_count
            range_pos = delta_pos + 2 * seg_count
            for index in range(seg_count):
                end_code = u16(cmap, end_pos + 2 * index)
                start_code = u16(cmap, start_pos + 2 * index)
                if start_code <= codepoint <= end_code:
                    delta = s16(cmap, delta_pos + 2 * index)
                    range_offset = u16(cmap, range_pos + 2 * index)
                    if range_offset == 0:
                        return (codepoint + delta) & 0xFFFF
                    address = range_pos + 2 * index + range_offset + 2 * (codepoint - start_code)
                    value = u16(cmap, address)
                    return 0 if value == 0 else (value + delta) & 0xFFFF
    raise ValueError(f"Font cmap does not contain U+{codepoint:04X}")


def glyph_bounds(data: bytes, directory: dict[str, tuple[int, int]], gid: int) -> tuple[int, int]:
    head_offset, _ = directory["head"]
    maxp_offset, _ = directory["maxp"]
    loca_offset, _ = directory["loca"]
    glyf_offset, _ = directory["glyf"]
    glyph_count = u16(data, maxp_offset + 4)
    if not 0 <= gid < glyph_count:
        raise ValueError(f"Invalid glyph ID {gid}")
    loca_format = s16(data, head_offset + 50)
    if loca_format == 0:
        start = u16(data, loca_offset + 2 * gid) * 2
        end = u16(data, loca_offset + 2 * (gid + 1)) * 2
    elif loca_format == 1:
        start = u32(data, loca_offset + 4 * gid)
        end = u32(data, loca_offset + 4 * (gid + 1))
    else:
        raise ValueError(f"Unsupported loca format {loca_format}")
    if end - start < 10:
        raise ValueError(f"Glyph ID {gid} has no outline bounds")
    x_min, y_min, x_max, y_max = struct.unpack_from(">hhhh", data, glyf_offset + start + 2)
    return x_max - x_min, y_max - y_min


def measure_font_stem(path: Path) -> None:
    data = path.read_bytes()
    directory = tables(data)
    for required in ("head", "maxp", "cmap", "loca", "glyf"):
        if required not in directory:
            raise SystemExit(f"Font is missing required TrueType table: {required}")
    upm = u16(data, directory["head"][0] + 18)
    if upm <= 0:
        raise SystemExit("Font unitsPerEm must be positive")
    cmap_offset, cmap_length = directory["cmap"]
    widths = {}
    for char in ("l", "I"):
        gid = glyph_id(data, cmap_offset, cmap_length, ord(char))
        width, height = glyph_bounds(data, directory, gid)
        if width <= 0 or height <= 0:
            raise SystemExit(f"Glyph {char!r} has invalid outline dimensions")
        widths[char] = width
    m_gid = glyph_id(data, cmap_offset, cmap_length, ord("M"))
    _m_width, cap_height = glyph_bounds(data, directory, m_gid)
    if cap_height <= 0:
        raise SystemExit("Capital M must have a positive outline height")
    selected = min(widths, key=widths.get)
    ratio = widths[selected] / cap_height
    print(f"{ratio:.12g}")
    print(f"Measured {selected!r} stem: l={widths['l']}, I={widths['I']}, M cap height={cap_height}, UPM={upm}", file=sys.stderr)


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
        '  #text(size: coursework-font-size, weight: "bold")[ACTIVITY 2 — LEADER AND MEMBERS]',
        "  #v(coursework-activity-title-gap)",
        '  #text(weight: "bold")[Project Title] #linebreak()',
        f"  {typst_text(' '.join(title.split()))}",
        "  #v(coursework-project-title-gap)",
        '  #text(weight: "bold")[Leader] #linebreak()',
        f"  {typst_text(leader)}",
        "  #v(coursework-leader-gap)",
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
    lines = ['#text(size: coursework-font-size, weight: "bold")[ACTIVITY 3 — ANSWERS]', "#v(coursework-answer-gap)"]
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
            '#rect(width: 100%, height: coursework-gantt-bar-height, fill: rgb("#333333"), radius: coursework-gantt-bar-radius)' if start <= week <= end else ""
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
    """Enforce the shared coursework font-size token and reject inline overrides."""
    module = Path(__file__).resolve().parents[1] / "manuscript" / "typography.typ"
    module_source = module.read_text(encoding="utf-8")
    if "#let coursework-font-size = 12pt" not in module_source:
        raise SystemExit("Shared coursework typography contract must define coursework-font-size = 12pt.")
    for path in paths:
        source = path.read_text(encoding="utf-8")
        if path.name == "activity-1-gantt.typ":
            if '#import "/manuscript/typography.typ": *' not in source or "size: body-text-size" not in source:
                raise SystemExit("The standalone Gantt output must use the shared typography module and body-text-size token.")
        else:
            if '#import "../../manuscript/typography.typ": *' not in source:
                raise SystemExit(f"{path.name} does not import the shared typography and table contract.")
            if "coursework-font-size" not in source:
                raise SystemExit(f"{path.name} does not use the shared coursework font-size token.")
        declared = set(re.findall(r"\bsize\s*:\s*([0-9]+(?:\.[0-9]+)?pt)\b", source))
        unexpected = sorted(declared - {"12pt"})
        if unexpected:
            raise SystemExit(
                f"{path.name} declares nonstandard inline text sizes: {unexpected}; expected shared 12pt token only."
            )


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--gantt-template", type=Path, required=True)
    parser.add_argument("--activity3-template", type=Path, required=True)
    parser.add_argument("--schedule", type=Path, required=True)
    parser.add_argument("--research-contract", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument("--measure-font-stem", type=Path)
    args = parser.parse_args()
    if args.measure_font_stem:
        measure_font_stem(args.measure_font_stem)
        return

    source = args.source.read_text(encoding="utf-8")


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
    chunks["activity-4-frameworks"] = chunks["activity-4-frameworks"].replace("\n#table(", "\n#v(section-table-gap)\n#table(")

    args.output_dir.mkdir(parents=True, exist_ok=True)
    for stale_source in args.output_dir.glob("*.typ"):
        stale_source.unlink()

    preamble = '''// Generated classroom document layout.
#import "../../research/research-contract.typ": *
#import "../../manuscript/typography.typ": *
#set page(
  paper: "a4",
  margin: coursework-page-margin,
  numbering: "1",
  footer: context align(center)[#text(size: coursework-font-size)[Page #counter(page).display("1")]],
)
#set text(font: "Arial", size: coursework-font-size, lang: "en", hyphenate: false, top-edge: "ascender", bottom-edge: "descender")
#show math.equation: set text(font: "New Computer Modern Math", size: coursework-font-size)
#show math.frac: it => math.display(it)
#set par(justify: false, leading: coursework-leading, spacing: coursework-spacing, first-line-indent: coursework-first-line-indent)
#set heading(numbering: none)
#show heading.where(level: 1): set text(size: coursework-font-size, weight: "bold")
#show heading.where(level: 2): set text(size: coursework-font-size, weight: "bold")
#show heading.where(level: 3): set text(size: coursework-font-size, weight: "bold", style: "italic")
#set table(stroke: none, column-gutter: coursework-table-column-gutter, row-gutter: coursework-table-row-gutter, inset: (x: coursework-table-cell-inset-x, y: coursework-table-cell-inset-y), align: left)
#set table.cell(breakable: false)
#set list(marker: "–", indent: coursework-list-indent, body-indent: coursework-list-body-indent)
#set enum(numbering: "1.")
'''
    cover_match = re.search(r"#align\(center\)\[\s*#v\(cover-top-space\)", source[:chapter_i])
    cover_start = cover_match.start() if cover_match else -1
    if cover_start < 0 or cover_start >= chapter_i:
        raise SystemExit("Could not locate the manuscript cover before Chapter I.")
    cover_break = source.find("#pagebreak()", cover_start)
    if cover_break < 0:
        raise SystemExit("The manuscript cover page has no terminating page break.")
    cover_source = source[cover_start:cover_break]
    cover_blocks = re.findall(r"#text\(([^)]*)\)\[([\s\S]*?)\]", cover_source)
    # The title now lives in a paragraph block so Typst applies proper wrapped-line
    # metrics. Extract it as the same semantic title record used by Activity 2.
    title_block_start = cover_source.find("#block(width: 100%)[")
    title_style_match = re.search(r'#set text\(size: [^,]+, weight: "bold", hyphenate: false\)', cover_source[title_block_start:])
    title_style_end = title_block_start + title_style_match.end() if title_style_match else -1
    paragraph_style_start = cover_source.find("#set par(", title_style_end)
    paragraph_style_end = cover_source.find(")", paragraph_style_start)
    title_content_start = cover_source.find("\n", paragraph_style_end) + 1 if paragraph_style_end >= 0 else -1
    title_content_end = cover_source.find("\n  ]", title_content_start) if title_content_start >= 0 else -1
    if min(title_block_start, title_style_end, paragraph_style_end, title_content_start, title_content_end) < 0:
        raise SystemExit("Could not derive the project title from the manuscript's paragraph-block cover title.")
    cover_blocks.insert(0, ("hyphenate: false", cover_source[title_content_start:title_content_end].strip()))
    if len(cover_blocks) < 10:
        raise SystemExit(f"Manuscript cover extraction found only {len(cover_blocks)} text blocks.")

    chapter_preamble = preamble.replace("margin: coursework-page-margin", "margin: chapter-page-margin").replace(
        "leading: coursework-leading, spacing: coursework-spacing",
        "leading: chapter-leading, spacing: chapter-spacing",
    )
    chapter_preamble += "\n#show figure.where(kind: table): set block(breakable: true)\n"
    chapter_preamble += '\n#import "/manuscript/figures/proposed-system-schematic.typ": proposed-system-schematic\n'
    section_preamble = preamble.replace("margin: coursework-page-margin", "margin: section-page-margin").replace(
        "leading: coursework-leading, spacing: coursework-spacing",
        "leading: section-leading, spacing: section-spacing",
    )
    activity_preamble = preamble.replace("margin: coursework-page-margin", "margin: chapter-page-margin")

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
        section_preamble + chunks["activity-4-frameworks"] + "\n",
        encoding="utf-8",
    )

    for name in ("chapter-i", "chapter-ii", "chapter-iii"):
        chunk = chunks[name]
        if name == "chapter-iii":
            # The full manuscript uses the spacious layout; the standalone chapter
            # has tighter margins and uses the compact layout without shrinking text.
            chunk = chunk.replace(
                "proposed-system-schematic(),",
                "proposed-system-schematic(compact: true),",
            )
        body = f'''#context {{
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
  set par(justify: false, leading: small_o_height, spacing: capital_o_height, first-line-indent: chapter-first-line-indent)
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
