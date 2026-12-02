# PS1-Research

Project Study 1 research repository for the design, fabrication, and experimental evaluation of an integrated waste-cooking-oil (WCO) combustion–steam generation system.

## Current status

- **Default branch:** `main`
- **Current working proposal:** [`manuscript/revised_proposal.typ`](manuscript/revised_proposal.typ)
- **Project continuity:** [`PROJECT_CONTEXT.md`](PROJECT_CONTEXT.md)
- **Baseline consolidation:** [PR #1 — merged](https://github.com/Afthen/PS1-Research/pull/1)
- **Status:** Working Chapters I–III proposal; not a report of completed fabrication or experiments.

The current research direction uses one traceable, characterized WCO feedstock and studies burner-inlet fuel preheating temperature as the sole experimental factor. Steam is the useful output. See `PROJECT_CONTEXT.md` for the full research contract, constraints, and unresolved decisions.

## Repository map

```text
.
├── README.md
├── PROJECT_CONTEXT.md
├── .github/workflows/typst.yml
├── manuscript/
│   └── revised_proposal.typ
├── scripts/
│   └── check-typst.sh
├── research/
│   ├── source-material/
│   │   ├── original-draft.pdf
│   │   └── original-draft-transcription.md
│   └── history/
│       └── model-turn-01.md … model-turn-08.md
└── quality/
    ├── citation-audit.md
    ├── manuscript-audit.md
    ├── claim-evidence-matrix.md
    └── unverified-literature-leads.md
```

## Branch inactivity notifications

The [branch inactivity workflow](.github/workflows/branch-inactivity.yml) derives a quiet threshold for each branch from the median of up to 20 recent positive inter-commit gaps. It applies a 120-second minimum and a five-hour cap. Branches with fewer than five gaps use the median of eligible branch medians; if no branch has enough history, the fallback is 120 seconds. A branch's quiet timer starts when a new head is first observed, using the push event where available and the next scan otherwise.

The notifier maintains **one rolling comment** on [issue #23](https://github.com/Afthen/PS1-Research/issues/23), editing it in place rather than creating a new comment for every alert. When a branch/head newly crosses its threshold, the workflow removes and re-adds `@Afthen` in the edit to generate a fresh GitHub notification; resolved branches are removed silently. The old 👍/👎 reaction-feedback mechanism is removed. Push-triggered checks wait for the branch-specific cadence on branches containing the workflow. A five-minute scheduled scan checks all repository branches after this workflow is merged into the default branch. GitHub's schedule is best-effort and not an exact delivery SLA. Branches are never modified or deleted.

## Build

The repository pins Typst **0.15.1** in GitHub Actions.

With Typst 0.15.1 installed locally:

```bash
bash scripts/check-typst.sh
```

The script compiles every `.typ` source to a temporary output directory. CI uploads the compiled PDF as the `typst-pdfs` workflow artifact. Generated PDFs are not committed; source files remain authoritative.

## Working rules

1. Read `PROJECT_CONTEXT.md` before changing the research direction or manuscript.
2. Preserve original evidence and historical discussion; archive rather than silently delete provenance.
3. Keep unresolved decisions explicitly unresolved.
4. Verify every cited source and compare the cited claim with the source itself.
5. Do not describe design intent as fabricated, tested, certified, or demonstrated.
6. Do not claim emissions performance or pressure-equipment compliance without the required measurements and approvals.
7. Update the audit records when findings are corrected or new evidence is obtained.

## Important limitations

The proposal is not yet approved by the adviser, the test facility and WCO supplier are not confirmed, treatment temperatures remain to be established experimentally, and pressure-equipment requirements require qualified engineering determination. The manuscript's exact Arial Narrow formatting is also pending a properly licensed, embeddable font solution.


## Timing limitation

GitHub Actions documents a five-minute minimum schedule interval; scheduled runs can also be delayed or dropped under load. Push-triggered checks only run on branches containing this workflow. Therefore the cadence-derived inactivity threshold is a detection threshold, not a guaranteed two-minute notification SLA for every branch. See https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#onschedule and https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#schedule.
