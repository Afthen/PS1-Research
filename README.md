# PS1-Research

**Project Study 1:** controlled waste-cooking-oil combustion, steam expansion, and measured mechanical shaft output.

## Dashboard

| Item | Current state |
|---|---|
| Permanent source branch | `main` — sole authoritative development branch |
| Branch/ref inventory | `main` is the sole permanent source; `typst-preview` is generated output. These are the only two live refs. The superseded temporary refs `coursework/grouped-pdf-submissions` and `docs/recursive-plan-hierarchy` were deleted by the owner after authorization; their exact former heads remain recorded as historical provenance. Eleven earlier legacy refs are also retired with heads preserved by PR #73. See [branch reconciliation](quality/branch-reconciliation.md) and post-retirement candidate [#115](https://github.com/Afthen/PS1-Research/issues/115). |
| Live work queue | [Canonical E-12 integration queue (#47)](https://github.com/Afthen/PS1-Research/issues/47) |
| Consolidation | [PR #66](https://github.com/Afthen/PS1-Research/pull/66) integrated 31 non-workflow paths; [PR #73](https://github.com/Afthen/PS1-Research/pull/73) retained legacy history without changing the main tree |
| Branch policy / inventory | [Branch reconciliation](quality/branch-reconciliation.md) · [Path matrix](quality/branch-consolidation-matrix.md) |
| Research context | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Lifecycle plan | [Master execution plan](quality/master-execution-plan.md) |
| Current proposal | [Revised Chapters I–III](manuscript/revised_proposal.typ) |
| Typography / Figure 1 integration | [Master Plan #174](https://github.com/Afthen/PS1-Research/issues/174) · [PR #176](https://github.com/Afthen/PS1-Research/pull/176) — merged at `b32864cfad3b25ba44ac57c0334bf8eee2d4ed53`; build and preview passed, but the canonical queue records an I-10 approval-gate incident. The I-10 incident remains unresolved; no revert or change to its disposition is authorized without further owner direction. Follow-up publisher assurance is tracked by [Master Plan #186](https://github.com/Afthen/PS1-Research/issues/186) / [PR #187](https://github.com/Afthen/PS1-Research/pull/187): reusable measured page elements, non-repeating table pagination, logo/schematic geometry checks, and the complete numeric-literal inventory in [docs/typst-numeric-literal-audit.md](docs/typst-numeric-literal-audit.md). The historical I-10 disposition is preserved. |
| Coursework package | [Activity 1 Gantt source](coursework/gantt.typ) · [Activity 3 answer template](coursework/templates/activity-3-prototype-validation.md.in) · [Source-synchronized PDF generator](scripts/generate-coursework.py) · archived candidate records [#97](https://github.com/Afthen/PS1-Research/issues/97) and [#101](https://github.com/Afthen/PS1-Research/issues/101) · integration history [#47](https://github.com/Afthen/PS1-Research/issues/47) |
| Defense presentation | [12-slide, 10-minute deck](presentation/defense.typ) · [PR #180](https://github.com/Afthen/PS1-Research/pull/180) merged at `2817cca3d92e37fc200b9715c0848059da6eaee7` · [Master Plan #179](https://github.com/Afthen/PS1-Research/issues/179) · [Presenter script](quality/defense-presentation-notes.md) · rehearsal remains open in [#59](https://github.com/Afthen/PS1-Research/issues/59) |
| Shared research contract | [Canonical Typst definitions](research/research-contract.typ) |
| Generated previews | `typst-preview` is the generated PDF projection of `main`. PR #98 added the relative 12-week research implementation schedule and the first coursework package. The owner has since directed all classroom submissions to be grouped as PDFs: Activity 1 Gantt; Activity 2 leader/member roster and project title; Activity 3 answers; Activity 4 combined frameworks; and separate Chapter I, II, and III PDFs. The source-synchronized regrouping is implemented and published by [PR #103](https://github.com/Afthen/PS1-Research/pull/103), merged at `dbe55236515e0b94e266ae491480f85d28ea5af8`; the main-only publisher verified all seven grouped coursework PDFs on `typst-preview` from that exact source commit. Implementation provenance is retained in closed candidate plans [#97](https://github.com/Afthen/PS1-Research/issues/97) and [#101](https://github.com/Afthen/PS1-Research/issues/101); the concise transition ledger is [#47](https://github.com/Afthen/PS1-Research/issues/47). |
| Defense materials | [Quick reference](quality/defense-quick-reference.md) · [Study guide](quality/defense-study-guide.md) · [Adversarial panel register](quality/adversarial-defense-readiness.md) |
| Engineering basis | [Shaft-power measurement plan](engineering/shaft-power-measurement-plan.md) · [Boiler thermal-sizing basis](engineering/boiler-thermal-sizing-basis.md) |
| Status | Lean Chapters I–III proposal and the 12-slide / 10:00 four-member defense deck are merged to `main` at `2817cca3d92e37fc200b9715c0848059da6eaee7` through PR #180. Main Typst 0.15.1 run [#48021068368](https://github.com/Afthen/PS1-Research/actions/runs/48021068368) passed compilation and preview publication; artifact [#16150346078](https://github.com/Afthen/PS1-Research/actions/runs/48021068368/artifacts/16150346078) was uploaded, and the `typst-preview` README records the exact source commit. The 12-page 16:9 deck was visually inspected from exact-head artifact #16148673108. Natural-pace team rehearsal, researcher comprehension and institutional-template confirmation remain unverified; see open task #59. Physical research remains incomplete. |

## Current research contract

The manuscript, defense deck, and generated Activity 3 response consume shared proposal-level definitions from `research/research-contract.typ`. Their narrative and layouts remain independently authored; changing a shared definition updates each dependent build output. PR #77 merged the paired publisher workflow, and PR #80 reconciled the bibliography to the owner-confirmed 2016–2026 inclusive publication-year window. Main push run [47731148615](https://github.com/Afthen/PS1-Research/actions/runs/47731148615) compiled every Typst source and published both PDFs from the same source commit. This is compilation/publication evidence, not manuscript visual review or institutional-format acceptance.

- **Paper:** Approach A — one traceable, characterized WCO batch.
- **Machine:** Approach B — adaptable prototype; untested capabilities remain design intent.
- **Independent variable:** measured WCO temperature immediately upstream of the atomizer.
- **Primary outcome:** maximum sustained mechanical shaft power over a common predeclared brake-load sweep.
- **Secondary outcome:** synchronized system-input-to-shaft efficiency.
- **Useful output:** mechanical shaft load; no generator.
- **Budget ceiling:** ₱40,000 total; conservative base-case target ≤₱20,000.

## Open gates

- [ ] **Presenter rehearsal:** standalone task [#59](https://github.com/Afthen/PS1-Research/issues/59) — the current candidate targets 12 slides / 10:00 in four uninterrupted 2:30 blocks (Iman → Neil → Ernest → Malgapo); natural-pace rehearsal and delivery feedback are not yet evidenced.
- **Researcher/institutional confirmations:** receipt, whole-paper comprehension, individual contribution confirmation, and official course-template/rubric acceptance remain unverified in [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md). Former umbrella plan [#49](https://github.com/Afthen/PS1-Research/issues/49) is archived and closed; it is not an active project root.
- **Course requirements (external unknown):** evidence-capture issue [#53](https://github.com/Afthen/PS1-Research/issues/53) is closed as completed. Screenshots cover Activities 1–4 and Chapter 1–3 assignment cards; the full rubric and authoritative College of Engineering PS1 template remain unavailable, so institutional compliance is not certified.
- [ ] **External facility, apparatus, laboratory, and cost feasibility:** [issue #15](https://github.com/Afthen/PS1-Research/issues/15) — outreach is deferred until next semester; DOST-ITDI CED is the first integrated facility inquiry, OneLab is the separate WCO-characterization route, and MIRDC is the calibration route after instrument selection.
- [x] **Manuscript formatting integrated:** [PR #96](https://github.com/Afthen/PS1-Research/pull/96) merged into `main` at `cdcad090ae3111bf1984d7eccb9d685249cc1a1d`. Implements global non-justified text, owner-supplied Arial Narrow (embedded regular/bold/italic/bold-italic faces), compact fractional table widths, borderless Swiss-style tables with 1em column/1em row gutters, corrected RRL pagination, and capital-I cap-height word spacing measured by Typst `measure()`. Pinned Typst 0.15.1 runs [#47759336244](https://github.com/Afthen/PS1-Research/actions/runs/47759336244) and [#47759416383](https://github.com/Afthen/PS1-Research/actions/runs/47759416383) passed; post-merge main build [#47759653048](https://github.com/Afthen/PS1-Research/actions/runs/47759653048) also passed. The 45-page A4 PDF was previously visually reviewed with no clipping, overflow, or broken page boundaries. Typst-native measurement/layout is primary for future verification; PDF image rendering is fallback-only when Typst cannot establish a property. Institutional formatting remains unverified pending [#53](https://github.com/Afthen/PS1-Research/issues/53); font redistribution rights are not independently established.
- [x] **Current-source Typst compilation and paired preview:** [run 47731148615](https://github.com/Afthen/PS1-Research/actions/runs/47731148615) compiled every Typst source with pinned 0.15.1, uploaded `typst-pdfs`, and published both PDFs from main commit `f959b8de3f620f04de24e9ce65ffd95f6ddc5f8f`. Preview README provenance and both PDF objects were verified. This is build/publication evidence only, not manuscript visual or institutional approval. The write token remains isolated to the main-only publisher job.
- [ ] **Physical validation and safety:** facility access, apparatus selection, qualified pressure-equipment review, inspection, calibration, commissioning, and experimental data remain future gates.

## Repository map

- `manuscript/` — Typst proposal source
- `engineering/` — apparatus, thermal sizing, and measurement plans
- `quality/` — research contract, traceability, audits, evidence, cost, and lifecycle records
- `research/` — original source material and preserved historical discussion
- `.github/workflows/` — automated build workflow
- `scripts/` — local validation and document-layout utilities

## Working rules

1. Follow the canonical E-01 boot order: relevant ordinary task issue and owning PR (if present), this dashboard and open-issue index; then [AGENTS.md](AGENTS.md); then [CORE_RULES.md](CORE_RULES.md); then the target issue and directly implicated files. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) before changing research direction or manuscript claims.
2. Treat `main` as the only permanent source of truth. Use temporary branches only for focused, reviewable work; do not maintain a parallel permanent development branch.
3. Preserve provenance and keep unresolved decisions unresolved.
4. Verify cited sources against the claims they support.
5. Never present design intent as completed fabrication, testing, certification, or compliance.
6. Keep this dashboard short: status, blockers, and links only.
