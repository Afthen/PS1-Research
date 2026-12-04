# PS1-Research

**Project Study 1:** controlled WCO combustion, steam expansion, and measured mechanical shaft output.

## Dashboard

| Item | Current state |
|---|---|
| Working branch | `research-hardening` — development branch; not merged |
| Baseline | `main`; [PR #1](https://github.com/Afthen/PS1-Research/pull/1) consolidated baseline |
| Research contract | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Execution plan | [Master plan](quality/master-execution-plan.md) |
| Traceability | [Research traceability matrix](quality/research-traceability-matrix.md) — problem/gap to RQs, objectives, measurements, calculations, conclusions, and external gates |
| Manuscript | [Revised Chapters I–III](manuscript/revised_proposal.typ) |
| Core RRL | 8 Philippine/local + 7 international; 56 bibliography entries |
| Costed partial | ₱12,937.50 known-price non-rheology services + M-145 checks, with 15% reserve; includes only one density sample. Additional pump-inlet/T1–T3 density points, rheometry, and required fuel-circuit validation remain unpriced; not all-in |
| Latest preview | [Compiled PDF](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) |
| Preview build | **Stale — current manuscript is not compiled.** Current source commit `b39279ff992a6877a9e500798d324158a9c8cf4f` (M-184), manuscript blob `ea5193bf167aea10b31e6c265aada94f6dfd789e`. Last successful Typst build: [run 47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916), source `fcff3330e169ed0752bbd3d55959b415745df58e`. Researcher authorized GitHub Actions on 4 December. The current-source push run [47230565883](https://github.com/Afthen/PS1-Research/actions/runs/47230565883) and failed-job reruns (attempts 2 and 3) all failed before runner allocation (`runner_id=0`, empty runner name, no steps); no Typst compiler command or diagnostics exist. No current PDF/artifact or preview publication was produced. The current preview remains stale; see [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
| Local checks | **Typst build authorized but not yet executed.** The M-184 source push and failed-job reruns (attempts 2 and 3) all failed before runner allocation; no compiler step ran. No visual review was performed. Do not treat static or algebraic checks as a Typst build. See [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
| Submission status | **Not ready** — no usable EARIST apparatus; external test facility/partner, safe apparatus, all-in budget, regulatory route, and adviser approval remain open |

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

Typst 0.15.1 validation is **authorized but not yet passed** (issue #33). The current M-184 run failed before runner allocation; no compiler step ran. Once a hosted runner is available, use `bash scripts/check-typst.sh`, compile every Typst source, and verify exact source/blob parity before publishing a preview. Visual review remains locked under issue #22.

## Working rules

1. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) and the relevant plan/audit before editing.
2. Preserve source provenance and keep unresolved decisions unresolved.
3. Verify each cited source against the claim it supports.
4. Never present design intent as completed fabrication, testing, certification, or compliance.
5. Update audit records in place when evidence changes.
6. **Keep this dashboard short:** status, blockers, and links only. Put detailed explanations in the relevant document or issue; never turn the README into a wall of text.
