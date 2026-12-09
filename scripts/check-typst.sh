#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
output_root="${1:-${RUNNER_TEMP:-/tmp}/major-revision-typst}"
mkdir -p "$output_root"

mapfile -d '' sources < <(
  find "$repo_root" -type f -name '*.typ' -not -path '*/.git/*' -print0 | sort -z
)

if (( ${#sources[@]} == 0 )); then
  echo "No Typst sources found; nothing to compile."
  exit 0
fi

for source in "${sources[@]}"; do
  relative="${source#"$repo_root"/}"
  output="$output_root/${relative%.typ}.pdf"
  mkdir -p "$(dirname "$output")"
  echo "Compiling $relative"
  typst compile --root "$repo_root" "$source" "$output"
  test -s "$output"
done

echo "Compiled ${#sources[@]} Typst source file(s) into $output_root."
