# Branch reconciliation — one permanent source and retained history

**Repository:** Afthen/PS1-Research  
**Permanent development branch:** `main`  
**Current main head verified 7 December 2026:** `a7bdfcb376465ea35161c6505d8e20ac2b06d8bc`  
**History-retention PR:** [#73](https://github.com/Afthen/PS1-Research/pull/73), merged with a merge commit at `abb480a57e7600389f186cf896a0ff5c6add4d15`.  
**Archive anchor:** `8b1f77c7771f1ab250cd19e38dffc6bead0f09a2`, whose tree is identical to the pre-merge main tree `d26a262efca33a72b2b23e259df8758976445f37`.

## Current disposition

- `main` is the sole permanent development and research source; its verified current head is `a7bdfcb376465ea35161c6505d8e20ac2b06d8bc`.
- PR #73 preserved the eleven legacy development/documentation heads and the then-current `typst-preview` snapshot as additional parents of the archive anchor. All twelve preserved heads remain reachable from `main`.
- **Legacy ref retirement is complete:** the 7 December 2026 branch search before the current review candidates were created returned the two long-lived refs `main` and `typst-preview`. The eleven legacy refs no longer appear. The current live inventory also includes two temporary review branches: `docs/reconcile-current-master-plan-state` (PR #82 / Master Plan #81; exact current head tracked in canonical queue #47) and `docs/four-member-role-division` (PR #84 / Master Plan #83; exact head `ea61555cf61b026106106ba17f72123ad1bf6328`). These are focused review refs, not permanent development sources.
- `typst-preview` remains the only generated-output branch. It is not a development source and must not be merged into `main`. Main push run [47731148615](https://github.com/Afthen/PS1-Research/actions/runs/47731148615) published both PDFs from source commit `f959b8de3f620f04de24e9ce65ffd95f6ddc5f8f`; the preview README and both PDF objects were fetched and verified.

## Historical branch-head inventory (refs retired unless marked live)

| Branch | Exact preserved head | Current disposition |
|---|---|---|
| `main` | `a7bdfcb376465ea35161c6505d8e20ac2b06d8bc` | Sole permanent development source; current head at this audit. |
| `docs/reconcile-current-master-plan-state` | See exact current head in canonical queue [#47](https://github.com/Afthen/PS1-Research/issues/47) | Temporary documentation-review branch for PR #82 / Master Plan #81; not a permanent source. |
| `docs/four-member-role-division` | `ea61555cf61b026106106ba17f72123ad1bf6328` | Temporary role-charter review branch for PR #84 / Master Plan #83; not a permanent source. |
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
6. Remaining ref deletion is an administrative cleanup operation; it does not require another content migration or merge.

## Remaining repository cleanup

- [x] Main tree consolidated; PR #66.
- [x] Typst preview publishing targets main; PR #70.
- [x] Publisher write permission isolated; PR #72.
- [x] Eleven legacy branch heads and the preview snapshot retained in main ancestry; PR #73.
- [x] Retire the eleven legacy branch refs; the pre-candidate live branch search returned only the two long-lived refs `main` and `typst-preview`. The two current temporary review branches are separately tracked under #81/#82 and #83/#84.
- [x] Retain `typst-preview` as the live generated-PDF publication target.
