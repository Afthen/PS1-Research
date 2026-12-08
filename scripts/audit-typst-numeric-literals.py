#!/usr/bin/env python3
"""Generate/check a categorized inventory of numeric literals in Typst source."""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCES = (
    "manuscript/revised_proposal.typ",
    "manuscript/figures/proposed-system-schematic.typ",
    "manuscript/typography.typ",
    "research/research-contract.typ",
    "coursework/gantt.typ",
    "presentation/defense.typ",
    "presentation/semantic-layout.typ",
)
TOKEN_RE = re.compile(
    r"(?<![A-Za-z_])(?:\d+(?:\.\d+)?|\.\d+)(?:%|pt|mm|cm|in|em|fr|deg|rad)?(?![A-Za-z_])"
)
LAYOUT_RE = re.compile(
    r"(#(?:let|set|show|v|h|grid|table|block|stack|line|rect|circle|image|box|align|text|par|outline|figure|heading|page)"
    r"|\b(?:size|width|height|margin|leading|spacing|first-line-indent|indent|body-indent|above|below|inset|gutter|row-gutter|column-gutter|stroke|columns|radius|gap|offset)\s*:)"
)


def classify(path: str, line: str, tokens: list[str]) -> tuple[str, str]:
    fractional = [token for token in tokens if token.endswith("fr")]
    if len(fractional) == len(tokens):
        return (
            "Permitted fractional track",
            "Explicitly retained under owner direction; allocation is recorded, not refactored.",
        )

    is_formula = bool(re.search(r"\$|\\\(|\\\[", line)) or (
        bool(re.search(r"(?:divide|multipl|convert|factor|uncertainty|95%|psig|kg/cm²|kg/cm2|MJ/h|kg/s|rpm)", line, re.I))
        and any(not token.endswith(("pt", "mm", "em", "fr")) for token in tokens)
    )
    if is_formula:
        return (
            "Formula, physical, statistical, or regulatory constant",
            "Part of a stated calculation, unit conversion, uncertainty rule, or cited regulatory threshold; retain with its stated basis.",
        )

    is_layout = path != "research/research-contract.typ" and (
        "typography" in path or "schematic" in path or "presentation" in path or bool(LAYOUT_RE.search(line))
    )
    if is_layout:
        if re.match(r"^#let ", line.strip()):
            return "Named layout/design token", "Named design or layout token; purpose is visible at its definition."
        unit_values = [token for token in tokens if re.search(r"(?:pt|mm|cm|in|em|%)$", token)]
        if any(value == "100%" for value in unit_values):
            unit_values = [value for value in unit_values if value != "100%"]
        if unit_values:
            return (
                "Unexplained layout magic number",
                "A physical typography or spacing value is embedded at its use site instead of being named, derived, or justified.",
            )
        return (
            "Structural or inline layout value",
            "Typst structural index, count, or geometry expression; not a physical spacing or typography measurement.",
        )

    return (
        "Semantic/research content",
        "Year, identifier, count, measured/reported value, standard number, or other research content—not a layout parameter.",
    )


