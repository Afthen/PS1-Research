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
| Preview build | **Stale — current manuscript is not compiled.** Current source: `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`, blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`. Last successful Typst build: [run 47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916), source `fcff3330e169ed0752bbd3d55959b415745df58e`. Latest unsuppressed Typst attempt: [run 47026752695](https://github.com/Afthen/PS1-Research/actions/runs/47026752695), source `0354d9d0b2259b03fead9a2fbacec05e77a178bf`; job `143981443264` failed with `runner_id=0`, no runner name, and no steps. The two latest M-162 manuscript commits (`44d2265` and `1cd3017`) contain `[skip ci]`, so push-triggered CI was intentionally suppressed; manual `workflow_dispatch` is not affected. No new attempt was dispatched because the hosted-runner allowance was reported exhausted and local Typst 0.15.1 is unavailable. See [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
| Local checks | **Preflight passed; Typst build unavailable** — a previous exact-blob local preflight is recorded in the progress log. In the current runtime, the scratch rerun passes Node syntax checks, 11/11 notifier tests, both workflow YAML parses, and `bash -n scripts/check-typst.sh`; however, the manually rehydrated JavaScript files did not reproduce their upstream Git blob SHAs, so this rerun is supplemental, not exact-source verification. The 800-line manuscript also passes a static delimiter/math-delimiter scan, with M-162's two sampling planes present. No Typst compile is available without the pinned 0.15.1 compiler/package. See [issue #33](https://github.com/Afthen/PS1-Research/issues/33). |
| Submission status | **Not ready** — facility, safe apparatus, budget, regulatory route, and adviser approval remain open |

## Research contract

- **Paper:** Approach A — one traceable, characterized WCO batch.
- **Machine:** Approach B — adaptable prototype; untested capabilities remain design intent.
- **Independent variable:** measured WCO temperature immediately upstream of the atomizer.
- **Primary outcome:** maximum sustained brake/shaft power over the same predeclared load sweep.
- **Secondary outcome:** synchronized system-input-to-shaft efficiency.
- **Useful output:** mechanical shaft load; no generator.
- **Budget ceiling:** ₱40,000 total; conservative base-case target ≤₱20,000.

## Open gates

- [ ] **Facility, rheology quote, and cost feasibility:** [issue #15](https://github.com/Afthen/PS1-Research/issues/15) — verify EARIST inventory/access (the official President's Corner reports a ₱10M CHED grant for a thermal-power trainer, but award/delivery/commissioning/access remain unverified); use DOST OneLab's single-inquiry referral for the ISO 3219-aligned WCO rheology package; ask ITDI CED directly about boiler/expander access. Confirm the required coaxial-cylinder/cup-and-bob method, upper valid laminar shear-rate range, same-temperature density method, quote, current DOLE permit/inspection records, PME responsibility, and safety requirements; validate the assembled fuel circuit in an approved non-ignition setup before any combustion trial or setting T1–T3.
- [ ] **Typst CI runner recovery:** [issue #33](https://github.com/Afthen/PS1-Research/issues/33) — the workflow and compiler script previously completed successfully; the latest unsuppressed attempt failed before runner allocation (`runner_id=0`, no steps). GitHub Status now reports Actions operational, while later jobs in a separate workflow also failed before runner allocation. The current commit's `[skip ci]` suppresses push-triggered runs, but the workflow already supports manual dispatch; the active-branch workflow now also publishes the preview on manual dispatch. No attempt was spent while hosted-runner usage was reported at 100%. Owner-side check remains: review account billing/budget and repository Actions policy; restore included/paid hosted compute or provide a self-hosted runner, then run **Typst CI** on `research-hardening` and verify artifact `typst-pdfs` plus `typst-preview` README source commit and manuscript blob parity.
- [x] **Engineering performance map:** [issue #28](https://github.com/Afthen/PS1-Research/issues/28) — measured shaft-power and system-input-to-shaft-efficiency maps across achieved WCO inlet temperature and common brake-load sequence; formal H0/H1 and population-level significance claims removed.
- [x] **WCO rheology method:** [issue #32](https://github.com/Afthen/PS1-Research/issues/32) — apparent dynamic-viscosity flow curves by controlled-rate coaxial-cylinder rotational rheometry; D445/Cannon-Fenske and generic single-speed Brookfield are not selected. Provider capability/quote remains under issue #15.
- [ ] **Research gap:** narrowed to controlled raw-WCO atomizer-inlet temperature versus measured shaft power and matched energy accounting; Ino's JP2022141525A/JP7619847B2 waste-edible-oil boiler/fuel-conditioning patent, other patent architecture/preheating disclosures, adjacent used-lubricating-oil boiler/control work, and historical EPA used-oil boiler tests are prior art. M-148/M-149 are used-lubricating-oil prior art; M-150 is unauthenticated. All remain internal-only, not WCO or shaft-output validation. ISAT U/USM local leads remain unresolved; no contact requested. See [gap audit](quality/gap-validation-audit.md), [USM issue #9](https://github.com/Afthen/PS1-Research/issues/9), and [ISAT U issue #10](https://github.com/Afthen/PS1-Research/issues/10).
- [ ] **Manuscript lock:** visual review is deferred until the researcher declares the manuscript final; [issue #22](https://github.com/Afthen/PS1-Research/issues/22) is closed with that instruction.

## Key records

- [Shaft-power measurement plan](engineering/shaft-power-measurement-plan.md)
- [Research cost estimate](quality/research-cost-estimate.md)
- [Citation audit](quality/citation-audit.md)
- [Claim–evidence matrix](quality/claim-evidence-matrix.md)
- [Manuscript audit](quality/manuscript-audit.md)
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
