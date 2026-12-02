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
| Core RRL | 8 Philippine/local + 7 international; 45 bibliography entries |
| Costed partial | ₱14,800.50 trimmed package including M-145 paired moisture checks; omits density, acid value, insoluble solids, and ash-if-needed; **not** all-in |
| Latest preview | [Compiled PDF](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) |
| Preview build | **Stale / dispatch pending** — last successful run [46940625338](https://github.com/Afthen/PS1-Research/actions/runs/46940625338) covers source `9d91f2f5834cc01d22e9219fe3cc979e4a5f9581`; last manuscript-changing commit `6ff05302d8c74d039860b7849502700300eaef08` (blob `d6bfbbeaadd8766b1a94df540c7aef8d0a777b85`) remains the current manuscript source; later branch commits are documentation-only. Dispatch the latest `research-hardening` branch head; verify it still contains this manuscript blob. This manuscript blob is not yet in the PDF. See [issue #29](https://github.com/Afthen/PS1-Research/issues/29). |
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

- [ ] **Facility and cost feasibility:** [issue #15](https://github.com/Afthen/PS1-Research/issues/15) — EARIST inventory/access and qualified test route remain unverified.
- [ ] **Statistical framing:** [issue #28](https://github.com/Afthen/PS1-Research/issues/28) — H0/H1 inferential design or descriptive exploratory evaluation.
- [ ] **Research gap:** provisional after M-143 and the 3 Dec adjacent comparator screen; the USM-KCC Lacumbo lead remains unauthenticated after public-only search, and no researcher contact is requested ([issue #9](https://github.com/Afthen/PS1-Research/issues/9)). See [gap-validation audit](quality/gap-validation-audit.md).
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
