#!/usr/bin/env bash
# Compile every Typst source in the repository. Any compiler diagnostic fails the check.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
output_root="${TYPST_OUTPUT_DIR:-${RUNNER_TEMP:-${TMPDIR:-/tmp}}/ps1-research-typst}"

mapfile -d '' sources < <(
  find "$repo_root" -type f -name '*.typ' \
    -not -path "$repo_root/.git/*" \
    -not -path "$repo_root/build/*" \
    -print0 | sort -z
)

if (( ${#sources[@]} == 0 )); then
  echo "::error::No .typ source files found."
  exit 1
fi

printf 'Found %d Typst source file(s).\n' "${#sources[@]}"

for source in "${sources[@]}"; do
  relative="${source#"$repo_root"/}"
  output="$output_root/${relative%.typ}.pdf"
  mkdir -p "$(dirname "$output")"

  echo "::group::Compile $relative"
  typst compile --root "$repo_root" "$source" "$output"
  echo "Compiled: $output"
  echo "::endgroup::"
done

echo "All Typst sources compiled successfully."
