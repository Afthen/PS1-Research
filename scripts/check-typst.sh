#!/usr/bin/env bash
# Compile every standalone Typst document in the repository. Imported research-contract modules are not PDFs.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
output_root="${TYPST_OUTPUT_DIR:-${RUNNER_TEMP:-${TMPDIR:-/tmp}}/ps1-research-typst}"

python3 "$repo_root/scripts/generate-coursework.py" --source "$repo_root/manuscript/revised_proposal.typ" --gantt-template "$repo_root/coursework/gantt.typ" --team-roles "$repo_root/quality/team-role-charter.md" --activity3-template "$repo_root/coursework/templates/activity-3-prototype-validation.md.in" --schedule "$repo_root/coursework/schedule.json" --research-contract "$repo_root/research/research-contract.typ" --output-dir "$repo_root/build/coursework" --source-commit "${GITHUB_SHA:-local}"
mkdir -p "$output_root/coursework"
cp "$repo_root/build/coursework/"*.md "$output_root/coursework/"

# Fail if the generated Gantt still contains an unresolved source/template token.
if grep -Eq '__[A-Z_]+__' "$repo_root/build/coursework/gantt.typ"; then
  echo "::error::Generated Gantt contains an unresolved template token."
  exit 1
fi

# Enforce the classroom's plain-list response format and canonical member count.
roles_file="$output_root/coursework/activity-2-team-roles.md"
activity3_file="$output_root/coursework/activity-3-prototype-validation.md"
test "$(grep -c '^- ' "$roles_file")" -eq 4 || { echo "::error::Activity 2 must contain exactly four plain member-role list items."; exit 1; }
test "$(grep -cE '^[123][.] ' "$activity3_file")" -eq 3 || { echo "::error::Activity 3 must contain exactly three numbered answers."; exit 1; }
if grep -Eq '^(#{1,6} |[*][*]|> )' "$roles_file" "$activity3_file"; then
  echo "::error::Generated classroom answers must not contain headings, bold styling, or blockquotes."
  exit 1
fi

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
if grep -Eq '^(#{1,6} |[*][*]|> )' "$roles_file" "$activity3_file"; then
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
  coursework/gantt.pdf \
  coursework/chapters-i-iii.pdf \
  coursework/introduction.pdf \
  coursework/theoretical-framework.pdf \
  coursework/conceptual-framework.pdf \
  coursework/activity-2-team-roles.md \
  coursework/activity-3-prototype-validation.md; do
  test -s "$output_root/$required" || { echo "::error::Missing or empty required build output: $required"; exit 1; }
done

echo "All manuscript, presentation, source-extracted PDFs, and source-generated Markdown activities were produced successfully."
