# PS1-Research

**Project Study 1:** controlled WCO combustion, steam expansion, and measured mechanical shaft output.

## Dashboard

| Item | Current state |
|---|---|
| Working branch | `research-hardening` at `bc85e7f...` — active lifecycle branch; defense Chapters I–III integrated through [PR #55](https://github.com/Afthen/PS1-Research/pull/55), post-merge records refreshed through [PR #58](https://github.com/Afthen/PS1-Research/pull/58); still separate from `main` |
| December 9 defense candidate | [Master Plan #49](https://github.com/Afthen/PS1-Research/issues/49) — Chapters I–III proposal defense; includes [#59 five-minute presentation plan](https://github.com/Afthen/PS1-Research/issues/59) |
| Defense readiness | **In progress** — bounded source-support and current-source build checks pass; official course-template confirmation, researcher comprehension, and the explicit manuscript-lock decision for visual review remain before handoff |
| Defense source ref | [`defense-ready-chapters-123`](https://github.com/Afthen/PS1-Research/tree/defense-ready-chapters-123) — preserved at `e6fdb31...` as source/provenance after integration via PR #55 |
| Baseline | `main`; [PR #1](https://github.com/Afthen/PS1-Research/pull/1) consolidated baseline |
| Research contract | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Execution plan | [Master plan](quality/master-execution-plan.md) |
| Traceability | [Research traceability matrix](quality/research-traceability-matrix.md) — problem/gap to RQs, objectives, measurements, calculations, conclusions, and external gates |
| Manuscript | [Revised Chapters I–III](manuscript/revised_proposal.typ) |
| Defense study material | [Quick reference](quality/defense-quick-reference.md) · [Full study guide](quality/defense-study-guide.md) · [27-question adversarial register](quality/adversarial-defense-readiness.md) |
| Core RRL | 8 Philippine/local + 7 international; 56 bibliography entries |
| Costed partial | ₱12,937.50 known-price non-rheology services + M-145 checks, with 15% reserve; includes only one density sample. Additional pump-inlet/T1–T3 density points, rheometry, and required fuel-circuit validation remain unpriced; not all-in |
| Latest lifecycle preview | [Compiled PDF](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) — generated from consolidated source `ff8a74b...` by [Typst CI run 47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327) |
| Current proposal PDF artifact | [Artifact 15995509646](https://github.com/Afthen/PS1-Research/actions/runs/47669085327/artifacts/15995509646) — successful Typst 0.15.1 build of the consolidated `research-hardening` source |
| Preview build | The consolidated lifecycle source `ff8a74b...` passed pinned Typst 0.15.1 in [run 47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327); artifact [15995509646](https://github.com/Afthen/PS1-Research/actions/runs/47669085327/artifacts/15995509646) uploaded and `typst-preview` publication succeeded. The generated preview README records source branch/commit and manuscript/workflow links. The PDF is not visually reviewed or institutionally format-approved. |
| Local checks | Exact consolidated source commit `ff8a74bdefdde5af478321f7e02559ffa0890d45` passed all-source compilation with Typst 0.15.1, artifact upload, and preview publication in run 47669085327. This proves compilation/artifact generation only. Visual review remains locked under issue #22; institutional line spacing, font, margins, cover, and citation requirements remain unconfirmed. |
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
- [x] **Current-source Typst build and generated preview:** [issue #33](https://github.com/Afthen/PS1-Research/issues/33) — consolidated source `ff8a74b...` passed pinned Typst 0.15.1, artifact upload, and `typst-preview` publication in run 47669085327. Visual review remains separately locked until the researcher declares the manuscript final under issue #22.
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

The consolidated `research-hardening` source at `ff8a74bdefdde5af478321f7e02559ffa0890d45` passed the pinned Typst 0.15.1 workflow in [run 47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327). All Typst sources compiled, artifact `15995509646` uploaded, and the generated PDF was published to `typst-preview`. Visual review remains locked under issue #22; no institutional-format or physical-validation claim is made.

## Working rules

1. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) and the relevant plan/audit before editing.
2. Preserve source provenance and keep unresolved decisions unresolved.
3. Verify each cited source against the claim it supports.
4. Never present design intent as completed fabrication, testing, certification, or compliance.
5. Update audit records in place when evidence changes.
6. **Keep this dashboard short:** status, blockers, and links only. Put detailed explanations in the relevant document or issue; never turn the README into a wall of text.
