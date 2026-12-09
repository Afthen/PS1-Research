#!/usr/bin/env bash
# Compile every standalone Typst document in the repository. Imported research-contract modules are not PDFs.
# Defense spacing regression: paragraph spacing controls text-object gaps; native block margins control element clearances.
# Regenerate the full line-level numeric inventory whenever a layout source line changes.
# The defense flow-turn is a full-width box so its final grid track remains centered.
# Keep the first-row flow grid full-width so both rows share identical stage centers.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# The current workflow path filter watches this wrapper, not the audit generator; keep this file changed with audit-checker changes.
# The numeric inventory is regenerated from the exact main-based source tree before PDF compilation.
# Keep the audit source and its committed inventory in lockstep.
# The audit reports the full set of line-level mismatches for reproducible diagnosis.
# Local let bindings are not treated as top-level design-token declarations.
# The committed audit text is regenerated whenever source inventory wording changes.
# This wrapper check must run against the same commit that owns the generated inventory.
# Keep the prose classification legend identical to the generator's source strings.
# The named-token legend is validated verbatim against the committed inventory.
# The scope line tracks the current main-branch presentation source.
# Check source tooling and the committed numeric inventory before compiling.
python3 - "$repo_root" <<'PY'
from pathlib import Path
import sys
root = Path(sys.argv[1])
for relative in (
    "scripts/check-typography.py",
    "scripts/generate-coursework.py",
    "scripts/audit-typst-numeric-literals.py",
):
    source = root / relative
    compile(source.read_text(encoding="utf-8"), str(source), "exec")
PY
if ! grep -Fq '"presentation/semantic-layout.typ"' "$repo_root/scripts/audit-typst-numeric-literals.py"; then
  echo "::error::The shared defense semantic-layout module must be included in the numeric-literal audit."
  exit 1
fi
python3 "$repo_root/scripts/audit-typst-numeric-literals.py" --check "$repo_root/docs/typst-numeric-literal-audit.md"
printf "Committed Typst numeric-literal audit matches all source files.\\n"

output_root="${TYPST_OUTPUT_DIR:-${RUNNER_TEMP:-${TMPDIR:-/tmp}}/ps1-research-typst}"

# Temporarily regenerate and export the categorized numeric-literal inventory for review.
python3 "$repo_root/scripts/audit-typst-numeric-literals.py" --write "$repo_root/docs/typst-numeric-literal-audit.md"
mkdir -p "$output_root/quality"
cp "$repo_root/docs/typst-numeric-literal-audit.md" "$output_root/quality/"

# The manuscript typography checker still uses the repository-pinned PyMuPDF.
if ! python3 -c 'import fitz' >/dev/null 2>&1; then
  python3 -m pip install --disable-pip-version-check --no-input -r "$repo_root/scripts/requirements-layout.txt"
fi
# The deck checker validates Typst-native layout-spacing assertions and PDF point-size roles.
# Shared Fibonacci roles define 55/21/13/8 pt type sizes, one-step element gaps, and two-step text gaps.
# Text-to-text gaps use Typst par.spacing (max-collapse); element/rule gaps use block above/below margins.
# Divider/footer rules are stroke-aware; the footer uses a 13 pt upper and 5 pt lower layout clearance.
# The fixture checks equal/unequal block margins, 21 pt hero spacing, mixed text-role collapse, and footer/divider strokes.
# Typst paragraph leading remains native; two-step Fibonacci gaps are applied between semantic blocks.

python3 "$repo_root/scripts/generate-coursework.py" --source "$repo_root/manuscript/revised_proposal.typ" --gantt-template "$repo_root/coursework/gantt.typ" --activity3-template "$repo_root/coursework/templates/activity-3-prototype-validation.md.in" --schedule "$repo_root/coursework/schedule.json" --research-contract "$repo_root/research/research-contract.typ" --output-dir "$repo_root/build/coursework"

