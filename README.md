# PS1-Research

**Project Study 1:** controlled waste-cooking-oil combustion, steam expansion, and measured mechanical shaft output.

## Dashboard

| Item | Current state |
|---|---|
| Permanent source branch | `main` — sole authoritative development branch |
| Branch cleanup | PR #73 preserved eleven legacy heads in main ancestry; deletion of the eleven refs remains pending a GitHub delete-ref capability. `typst-preview` remains the generated-output target |
| Live work queue | [Canonical E-12 integration queue (#47)](https://github.com/Afthen/PS1-Research/issues/47) |
| Consolidation | [PR #66](https://github.com/Afthen/PS1-Research/pull/66) integrated 31 non-workflow paths; [PR #73](https://github.com/Afthen/PS1-Research/pull/73) retained legacy history without changing the main tree |
| Branch policy / inventory | [Branch reconciliation](quality/branch-reconciliation.md) · [Path matrix](quality/branch-consolidation-matrix.md) |
| Research context | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Lifecycle plan | [Master execution plan](quality/master-execution-plan.md) |
| Current proposal | [Revised Chapters I–III](manuscript/revised_proposal.typ) |
| Defense presentation | [Five-minute deck](presentation/defense.typ) · [Presenter notes](quality/defense-presentation-notes.md) |
| Shared research contract | [Canonical Typst definitions](research/research-contract.typ) |
| Generated previews | `typst-preview` will contain both the manuscript and defense PDFs after the paired publisher passes on `main` |
| Team responsibilities | [Four-member role charter](quality/team-role-charter.md) · actual name mapping pending |
| Defense materials | [Quick reference](quality/defense-quick-reference.md) · [Study guide](quality/defense-study-guide.md) · [Adversarial panel register](quality/adversarial-defense-readiness.md) |
| Engineering basis | [Shaft-power measurement plan](engineering/shaft-power-measurement-plan.md) · [Boiler thermal-sizing basis](engineering/boiler-thermal-sizing-basis.md) |
| Status | Chapters I–III proposal package is prepared; researcher receipt/comprehension and institutional-template confirmation remain unverified. Physical research remains incomplete. |

## Current research contract

The manuscript and defense deck import shared proposal-level definitions from `research/research-contract.typ`. Their narrative and layouts remain independently authored; changing a shared definition updates both compiled documents. The updated Typst workflow is pending merge and successful exact-head CI; paired publication to `typst-preview` is not yet verified.

- **Paper:** Approach A — one traceable, characterized WCO batch.
- **Machine:** Approach B — adaptable prototype; untested capabilities remain design intent.
- **Independent variable:** measured WCO temperature immediately upstream of the atomizer.
- **Primary outcome:** maximum sustained mechanical shaft power over a common predeclared brake-load sweep.
- **Secondary outcome:** synchronized system-input-to-shaft efficiency.
- **Useful output:** mechanical shaft load; no generator.
- **Budget ceiling:** ₱40,000 total; conservative base-case target ≤₱20,000.

## Open gates

- [ ] **Defense handoff:** [Master Plan #49](https://github.com/Afthen/PS1-Research/issues/49) — the package exists, but actual researcher receipt, manuscript-lock decision, course-template/rubric confirmation, and team comprehension are not evidenced.
- [ ] **External facility, apparatus, laboratory, and cost feasibility:** [issue #15](https://github.com/Afthen/PS1-Research/issues/15) — outreach is deferred until next semester; DOST-ITDI CED is the first integrated facility inquiry, OneLab is the separate WCO-characterization route, and MIRDC is the calibration route after instrument selection.
- [ ] **Manuscript visual review:** [issue #22](https://github.com/Afthen/PS1-Research/issues/22) — remains locked until the researcher declares the manuscript substantively final.
- [x] **Current-source Typst compilation and preview:** [run 47721001470](https://github.com/Afthen/PS1-Research/actions/runs/47721001470) compiled every Typst source with 0.15.1, uploaded `typst-pdfs`, and published the orphan `typst-preview` from main commit `6093a6aef32ec45fad231cde94fb86e7897ca45b`; README provenance and PDF presence were verified. This is build/publication evidence only, not visual or institutional approval. The write token is isolated to the main-only publisher job.
- [ ] **Physical validation and safety:** facility access, apparatus selection, qualified pressure-equipment review, inspection, calibration, commissioning, and experimental data remain future gates.

## Repository map

- `manuscript/` — Typst proposal source
- `engineering/` — apparatus, thermal sizing, and measurement plans
- `quality/` — research contract, traceability, audits, evidence, cost, and lifecycle records
- `research/` — original source material and preserved historical discussion
- `.github/workflows/` — automated build workflow
- `scripts/` — local validation and document-layout utilities

## Working rules

1. Read [AGENTS.md](AGENTS.md) and [CORE_RULES.md](CORE_RULES.md) before every task. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) before changing research direction or manuscript claims.
2. Treat `main` as the only permanent source of truth. Use temporary branches only for focused, reviewable work; do not maintain a parallel permanent development branch.
3. Preserve provenance and keep unresolved decisions unresolved.
4. Verify cited sources against the claims they support.
5. Never present design intent as completed fabrication, testing, certification, or compliance.
6. Keep this dashboard short: status, blockers, and links only.
