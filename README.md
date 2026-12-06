# PS1-Research

**Project Study 1:** controlled WCO combustion, steam expansion, and measured mechanical shaft output.

## Dashboard

| Item | Current state |
|---|---|
| Working branch | `research-hardening` — lifecycle development branch; not merged |
| December 9 defense candidate | [Master Plan #49](https://github.com/Afthen/PS1-Research/issues/49) — Chapters I–III proposal defense; Sunday 6 Dec, 20:00 PHT handoff |
| Defense readiness | **In progress** — bounded source-support and current-source build checks pass; official course-template confirmation, researcher comprehension, and the explicit manuscript-lock decision for visual review remain before handoff |
| Defense working branch | [`defense-ready-chapters-123`](https://github.com/Afthen/PS1-Research/tree/defense-ready-chapters-123) — separate, focused proposal branch; not merged |
| Baseline | `main`; [PR #1](https://github.com/Afthen/PS1-Research/pull/1) consolidated baseline |
| Research contract | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Execution plan | [Master plan](quality/master-execution-plan.md) |
| Traceability | [Research traceability matrix](quality/research-traceability-matrix.md) — problem/gap to RQs, objectives, measurements, calculations, conclusions, and external gates |
| Manuscript | [Revised Chapters I–III](manuscript/revised_proposal.typ) |
| Defense study material | [Quick reference](quality/defense-quick-reference.md) · [Full study guide](quality/defense-study-guide.md) · [27-question adversarial register](quality/adversarial-defense-readiness.md) |
| Core RRL | 8 Philippine/local + 7 international; 56 bibliography entries |
| Costed partial | ₱12,937.50 known-price non-rheology services + M-145 checks, with 15% reserve; includes only one density sample. Additional pump-inlet/T1–T3 density points, rheometry, and required fuel-circuit validation remain unpriced; not all-in |
| Latest lifecycle preview | [Compiled PDF](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) — stale for `research-hardening`; see issue #33 |
| Current defense PDF | [Artifact 15909167709](https://github.com/Afthen/PS1-Research/actions/runs/47466693507/artifacts/15909167709) — 55-page A4 build from the corrected Chapters I–III source |
| Preview build | The `research-hardening` lifecycle M-184 preview remains stale under [issue #33](https://github.com/Afthen/PS1-Research/issues/33). Separately, the focused defense branch now has a successful current-source build: [run 47466693507](https://github.com/Afthen/PS1-Research/actions/runs/47466693507), source `b28645eda8768dcca04e081f17e131fcf47d1fda`, 55-page A4 artifact [15909167709](https://github.com/Afthen/PS1-Research/actions/runs/47466693507/artifacts/15909167709). The PDF is not visually reviewed or institutionally format-approved. |
| Local checks | Defense-branch Typst 0.15.1 compilation passed at exact manuscript commit `b28645eda8768dcca04e081f17e131fcf47d1fda` (run 47466693507). The build verifies compilation/artifact generation only. Visual review remains locked under issue #22; institutional line spacing, font, margins, and cover rules remain unconfirmed. The separate lifecycle M-184 build remains blocked under issue #33. |
| Final thesis / integrated research status | **Not ready** — no usable EARIST apparatus; external test facility/partner, safe apparatus, all-in budget, regulatory route, and adviser approval remain next-semester gates |

## Research contract

- **Paper:** Approach A — one traceable, characterized WCO batch.
- **Machine:** Approach B — adaptable prototype; untested capabilities remain design intent.
- **Independent variable:** measured WCO temperature immediately upstream of the atomizer.
- **Primary outcome:** maximum sustained brake/shaft power over the same predeclared load sweep.
- **Secondary outcome:** synchronized system-input-to-shaft efficiency.
- **Useful output:** mechanical shaft load; no generator.
- **Budget ceiling:** ₱40,000 total; conservative base-case target ≤₱20,000.

## Open gates

- [ ] **Master plan completion:** [issue #40](https://github.com/Afthen/PS1-Research/issues/40) — Phases 00–08 are not all passed; completed documentary substeps are separated from physical, external, author, and final-production gates.
- [ ] **External apparatus, facility, laboratory and cost feasibility (outreach deferred until next semester):** [issue #15](https://github.com/Afthen/PS1-Research/issues/15) — EARIST has no usable apparatus. At next-semester restart, approach DOST-ITDI CED first for a technical/facility-host assessment, DOST OneLab for WCO characterization referral, and DOST-MIRDC for calibration after instrument selection; compare other external hosts only after written DOST scope/access/fee information. No access or service is assumed. The ≤₱20,000 base-case / ₱40,000 risk-adjusted ceiling and all safety/measurement requirements remain binding.
- [ ] **Typst syntax/build check — authorized, awaiting runner allocation:** [issue #33](https://github.com/Afthen/PS1-Research/issues/33) — the researcher authorized GitHub Actions on 4 December. Current M-184 push run and rerun failed before runner allocation; no Typst compiler diagnostics are available. Retry when hosted-runner allocation succeeds. Visual review remains separately locked until the researcher declares the manuscript final under issue #22.
- [x] **Engineering performance map:** [issue #28](https://github.com/Afthen/PS1-Research/issues/28) — measured shaft-power and system-input-to-shaft-efficiency maps across achieved WCO inlet temperature and common brake-load sequence; formal H0/H1 and population-level significance claims removed.
- [x] **WCO rheology method:** [issue #32](https://github.com/Afthen/PS1-Research/issues/32) — apparent dynamic-viscosity flow curves by controlled-rate coaxial-cylinder rotational rheometry; D445/Cannon-Fenske and generic single-speed Brookfield are not selected. Provider capability/quote remains under issue #15.
- [x] **Bounded literature/gap audit:** 8 local / 7 international core RRL rows and 56 source-to-claim matrix records. M-168/M-169 were screened internal-only due metadata/evidence limits. The researchers' bounded working gap is established from the documented prior-art audit and defended at the thesis defense; no “first” or national-absence claim is made. USM-KCC remains unauthenticated, ISAT U Gaitan catalogue-only, and UNTAG full texts unavailable. See [gap audit](quality/gap-validation-audit.md), [claim–evidence matrix](quality/claim-evidence-matrix.md), and [citation audit](quality/citation-audit.md).
- [ ] **Manuscript lock:** visual review is deferred until the researcher declares the manuscript final; [issue #22](https://github.com/Afthen/PS1-Research/issues/22) is closed with that instruction.

## Key records

- [Shaft-power measurement plan](engineering/shaft-power-measurement-plan.md)
- [Boiler and combustion thermal sizing basis](engineering/boiler-thermal-sizing-basis.md)
- [Research cost estimate](quality/research-cost-estimate.md)
- [Citation audit](quality/citation-audit.md)
- [Claim–evidence matrix](quality/claim-evidence-matrix.md)
- [Manuscript audit](quality/manuscript-audit.md)
- [Adversarial defense readiness](quality/adversarial-defense-readiness.md)
- [Researcher verification notes](quality/researcher-verification-notes.md)
- [Branch reconciliation](quality/branch-reconciliation.md)
- [Research traceability matrix](quality/research-traceability-matrix.md)
- [Research provenance register](quality/provenance-register.md)
- [Issue inbox protocol](quality/issue-inbox-protocol.md)

## Final build validation

The separate `research-hardening` M-184 lifecycle source still lacks a successful current-source build; its runner-allocation failure is tracked under issue #33. The focused `defense-ready-chapters-123` proposal source passed Typst 0.15.1 at run 47466693507 (55-page artifact 15909167709). That defense build does not validate the distinct lifecycle M-184 source. Visual review remains locked under issue #22.

## Working rules

1. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) and the relevant plan/audit before editing.
2. Preserve source provenance and keep unresolved decisions unresolved.
3. Verify each cited source against the claim it supports.
4. Never present design intent as completed fabrication, testing, certification, or compliance.
5. Update audit records in place when evidence changes.
6. **Keep this dashboard short:** status, blockers, and links only. Put detailed explanations in the relevant document or issue; never turn the README into a wall of text.
