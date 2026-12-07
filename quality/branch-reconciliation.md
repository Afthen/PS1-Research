# Branch reconciliation — one permanent source and retained history

**Repository:** Afthen/PS1-Research  
**Permanent development branch:** `main`  
**Main head at the start of this post-retirement inventory reconciliation:** `f268a77e16f9a20e37f66f0153ab59aef77882f4`  
**History-retention PR:** [#73](https://github.com/Afthen/PS1-Research/pull/73), merged with a merge commit at `abb480a57e7600389f186cf896a0ff5c6add4d15`.  
**Archive anchor:** `8b1f77c7771f1ab250cd19e38dffc6bead0f09a2`, whose tree is identical to the pre-merge main tree `d26a262efca33a72b2b23e259df8758976445f37`.

## Current disposition

- `main` is the sole permanent development and research source. It was at `f268a77e16f9a20e37f66f0153ab59aef77882f4` when the post-retirement inventory reconciliation began.
- `typst-preview` is the generated-output branch, not a development source; its current exact head is `c88fd877f3cea94b2049ae77a31fc799b669960b`.
- Eleven legacy development/documentation refs were retired after their heads were preserved through PR #73; their historical heads remain reachable in main ancestry. PRs #82, #84, #87, and #89 are merged. The temporary refs associated with #87/#89 are no longer live.
- The superseded temporary refs `coursework/grouped-pdf-submissions` (`be2e727ceb06099a431b6e5bbf484b595b613e9c`) and `docs/recursive-plan-hierarchy` (`1e3ebd484a77f8258d12c00feb3791c9b06f7481`) were deleted by the owner after direct authorization. A fresh GitHub branch listing confirms neither ref remains live; their exact former heads are retained here as historical provenance.
- PR #107 merged at `1bb3cd5c7cdbee5c23d889563025cb6b70322bf0`; PR #112 merged at `c0b10cc7b8d5c9a67e8ec21d0a1bd6ea42f434f0`; PR #114 merged at `f268a77e16f9a20e37f66f0153ab59aef77882f4`. The post-retirement reconciliation is tracked by candidate [#115](https://github.com/Afthen/PS1-Research/issues/115).
- `typst-preview` remains output-only and must not be merged into `main`. Main publication run [#47805499298](https://github.com/Afthen/PS1-Research/actions/runs/47805499298) compiled and published from source commit `1bb3cd5c7cdbee5c23d889563025cb6b70322bf0`; the later PR #112 change was Markdown-only and did not trigger Typst publication.

## Live ref inventory after owner-authorized retirement

| Branch | Exact current head | Role / disposition |
|---|---|---|
| `main` | `f268a77e16f9a20e37f66f0153ab59aef77882f4` | Sole permanent development and research source at the start of this reconciliation. |
| `typst-preview` | `c88fd877f3cea94b2049ae77a31fc799b669960b` | Generated PDF publication output; never a source branch. |


## Historical branch-head inventory (preserved heads and dated dispositions)

| `coursework/grouped-pdf-submissions` | `be2e727ceb06099a431b6e5bbf484b595b613e9c` | Superseded temporary work ref associated with closed PR #102; deleted by the owner after direct authorization, following PR #114 integration. No longer live. |
| `docs/recursive-plan-hierarchy` | `1e3ebd484a77f8258d12c00feb3791c9b06f7481` | Superseded temporary documentation ref; deleted by the owner after direct authorization, following PR #114 integration. No longer live. |

| Branch | Exact preserved head | Current disposition |
|---|---|---|
| `main` | `b3a46f75c77530e7f9a0d4a174b2974be8d7b4b7` | Main head at the earlier branch audit; subsequently advanced through later integrations. See the live-ref inventory above for the current head. |
| `docs/post-merge-state-reconciliation` | `f16d718b26aa4f96097f8560854a62b5f0f3edfd` | Merged via PR #87 at `d382a8c491cf84136964bede4b8c5ef992ec073b`; its temporary ref has since been retired. |

| `research-hardening` | `753490bb1394fd19476c86b770b9208629811a78` | Legacy consolidation source; content migrated by PR #66; history retained in PR #73. Ref retired; exact head remains reachable in main ancestry. |
| `defense-ready-chapters-123` | `e6fdb31e0610ec35c15b8da2c7da17e7a2273405` | Defense source integrated into prior lineage; history retained in PR #73. Ref retired; exact head remains reachable in main ancestry. |
| `docs/e12-integration-queue` | `1fba113b3dbbf089c4dc32ab00245c474a8f9846` | PR #48 source; governance is on main; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `checkpoint/2026-12-03-bootstrap` | `39c73d4ad95cc2fed06fbcbbe7ab0f8a33265a4b` | Recovery checkpoint; exact commit retained in main ancestry. Ref retired; exact head remains reachable in main ancestry. |
| `revised-paper-typst` | `dda2a832650de99f8ff7aceaf4bafcf57e76a642` | Historical Typst proposal baseline; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `branch-inactivity-activation` | `23b9a1e128f997aa50874a945f2ee56978c8e9b1` | Retired experiment; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `feat/branch-inactivity-single-comment` | `4f4ec16ce50494bf8769fbd08c5be3e3bdb5b3a6` | Retired automation experiment; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `retire-repo-notifications` | `8cde3e5f56e15b5caed31063245933b17d217201` | Retired notifier implementation/removal history; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `docs/post-merge-reconciliation` | `1d158a32620841134e2fce27701493ccf5845108` | PR #58 documentation source; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `docs/post-integration-branch-audit` | `e1ea51d2fb71896ada37226872a67b10e8b8a461` | PR #61 documentation source; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `docs/main-dashboard-reconcile` | `1d8a1b78b58915dc92fa0e02891d72cb02f175d8` | PR #63 dashboard source; history retained. Ref retired; exact head remains reachable in main ancestry. |
| `typst-preview` | `d83dec9bceca328f0cdcce60af46d4adaae2f99e` | Live generated-output branch; this is the historical snapshot preserved by PR #73, not a claim about its mutable current head. |

## Prior content consolidation

PR #66 integrated 31 non-workflow paths from `research-hardening` into `main` at `58a10fc7be7d7016253acf6f33212377886b48a2`. The divergent commit graph was not imported during that content migration. PR #70 migrated Typst preview publication to `main`; PR #72 isolated `contents: write` to a dedicated main-only publisher job. See [branch-consolidation-matrix.md](branch-consolidation-matrix.md) for the path-by-path migration record and the [canonical E-12 queue](https://github.com/Afthen/PS1-Research/issues/47) for integration history.

## Operating policy

1. `main` is the only permanent source of development and research content.
2. Temporary work branches exist only for focused, reviewable changes and are retired after integration.
3. Preserve unique commit history in main ancestry before deleting legacy refs; PR #73 has now done so for the eleven named refs and the preview snapshot.
4. `typst-preview` is an output channel, not a source branch. Do not hand-edit it or merge its generated PDF into the source tree.
5. Do not interpret successful compilation/publication as visual review, institutional-format acceptance, technical validation, or physical safety approval.
6. Remaining ref deletion is an administrative cleanup operation; it does not require another content migration or merge, but each deletion still requires separate direct owner authorization under I-10.

## Remaining repository cleanup

- [x] Main tree consolidated; PR #66.
- [x] Typst preview publishing targets main; PR #70.
- [x] Publisher write permission isolated; PR #72.
- [x] Eleven legacy branch heads and the preview snapshot retained in main ancestry; PR #73.
- [x] Retire the eleven legacy branch refs; their heads remain preserved in main ancestry.
- [x] Retire the two superseded temporary refs (`coursework/grouped-pdf-submissions`, `docs/recursive-plan-hierarchy`) after direct owner authorization; a fresh GitHub branch listing confirms both refs are absent.
- [x] Retain `typst-preview` as the live generated-PDF publication target.
