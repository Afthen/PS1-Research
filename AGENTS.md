# PS1 Research — Agent Instructions

## Authority

This repository inherits the universal operating invariants in [CORE_RULES.md](CORE_RULES.md). Treat that file as a derived, read-only snapshot; do not edit it locally.

The current direct owner instruction is the task authority, subject to the non-negotiable invariants in CORE_RULES.md. Preserve provenance, distinguish verified facts from assumptions, and keep unresolved decisions explicitly unresolved.

## Repository state

- `main` is the historical source of the previous proposal.
- `defense-2026-12-09-frozen` preserves the defended proposal and must not be modified.
- `major-revision` is the active clean-restart workspace.
- `typst-preview` is a generated-output branch, not a source-of-truth branch.

Do not treat the previous proposal's research question, system architecture, feedstock, variables, outcomes, experimental design, budget, or feasibility assumptions as binding requirements. They remain historical material on their original refs unless the owner explicitly reintroduces a decision.

## Working procedure

1. Confirm the repository, target branch, current commit, and relevant GitHub task before changing files.
2. Read this file and CORE_RULES.md, then inspect only the directly relevant source files.
3. Keep research decisions and evidence traceable. Do not invent measurements, citations, approvals, access, costs, or equipment availability.
4. Prefer small, reviewable changes. Do not merge, rewrite history, delete refs, or modify the default branch without explicit approval.
5. Verify the exact branch head and the result of each repository write before reporting completion.

## Typst

Typst is the document source format and its build outputs are generated artifacts. Keep editable sources on the source branch; do not commit generated PDFs as substitutes for source. The CI build should compile available Typst sources without requiring the previous proposal's file layout or research contract.