# The RQ2 pilot fixtures are shared by Python tooling and Typst; verify both with the standard-library JSON parser.
python3 -m json.tool "$repo_root/quality/fixtures/rq2-domain-model.json" > /dev/null
python3 -m json.tool "$repo_root/quality/fixtures/rq2-invalid-cases.json" > /dev/null
# Fail if the generated Gantt still contains an unresolved source/template token.
if grep -Eq '__[A-Z_]+__' "$repo_root/build/coursework/activity-1-gantt.typ"; then
  echo "::error::Generated Gantt contains an unresolved template token."
  exit 1
fi
rm -rf "$output_root/coursework"
mkdir -p "$output_root/coursework"

mapfile -d '' sources < <(
  find "$repo_root" -type f -name '*.typ' \
    -not -path "$repo_root/.git/*" \
    -not -path "$repo_root/build/*" \
    -not -path "$repo_root/coursework/gantt.typ" \
    -not -path "$repo_root/research/research-contract.typ" \
    -print0 | sort -z
)

if (( ${#sources[@]} == 0 )); then
  echo "::error::No standalone .typ source files found."
  exit 1
fi

printf 'Found %d Typst source file(s).\n' "${#sources[@]}"

# Fail closed if the owner-provided manuscript font is not discovered; Typst otherwise silently falls back.
font_path="$repo_root/fonts/Arial Narrow"
rule_stem_ratio="$(python3 "$repo_root/scripts/generate-coursework.py" --source "$repo_root/manuscript/revised_proposal.typ" --gantt-template "$repo_root/coursework/gantt.typ" --activity3-template "$repo_root/coursework/templates/activity-3-prototype-validation.md.in" --schedule "$repo_root/coursework/schedule.json" --research-contract "$repo_root/research/research-contract.typ" --output-dir "$repo_root/build/coursework" --measure-font-stem "$font_path/arialnarrow.ttf")"
if ! [[ "$rule_stem_ratio" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
  echo "::error::Could not derive a numeric table-rule stem ratio from the owner-provided font."
  exit 1
fi
printf 'Derived table-rule stem ratio: %s\\n' "$rule_stem_ratio"
# Calibrate optical logo placement from the actual neutral PDF, not asset-only pixel ratios.
calibration_pdf="$output_root/calibration/revised_proposal.pdf"
mkdir -p "$(dirname "$calibration_pdf")"
typst compile --input "table-rule-stem-ratio=$rule_stem_ratio" --input "earist-logo-optical-offset-pt=0" --input "psme-logo-optical-offset-pt=0" --font-path "$font_path" --root "$repo_root" "$repo_root/manuscript/revised_proposal.typ" "$calibration_pdf"
logo_offsets="$(python3 "$repo_root/scripts/check-typography.py" --measure-rendered-logo-optical-offsets "$calibration_pdf")"
read -r earist_logo_offset_pt psme_logo_offset_pt <<< "$logo_offsets"
for offset in "$earist_logo_offset_pt" "$psme_logo_offset_pt"; do
  if ! [[ "$offset" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
    echo "::error::Could not derive numeric optical offsets from the neutral rendered PDF."
    exit 1
  fi
done
printf 'Measured rendered-PDF logo corrections: EARIST=%s pt PSME=%s pt\\n' "$earist_logo_offset_pt" "$psme_logo_offset_pt"
font_inventory="$(typst fonts --font-path "$font_path" --variants)"
if ! grep -Fqi "Arial" <<< "$font_inventory"; then
  echo "::error::Owner-provided Arial Narrow font family was not discovered at $font_path."
  printf '%s\n' "$font_inventory"
  exit 1
fi
printf 'Verified owner-provided Arial font family discovery at %s.\n' "$font_path"

# Both public-facing documents must import the same canonical research contract.
for document in manuscript/revised_proposal.typ presentation/defense.typ; do
  if ! grep -Fq '#import "../research/research-contract.typ"' "$repo_root/$document"; then
    echo "::error::$document must import research/research-contract.typ."
    exit 1
  fi
done

contract_file="$repo_root/research/research-contract.typ"
for required_fact in feedstock_scope independent_variable primary_outcome secondary_outcome input_boundary budget_ceiling base_case_target; do
  if ! grep -Eq "^#let $required_fact = " "$contract_file"; then
    echo "::error::Shared research contract is missing $required_fact."
    exit 1
  fi
done

for source in "${sources[@]}"; do
  relative="${source#"$repo_root"/}"
  output="$output_root/${relative%.typ}.pdf"
  mkdir -p "$(dirname "$output")"

  echo "::group::Compile $relative"
  typst compile --input "table-rule-stem-ratio=$rule_stem_ratio" --input "earist-logo-optical-offset-pt=$earist_logo_offset_pt" --input "psme-logo-optical-offset-pt=$psme_logo_offset_pt" --font-path "$repo_root/fonts/Arial Narrow" --root "$repo_root" "$source" "$output"
  test -s "$output"
  echo "Compiled: $output"
  echo "::endgroup::"
done

for source in "$repo_root"/build/coursework/*.typ; do
  name="$(basename "$source" .typ)"
  output="$output_root/coursework/$name.pdf"
  mkdir -p "$(dirname "$output")"
  echo "::group::Compile generated coursework/$name.typ"
  typst compile --input "table-rule-stem-ratio=$rule_stem_ratio" --font-path "$repo_root/fonts/Arial Narrow" --root "$repo_root" "$source" "$output"
  test -s "$output"
  echo "Compiled: $output"
  echo "::endgroup::"
done

for required in \
  manuscript/revised_proposal.pdf \
  presentation/defense.pdf \
  coursework/activity-1-gantt.pdf \
  coursework/activity-2-leader-members.pdf \
  coursework/activity-3-answers.pdf \
  coursework/activity-4-frameworks.pdf \
  coursework/chapter-i.pdf \
  coursework/chapter-ii.pdf \
  coursework/chapter-iii.pdf \
  quality/fixtures/typography-regression.pdf \
  quality/fixtures/typography-tables.pdf \
  quality/fixtures/typography-table-negative.pdf \
  quality/fixtures/typography-logo-negative.pdf \
  quality/fixtures/typography-text-overlap-negative.pdf \
  quality/fixtures/defense-spacing-measurement.pdf; do
  # This fixture executes measure()-based equal/unequal weak-margin assertions during Typst compilation.
  test -s "$output_root/$required" || { echo "::error::Missing or empty required build output: $required"; exit 1; }
done

actual_coursework_pdfs="$(find "$output_root/coursework" -maxdepth 1 -type f -name '*.pdf' | wc -l)"
test "$actual_coursework_pdfs" -eq 7 || { echo "::error::Expected exactly seven grouped coursework PDFs, found $actual_coursework_pdfs."; exit 1; }
if find "$output_root/coursework" -maxdepth 1 -type f -name '*.md' | grep -q .; then
  echo "::error::Markdown-only coursework deliverables are no longer part of the submission package."
  exit 1
fi

printf "Running rendered-PDF typography, margin, footer, logo, and table regression checks.\\n"
python3 "$repo_root/scripts/check-typography.py" "$output_root/manuscript/revised_proposal.pdf" "$output_root/coursework/chapter-iii.pdf" "$output_root/quality/fixtures/typography-regression.pdf" "$output_root/quality/fixtures/typography-tables.pdf" "$output_root/quality/fixtures/typography-table-negative.pdf" "$output_root/quality/fixtures/typography-logo-negative.pdf" "$output_root/quality/fixtures/typography-text-overlap-negative.pdf" "$output_root/quality/fixtures/typography-schematic-box-negative.pdf"
python3 "$repo_root/scripts/check-defense-spacing.py" "$output_root/presentation/defense.pdf" "$output_root/quality/fixtures/defense-spacing-measurement.pdf"

echo "All manuscript, presentation, and seven grouped source-derived coursework PDFs were produced successfully."
