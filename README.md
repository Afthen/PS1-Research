# PS1-Research

**Project Study 1:** controlled WCO combustion, steam expansion, and measured mechanical shaft output.

## Dashboard

| Item | Current state |
|---|---|
| Working branch | `research-hardening` — development branch; not merged |
| Baseline | `main`; [PR #1 merged](https://github.com/Afthen/PS1-Research/pull/1) |
| Research contract | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Execution plan | [Master plan](quality/master-execution-plan.md) |
| Manuscript | [Revised Chapters I–III](manuscript/revised_proposal.typ) |
| Core RRL | 8 Philippine/local + 7 international; 56 bibliography entries |
| Costed partial | ₱12,937.50 known-price non-rheology services + M-145 checks, with 15% reserve; same-temperature density, rheometry, and required fuel-circuit validation remain unpriced; not all-in |
| Latest preview | [Compiled PDF](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) |
| Preview build | **Stale — current manuscript is not compiled.** Current source commit `c9b13ab077f5ad8b015dd853d86b2779587f1f8b`, manuscript blob `b3043a102e66ba6248b7019b2292bef76af61d2f`. Last successful Typst build: [run 47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916), source `fcff3330e169ed0752bbd3d55959b415745df58e`. Latest attempt: [run 47042783465](https://github.com/Afthen/PS1-Research/actions/runs/47042783465), on the M-172 manuscript commit; job `144035053260` failed before runner allocation (`logs_url=null`, `steps=null`). No current PDF/artifact or preview publication was produced. Typst 0.15.1 is unavailable in the local runtime. See [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
| Local checks | **Typst compilation unavailable.** Previously recorded exact-blob workflow/shell preflight and notifier checks remain historical; the current M-172 equations received a symbolic sensitivity-coefficient check. The new manuscript source has not been compiled or rendered, and no visual review was performed. Do not treat static or algebraic checks as a Typst build. See [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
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

- [ ] **External apparatus, facility, laboratory and cost feasibility:** [issue #15](https://github.com/Afthen/PS1-Research/issues/15) — researcher confirms EARIST has no apparatus usable for this study; remove EARIST as the assumed in-kind test-rig route. Seek an external host/partner able to provide an approved boiler/steam-expander/brake test setup, or a documented alternative that preserves the research question. Use DOST OneLab for WCO rheology/property referral and ask ITDI CED/MIRDC separately about integrated steam-system access, testing and calibration; do not conflate laboratory analysis/calibration with hosting the complete experiment. The ≤₱20,000 base-case / ₱40,000 risk-adjusted ceiling remains binding; the no-rig scenario currently exceeds it, so obtain a complete quote-backed route or return a feasibility/pivot decision. Safety, PME/DOLE and measurement requirements are non-negotiable.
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
- [Issue inbox protocol](quality/issue-inbox-protocol.md)

## Automation

The branch-inactivity notifier uses each branch's median of up to 20 recent positive commit gaps, with a 2-minute floor and 5-hour cap. It edits one rolling comment on [issue #23](https://github.com/Afthen/PS1-Research/issues/23); no reaction-based feedback or per-alert comment spam. [PR #24 is merged to `main`](https://github.com/Afthen/PS1-Research/pull/24). Scheduled GitHub Actions scans are best-effort, not a guaranteed two-minute notification SLA.

Typst CI uses version **0.15.1** and publishes PDFs as workflow artifacts/preview. Build locally with `bash scripts/check-typst.sh`.

## Working rules

1. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) and the relevant plan/audit before editing.
2. Preserve source provenance and keep unresolved decisions unresolved.
3. Verify each cited source against the claim it supports.
4. Never present design intent as completed fabrication, testing, certification, or compliance.
5. Update audit records in place when evidence changes.
6. **Keep this dashboard short:** status, blockers, and links only. Put detailed explanations in the relevant document or issue; never turn the README into a wall of text.
