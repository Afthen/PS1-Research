#!/usr/bin/env bash
# Compile every standalone Typst document in the repository. Imported research-contract modules are not PDFs.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Run the independent recursive research-graph validator before document generation.
python3 -m unittest discover -s "$repo_root/tests/research_graph" -p 'test_*.py' -v
python3 "$repo_root/scripts/research-graph.py" validate --json > /dev/null
output_root="${TYPST_OUTPUT_DIR:-${RUNNER_TEMP:-${TMPDIR:-/tmp}}/ps1-research-typst}"

python3 "$repo_root/scripts/generate-coursework.py" --source "$repo_root/manuscript/revised_proposal.typ" --gantt-template "$repo_root/coursework/gantt.typ" --activity3-template "$repo_root/coursework/templates/activity-3-prototype-validation.md.in" --schedule "$repo_root/coursework/schedule.json" --research-contract "$repo_root/research/research-contract.typ" --output-dir "$repo_root/build/coursework" --source-commit "${GITHUB_SHA:-local}"

# The RQ2 pilot fixtures are shared by Python tooling and Typst; verify both with the standard-library JSON parser.
python3 -m json.tool "$repo_root/quality/fixtures/rq2-domain-model.json" > /dev/null
python3 -m json.tool "$repo_root/quality/fixtures/rq2-invalid-cases.json" > /dev/null
# Validate the independent Phase 1 research graph before document compilation.
python3 "$repo_root/scripts/research-graph.py" validate "$repo_root/quality/fixtures/rq2-domain-model.json" --schema "$repo_root/quality/fixtures/domain-model-contract.json"
python3 -m unittest discover -s "$repo_root/tests" -p "test_research_graph.py" -v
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
  typst compile --font-path "$repo_root/fonts/Arial Narrow" --root "$repo_root" "$source" "$output"
  test -s "$output"
  echo "Compiled: $output"
  echo "::endgroup::"
done

for source in "$repo_root"/build/coursework/*.typ; do
  name="$(basename "$source" .typ)"
  output="$output_root/coursework/$name.pdf"
  mkdir -p "$(dirname "$output")"
  echo "::group::Compile generated coursework/$name.typ"
  typst compile --font-path "$repo_root/fonts/Arial Narrow" --root "$repo_root" "$source" "$output"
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
  coursework/chapter-iii.pdf; do
  test -s "$output_root/$required" || { echo "::error::Missing or empty required build output: $required"; exit 1; }
done

actual_coursework_pdfs="$(find "$output_root/coursework" -maxdepth 1 -type f -name '*.pdf' | wc -l)"
test "$actual_coursework_pdfs" -eq 7 || { echo "::error::Expected exactly seven grouped coursework PDFs, found $actual_coursework_pdfs."; exit 1; }
if find "$output_root/coursework" -maxdepth 1 -type f -name '*.md' | grep -q .; then
  echo "::error::Markdown-only coursework deliverables are no longer part of the submission package."
  exit 1
fi

echo "All manuscript, presentation, and seven grouped source-derived coursework PDFs were produced successfully."
