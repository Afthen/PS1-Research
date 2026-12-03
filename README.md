# PS1-Research

**Project Study 1:** controlled WCO combustion, steam expansion, and measured mechanical shaft output.

## Dashboard

| Item | Current state |
|---|---|
| Working branch | `research-hardening` — development branch; not merged |
| Baseline / automation | `main`; [PR #1](https://github.com/Afthen/PS1-Research/pull/1) baseline and [PR #35](https://github.com/Afthen/PS1-Research/pull/35) retirement merged; [PR #37](https://github.com/Afthen/PS1-Research/pull/37) later restored the single-comment notifier on `main` (issue [#36](https://github.com/Afthen/PS1-Research/issues/36)); notifier test/operational verification remains incomplete |
| Research contract | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Execution plan | [Master plan](quality/master-execution-plan.md) |
| Traceability | [Research traceability matrix](quality/research-traceability-matrix.md) — problem/gap to RQs, objectives, measurements, calculations, conclusions, and external gates |
| Manuscript | [Revised Chapters I–III](manuscript/revised_proposal.typ) |
| Core RRL | 8 Philippine/local + 7 international; 56 bibliography entries |
| Costed partial | ₱12,937.50 known-price non-rheology services + M-145 checks, with 15% reserve; same-temperature density, rheometry, and required fuel-circuit validation remain unpriced; not all-in |
| Latest preview | [Compiled PDF](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) |
| Preview build | **Stale — current manuscript is not compiled.** Current source commit `2f53c65e40ca10f5b9ae8f8cc3c762bbcc608690` (M-178), manuscript blob `954e70d76cca8b85e3c37b0b4565f52ab3d48768`. Last successful Typst build: [run 47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916), source `fcff3330e169ed0752bbd3d55959b415745df58e`. Latest actual attempt: [run 47042783465](https://github.com/Afthen/PS1-Research/actions/runs/47042783465), on M-172; job `144035053260` failed before runner allocation (`logs_url=null`, `steps=null`). Subsequent M-173–M-178 manuscript updates have not been compiled. No current PDF/artifact or preview publication was produced. Typst 0.15.1 is unavailable in the local runtime. Per researcher direction, validation is deferred until substantive content is complete; see [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
| Local checks | **Typst compilation deferred.** The M-172 uncertainty equations received a symbolic sensitivity-coefficient check; later M-173–M-178 edits have not been compiled or rendered. No visual review was performed. Do not treat static or algebraic checks as a Typst build. See [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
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

- [ ] **Notifier operational verification:** [issue #36](https://github.com/Afthen/PS1-Research/issues/36) — PR #37 merged the single-comment cadence notifier to `main`, but its test job failed before steps/logs and no post-merge scan has been verified. Do not claim operational success until a real run confirms the scan and comment synchronization.
- [ ] **External apparatus, facility, laboratory and cost feasibility (outreach deferred until next semester):** [issue #15](https://github.com/Afthen/PS1-Research/issues/15) — EARIST has no usable apparatus. At next-semester restart, approach DOST-ITDI CED first for a technical/facility-host assessment, DOST OneLab for WCO characterization referral, and DOST-MIRDC for calibration after instrument selection; compare other external hosts only after written DOST scope/access/fee information. No access or service is assumed. The ≤₱20,000 base-case / ₱40,000 risk-adjusted ceiling and all safety/measurement requirements remain binding.
- [ ] **Typst syntax/build check — deferred by researcher:** [issue #33](https://github.com/Afthen/PS1-Research/issues/33) — do not spend time or Actions capacity on Typst compilation, runner recovery, PDF generation, or preview publication during substantive drafting. Treat `manuscript/revised_proposal.typ` as the editable source; the researcher will paste it into Typst when they want to read it. After the manuscript is substantively complete, perform one deliberate syntax/build validation and resolve any compiler errors then.
- [x] **Engineering performance map:** [issue #28](https://github.com/Afthen/PS1-Research/issues/28) — measured shaft-power and system-input-to-shaft-efficiency maps across achieved WCO inlet temperature and common brake-load sequence; formal H0/H1 and population-level significance claims removed.
- [x] **WCO rheology method:** [issue #32](https://github.com/Afthen/PS1-Research/issues/32) — apparent dynamic-viscosity flow curves by controlled-rate coaxial-cylinder rotational rheometry; D445/Cannon-Fenske and generic single-speed Brookfield are not selected. Provider capability/quote remains under issue #15.
- [x] **Bounded literature/gap audit:** 8 local / 7 international core RRL rows and 56 source-to-claim matrix records. M-168/M-169 were screened internal-only due metadata/evidence limits. The candidate gap remains provisional; no “first” or national-absence claim is made. USM-KCC remains unauthenticated, ISAT U Gaitan catalogue-only, and UNTAG full texts unavailable. See [gap audit](quality/gap-validation-audit.md), [claim–evidence matrix](quality/claim-evidence-matrix.md), and [citation audit](quality/citation-audit.md).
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

Typst 0.15.1 validation is **deferred until substantive manuscript content is complete** (issue #33). Do not install/recover runners, compile, generate PDFs, or publish previews during drafting. At the final validation gate, use `bash scripts/check-typst.sh`, compile every Typst source, and verify exact source/blob parity before publishing a preview.

## Working rules

1. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) and the relevant plan/audit before editing.
2. Preserve source provenance and keep unresolved decisions unresolved.
3. Verify each cited source against the claim it supports.
4. Never present design intent as completed fabrication, testing, certification, or compliance.
5. Update audit records in place when evidence changes.
6. **Keep this dashboard short:** status, blockers, and links only. Put detailed explanations in the relevant document or issue; never turn the README into a wall of text.
