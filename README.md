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

The [branch inactivity workflow](.github/workflows/branch-inactivity.yml) posts a GitHub-native `@Afthen` mention when a branch head remains unchanged beyond an adaptive quiet period. Researcher feedback is collected from 👍/👎 reactions on bot alert comments: 👍 reduces the delay by 10 seconds, 👎 increases it by 30 seconds, using the latest 10 ratings, a 120-second baseline, and 60–600 second bounds. The latest observed bot alert reported 130 seconds from seven owner reactions (5 👍, 2 👎). The threshold is recalculated from the latest 10 reactions on every push or scheduled trigger.

A five-minute scheduled scan checks every repository branch and is activated when this workflow is merged into the default branch. Push-triggered checks operate on branches that contain the workflow file. Alerts are deduplicated by branch and commit SHA; branches are never modified or deleted. See [issue #23](https://github.com/Afthen/PS1-Research/issues/23).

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

GitHub Actions documents a five-minute minimum schedule interval; scheduled runs can also be delayed or dropped under load. Push-triggered checks only run on branches containing this workflow. Therefore the 140-second threshold is a detection threshold, not a guaranteed two-minute notification SLA for every branch. See https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#onschedule and https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#schedule.
