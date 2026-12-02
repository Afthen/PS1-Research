# PS1-Research

**Purpose:** Design and experimentally evaluate a WCO-fired steam-generation system.

## Dashboard

| Item | Current state |
|---|---|
| Manuscript | [Revised Chapters I–III proposal](manuscript/revised_proposal.typ) |
| Research contract | [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) |
| Active branch | `main` |
| Latest baseline | [PR #1](https://github.com/Afthen/PS1-Research/pull/1) |
| Branch notifier | [PR #24 — merged](https://github.com/Afthen/PS1-Research/pull/24) |
| Proposal status | Working draft; not approved or experimentally validated |

**Research invariant:** one characterized WCO feedstock; burner-inlet preheating temperature as the sole experimental factor; useful steam as the output. The paper uses Approach A; the adaptable prototype uses Approach B.

## Open gates

- [ ] Facility, boiler/pressure-equipment route, and qualified engineering oversight — [#15](https://github.com/Afthen/PS1-Research/issues/15)
- [ ] Choose the H0/H1 or descriptive-only statistical framing — [#28](https://github.com/Afthen/PS1-Research/issues/28)
- [ ] Dispatch and verify the current Typst preview — [#29](https://github.com/Afthen/PS1-Research/issues/29)
- [ ] Researcher visual review of the rendered proposal — [#22](https://github.com/Afthen/PS1-Research/issues/22)

## Repository map

- `manuscript/` — authoritative Typst manuscript
- `research/source-material/` — original draft and transcription
- `research/history/` — preserved historical discussion
- `quality/` — citation, claim-evidence, manuscript, and literature audits
- `.github/workflows/` — build and repository automation
- `scripts/` — local build checks

## Build

Requires Typst **0.15.1**: `bash scripts/check-typst.sh`. CI uploads PDFs as artifacts; generated PDFs are not committed.

## Working rules

1. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) before changing research direction or manuscript.
2. Preserve provenance; keep unresolved decisions unresolved.
3. Verify sources against the claims they support.
4. Never present design intent as completed fabrication, testing, certification, or compliance.
5. Update audit records when evidence or findings change.
6. **Keep dashboards short.** Show status, blockers, and links; put explanations in the relevant document or issue. Never turn a dashboard into a wall of text.

## Known limits

The proposal is not adviser-approved. Facility and WCO supplier are unconfirmed; treatment temperatures and pressure-equipment requirements remain subject to testing and qualified review. Arial Narrow 12 pt formatting remains blocked by a properly licensed, embeddable font.
