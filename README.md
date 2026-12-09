# PS1 Research — Major Revision

This branch is the clean workspace for rebuilding the research from first principles after the 9 December 2026 defense outcome.

## Branch boundaries

- `major-revision`: active redesign workspace and editable source.
- `main`: historical source of the previous proposal; do not treat its research decisions as binding.
- `defense-2026-12-09-frozen`: preserved defense baseline; leave untouched.
- `typst-preview`: generated PDF output branch; not an editable source branch.

## Current restart state

The previous proposal is preserved on its original refs. The new research objective, physical system, feasibility, measurements, experimental design, characterization requirements, and budget are not yet established on this branch. Do not silently carry them forward from the previous proposal.

## Document build

Typst sources are compiled by the GitHub Actions workflow in `.github/workflows/typst.yml`. Build outputs are uploaded as workflow artifacts; generated PDFs are not committed to this source branch.

## Repository rules

See [AGENTS.md](AGENTS.md) and [CORE_RULES.md](CORE_RULES.md).
