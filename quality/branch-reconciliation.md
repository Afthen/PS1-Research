# Branch reconciliation — 7 December 2026

**Repository:** Afthen/PS1-Research  
**Default branch at PR #63 integration:** `main` — `67b59cc7cb9827fc6123e701d0bba538b72617d7`  
**Active lifecycle integration anchor:** `research-hardening` — PR #61 merge commit `6e6b8b331e6821ab6ff33493f51d73eb106ca495`  
**Integrated changes:** [PR #55](https://github.com/Afthen/PS1-Research/pull/55), [PR #58](https://github.com/Afthen/PS1-Research/pull/58), and [PR #61](https://github.com/Afthen/PS1-Research/pull/61) into `research-hardening`; [PR #48](https://github.com/Afthen/PS1-Research/pull/48) and [PR #63](https://github.com/Afthen/PS1-Research/pull/63) into `main`.  
**Scope:** Live branch search returned thirteen refs: ten retained project/provenance refs and three temporary documentation-execution refs. All ten retained refs were checked against their previously recorded exact SHAs; unchanged refs compare as identical. The two advanced target refs are anchored by their verified merge commits.

## Method and interpretation

- Used the live GitHub branch search to establish the current ref-name set.
- Used exact-SHA-to-branch comparisons to verify whether each retained ref still points to its recorded head. The `main` and `research-hardening` heads are verified at their current merge SHAs.
- Compared every retained ref with the current `main` head where a common ancestor exists. Recorded ahead/behind values are ancestry metadata, not work-volume measures. The generated-only `typst-preview` ref is intentionally orphaned and has no common ancestor.
- Reviewed the changed-path set for `research-hardening` relative to `main`; it contains 32 paths. No file-level delta or commit count is treated as proof of readiness, usefulness, or disposability.
- GitHub's branch search connector returns names but not ref SHAs. Exact SHAs below are independently verified by comparison against the recorded SHA (identical result) or by the merge response for the target branches. The three temporary refs are `docs/post-merge-reconciliation`, `docs/post-integration-branch-audit`, and `docs/main-dashboard-reconcile`; their exact heads and merged PR purposes are recorded below.

No branch is deleted or archived by this audit. Deletion, force-push, or history rewriting remains approval-gated under I-10 and requires direct owner approval naming the exact ref/action.

## Retained project and provenance refs

| Branch | Verified exact head | Comparison to current `main` (`90a4cc5`) | Purpose / evidence | Disposition |
|---|---|---|---|---|
| `main` | `67b59cc7cb9827fc6123e701d0bba538b72617d7` | Default branch; PR #63 merge commit | Canonical home of `AGENTS.md` / `CORE_RULES.md`; PR #48 added the E-12 queue contract and PR #63 reconciled lifecycle dashboard links. | **Preserve — authoritative default branch.** |
| `research-hardening` | `6e6b8b331e6821ab6ff33493f51d73eb106ca495` | PR #61 merge anchor; comparison snapshot at branch head `0b7edbc86a7529f4d0b6b71680bccd7815660c21`: 3036 ahead / 16 behind; 32 changed paths | Active lifecycle source. PR #55 integrated the defense source; PR #58 reconciled the dashboard/context; PR #61 completed the post-integration branch audit. The consolidated manuscript blob is `07aeacd9431dc54432f56805ab3a38220694cc7b`; Typst run [47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327) compiled the source and published the preview from source commit `ff8a74b...`. | **Preserve — active lifecycle source.** Do not merge wholesale to `main`; promote only scoped, separately reviewed material after researcher confirmation. |
| `defense-ready-chapters-123` | `e6fdb31e0610ec35c15b8da2c7da17e7a2273405` | Diverged; merge base `c4e8afa4b15171b5da2e371f9a20043e3a433278`; 3015 ahead / 16 behind; 32 changed paths | Defense Chapters I–III source and study package. PR #55 integrated this exact commit as the second parent of `ff8a74b...`; the source ref was restored after GitHub's automatic deletion-on-merge behavior. | **Preserve — defense provenance.** Already integrated; do not merge again. |
| `docs/e12-integration-queue` | `1fba113b3dbbf089c4dc32ab00245c474a8f9846` | 0 ahead / 3 behind; source head is the merge base | PR #48's two-file governance change is merged into `main`; PR #63 subsequently corrected the root dashboard; the source ref was restored at its exact pre-merge SHA. | **Preserve — merged governance provenance.** |
| `checkpoint/2026-12-03-bootstrap` | `39c73d4ad95cc2fed06fbcbbe7ab0f8a33265a4b` | Diverged; merge base `c4e8afa4b15171b5da2e371f9a20043e3a433278`; 2693 ahead / 16 behind; 26 changed paths | Recovery snapshot with `CHECKPOINT.md` and an earlier M-162/runner-recovery state. | **Preserve — recovery provenance.** Do not merge wholesale. |
| `revised-paper-typst` | `dda2a832650de99f8ff7aceaf4bafcf57e76a642` | Diverged; merge base `adc024fbb6e90b077166a8630705c4d3e1f4018c`; 24 ahead / 18 behind; 23 changed paths | Original consolidated Typst proposal baseline and imported source/history records. PR #1 established the later baseline. | **Preserve — historical source provenance.** Do not merge again. |
| `typst-preview` | `b071ebbbf22a55a3af50d0f04811bf8daf3abbc4` | No common ancestor; generated-only orphan | Generated PDF publication ref. README records source branch `research-hardening`, source commit `ff8a74b...`, manuscript blob `07aeacd...`, and workflow. Current publication is from run [47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327); PDF blob `9707238bb45bd895e03ec5c7e378eb649ed031fa`. | **Preserve — generated publication.** Never merge into source or hand-edit. |
| `branch-inactivity-activation` | `23b9a1e128f997aa50874a945f2ee56978c8e9b1` | Diverged; merge base `c4e8afa4b15171b5da2e371f9a20043e3a433278`; 22 ahead / 16 behind; zero changed-file entries | Retired adaptive branch-inactivity experiment history. Zero net file delta does not erase its unique commit history. | **Preserve — retired experiment provenance.** |
| `feat/branch-inactivity-single-comment` | `4f4ec16ce50494bf8769fbd08c5be3e3bdb5b3a6` | Diverged; merge base `341104185fd8512c6d370f36c82ca510934c5dd3`; 10 ahead / 12 behind; 7 changed paths | Retired single-comment automation experiment; retains workflow/scripts/tests no longer active on `main`. | **Preserve — retired implementation provenance.** Do not reactivate or merge. |
| `retire-repo-notifications` | `8cde3e5f56e15b5caed31063245933b17d217201` | Diverged; merge base `264af92b97f70988fc64f994346df5fdaa8926a7`; 5 ahead / 13 behind; 4 changed paths | Retirement branch removing the old notifier scripts, tests, and workflow. | **Preserve — retirement provenance.** Do not merge again. |

## Temporary documentation-execution refs

| Branch | Verified state | Purpose | Disposition |
|---|---|---|---|
| `docs/post-merge-reconciliation` | `1d158a32620841134e2fce27701493ccf5845108`; exact source head restored | 3020 ahead / 16 behind relative to `main`; PR #58 source branch for the dashboard/context/branch-inventory reconciliation, merged into `research-hardening` at `bc85e7f...`. | Preserve while audit records refer to it; no deletion approval. |
| `docs/post-integration-branch-audit` | Source head `e1ea51d2fb71896ada37226872a67b10e8b8a461`; 3032 ahead / 16 behind relative to `main`; PR #61 merged at `6e6b8b331e6821ab6ff33493f51d73eb106ca495`. | Executes child plan #60; updated the branch inventory and promotion assessment. | Preserve as exact source provenance until parent #54 is closed; branch ref restored after merge. |
| `docs/main-dashboard-reconcile` | Source head `1d8a1b78b58915dc92fa0e02891d72cb02f175d8`; 0 ahead / 1 behind relative to `main`; PR #63 merged at `67b59cc7cb9827fc6123e701d0bba538b72617d7`. | Executes child plan #62; one-file default-branch README dashboard correction. | Preserve as exact source provenance until parent #54 is closed; branch ref restored after merge. |

## Main-promotion assessment

**Recommendation: do not merge `research-hardening` wholesale into `main` now. Prepare selective, reviewed promotion candidates after the 9 December proposal defense and researcher confirmation.**

At exact branch-head snapshot `0b7edbc86a7529f4d0b6b71680bccd7815660c21`, `research-hardening` compared with `main` at `67b59cc7cb9827fc6123e701d0bba538b72617d7` reports 3036 commits ahead / 16 behind and 32 changed paths. The 32 paths are a bounded file-level difference, not a small or automatically safe merge. They include:

- the substantive proposal manuscript and its engineering/measurement basis;
- research context, dashboards, traceability, citation, gap, cost, and defense records;
- the lifecycle execution plan and progress/provenance material;
- scripts and their supporting requirements; and
- `.github/workflows/typst.yml`, a workflow change subject to I-10's separate approval gate.

The branch is also 14 commits behind `main`; target-branch governance changes must not be overwritten or silently omitted. The exact merge base is `c4e8afa4b15171b5da2e371f9a20043e3a433278`. The changed paths show that a broad merge would mix proposal content, operational records, scripts, and workflow behavior in one unit.

**Safer promotion sequence:**

1. Keep `main` as the stable default and `research-hardening` as the active working source through the 9 December defense.
2. Obtain researcher confirmation on the final proposal baseline and the manuscript-lock decision. Issue #49 remains open because receipt, institutional template/rubric confirmation, and team comprehension are not verified; issue #22's visual-review lock remains researcher-controlled.
3. Build one or more narrowly scoped promotion candidates with their own M-05 planning roots. Separate the research/manuscript baseline from any workflow change. Keep operational history/progress logs and generated preview refs out of a submission-oriented baseline unless there is a specific reason to promote them.
4. Rebase/merge the target changes against the then-current `main` through PRs, inspect each exact diff, and preserve the E-12 governance content already on `main`.
5. Treat any workflow modification, default-branch merge, or direct push as a separately named I-10 approval gate. This audit does not perform those actions.

No candidate is recommended for deletion or archival. The exact unique history and recovery role of all ten retained refs remains useful; the three temporary documentation refs are still referenced by active audit records. Do not delete any branch merely to reduce the branch count.

## Integration and acceptance state

- PR #55: merged into `research-hardening` at `ff8a74bdefdde5af478321f7e02559ffa0890d45`; first parent `4e13e9ab65c36c8d9cc197b97675c9cf47eb0a08`; second parent `e6fdb31e0610ec35c15b8da2c7da17e7a2273405`.
- PR #58: merged into `research-hardening` at `bc85e7f3611f20f9f66295ac6b399439a309b40b`.
- PR #48: merged into `main` at `90a4cc50397d0f4014da42acab37bdbb829236ca`.
- The E-12 active integration slot in [#47](https://github.com/Afthen/PS1-Research/issues/47) is `None`.
- [#49](https://github.com/Afthen/PS1-Research/issues/49) remains open; do not infer researcher receipt or defense readiness from the build/preview.
- [#59](https://github.com/Afthen/PS1-Research/issues/59) is the five-minute presentation child plan created from inbox #57.
- [#22](https://github.com/Afthen/PS1-Research/issues/22) visual review remains locked pending explicit researcher manuscript-final declaration.
- [#15](https://github.com/Afthen/PS1-Research/issues/15) and [#40](https://github.com/Afthen/PS1-Research/issues/40) retain physical, external, cost, and lifecycle gates.
- No manuscript visual review, institutional acceptance, fabrication, experimental validation, or apparatus safety approval is claimed.