def generate() -> tuple[str, dict[str, int]]:
    rows: list[tuple[str, int, str, str, str, str]] = []
    counts: dict[str, int] = {}
    for relative in SOURCES:
        source = ROOT / relative
        inside_named_token_tuple = False
        for number, line in enumerate(source.read_text(encoding="utf-8").splitlines(), start=1):
            stripped = line.strip()
            if not stripped or stripped.startswith("//"):
                continue
            tokens = TOKEN_RE.findall(line)
            if not tokens:
                if inside_named_token_tuple and stripped == ")":
                    inside_named_token_tuple = False
                elif re.match(r"^#let [\w-]+ = \($", stripped):
                    inside_named_token_tuple = True
                continue
            if inside_named_token_tuple:
                category = "Named layout/design token"
                rationale = "Member of a named multi-line design-token tuple; purpose is visible at the enclosing definition."
            else:
                category, rationale = classify(relative, line, tokens)
            counts[category] = counts.get(category, 0) + len(tokens)
            excerpt = line.strip().replace("|", "\\|")[:150].replace("`", "'")
            rows.append((relative, number, ", ".join(tokens), category, rationale, excerpt))
            if re.match(r"^#let [\w-]+ = \($", stripped):
                inside_named_token_tuple = True

    total = sum(counts.values())
    fractional = [
        f"- `{path}:{line}` — `{tokens}`"
        for path, line, tokens, category, _, _ in rows
        if category == "Permitted fractional track"
    ]
    lines = [
        "# Typst numeric-literal audit",
        "",
        "**Scope:** the manuscript, its imported Typst/layout modules, the standalone coursework Gantt template, and the current defense presentation. Adversarial fixtures and generated PDFs are excluded from the literal inventory.",
        "",
        "**Baseline:** the audit is generated from the candidate source tree rebased on the current `main` revision. It classifies numeric occurrences by source context; it does not infer physical correctness from a literal alone.",
        "",
        "## Classification totals",
        "",
        "| Category | Numeric occurrences |",
        "|---|---:|",
    ]
    lines.extend(f"| {category} | {count} |" for category, count in counts.items())
    lines.extend(
        [
            f"| **Total** | **{total}** |",
            "",
            "## Permitted fractional-track values",
            "",
            "These are deliberately left unchanged, as authorized:",
            "",
            *fractional,
            "",
            "## Interpretation and disposition",
            "",
            "- **Named layout/design tokens:** values centralized in the manuscript, schematic, shared table module, Gantt template, and defense presentation. Their purpose is visible at the definition site; repeated spacing and typography are referenced by name rather than repeated inline.",
            "- **Structural or inline layout values:** Typst indices, counts, page-flow geometry, and proportional dimensions such as `100%`. These are structural constraints rather than physical spacing measurements.",
            "- **Unexplained layout magic numbers:** any unit-bearing typography or spacing literal still embedded at a use site rather than expressed through a named token or derived measurement. This category is a release blocker and should be empty after remediation.",
            "- **Formula, physical, statistical, or regulatory constants:** conversion factors and equation constants (for example angular-speed conversion, time/power conversions, moisture/hydrogen correction, confidence-band width), plus cited statutory thresholds. They are retained with their equation, unit, or source context; they must not be removed as if they were layout magic numbers.",
            "- **Semantic/research content:** publication years, standard and patent identifiers, cited measurements, sample counts, budget values, and study-specific values. These belong to the research record and are not candidates for typographic tokenization.",
            "- The 10 pt table-of-contents exception and 2 em post-table spacing are enforced by the source contract and rendered-PDF checks. No existing `fr` allocation was changed in this workstream; the shared table module adds an explicit equal-track fallback only when a table does not provide its own ratios.",
            "",
            "## Full occurrence inventory",
            "",
            "The following inventory records every numeric token on each non-comment source line. Line numbers are relative to the source revision used for this snapshot.",
            "",
            "| Source | Line | Literal(s) | Classification | Rationale | Source excerpt |",
            "|---|---:|---|---|---|---|",
        ]
    )
    lines.extend(
        f"| `{path}` | {number} | `{tokens}` | {category} | {rationale} | `{excerpt}` |"
        for path, number, tokens, category, rationale, excerpt in rows
    )
    return "\n".join(lines) + "\n", counts


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", type=Path, help="Fail if the committed audit differs from current source.")
    parser.add_argument("--write", type=Path, help="Write the generated audit to this path.")
    args = parser.parse_args()
    report, counts = generate()
    if args.write:
        args.write.write_text(report, encoding="utf-8")
    if args.check and counts.get("Unexplained layout magic number", 0):
        print(
            "Typst numeric-literal audit found "
            f"{counts['Unexplained layout magic number']} unexplained layout magic-number occurrence(s).",
            file=sys.stderr,
        )
        return 1
    if args.check:
        existing = args.check.read_text(encoding="utf-8")
        if existing != report:
            print("Generated category totals: " + ", ".join(f"{name}={count}" for name, count in counts.items()), file=sys.stderr)
            expected_lines = existing.splitlines()
            generated_lines = report.splitlines()
            differences = 0
            for index, (expected, generated) in enumerate(zip(expected_lines, generated_lines), start=1):
                if expected != generated:
                    differences += 1
                    if differences <= 20:
                        print(f"Typst numeric-literal audit differs at line {index}.", file=sys.stderr)
                        print(f"committed: {expected[:240]}", file=sys.stderr)
                        print(f"generated: {generated[:240]}", file=sys.stderr)
            if len(expected_lines) != len(generated_lines):
                print(f"Typst numeric-literal audit line-count mismatch: committed={len(expected_lines)}, generated={len(generated_lines)}.", file=sys.stderr)
            print(f"Total differing lines: {differences}", file=sys.stderr)
            print("Regenerate it with --write.", file=sys.stderr)
            return 1
    print(f"Audited {sum(counts.values())} numeric occurrences across {len(SOURCES)} Typst sources.")
    for category, count in counts.items():
        print(f"{category}: {count}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
