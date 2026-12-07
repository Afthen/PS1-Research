# Branch reconciliation — one permanent source and retained history

**Repository:** Afthen/PS1-Research  
**Permanent development branch:** `main`  
**Main baseline inspected before PR #75's documentation-only sync:** `abb480a57e7600389f186cf896a0ff5c6add4d15`  
**History-retention PR:** [#73](https://github.com/Afthen/PS1-Research/pull/73), merged with a merge commit at `abb480a57e7600389f186cf896a0ff5c6add4d15`.  
**Archive anchor:** `8b1f77c7771f1ab250cd19e38dffc6bead0f09a2`, whose tree is identical to the pre-merge main tree `d26a262efca33a72b2b23e259df8758976445f37`.

## Current disposition

- `main` is the sole permanent development and research source.
- The eleven approved legacy development/documentation refs and the exact `typst-preview` snapshot were preserved as additional parents of the archive anchor. PR #73 merged that anchor into `main` without changing the main tree. The merge commit has parents `e9e95955754f963e9a12ff49d47cabf3e0927053` and `8b1f77c7771f1ab250cd19e38dffc6bead0f09a2`.
- All twelve preserved heads were independently compared against `main` after the merge. Each returned `status=behind`, `ahead_by=0`, and `files=0`: every exact head is now reachable from `main`, with no unmerged file delta.
- **Deletion is not yet complete.** The available GitHub connection supports ref creation/update and read operations but exposes no branch-ref deletion operation. The eleven legacy refs therefore remain visible. No branch was force-updated or deleted. Their retirement is safe from a history-retention perspective, but the actual delete-ref operation must be performed through a GitHub interface/API with delete-ref capability.
- `typst-preview` is deliberately retained as the generated-output publication target. Its commit is also preserved in main's ancestry. It is not a development branch and must not be merged as a normal source tree: the PDF is generated output, and the main-only publisher job refreshes it from the exact main source SHA. The PDF remains available at [revised_proposal.pdf](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf).

## Branch inventory

| Branch | Exact preserved head | Current disposition |
|---|---|---|
| `main` | `abb480a57e7600389f186cf896a0ff5c6add4d15` | Sole permanent development source. |
| `research-hardening` | `753490bb1394fd19476c86b770b9208629811a78` | Legacy consolidation source; content migrated by PR #66; history retained in PR #73. Delete ref when GitHub delete-ref capability is available. |
| `defense-ready-chapters-123` | `e6fdb31e0610ec35c15b8da2c7da17e7a2273405` | Defense source integrated into prior lineage; history retained in PR #73. Delete ref when possible. |
| `docs/e12-integration-queue` | `1fba113b3dbbf089c4dc32ab00245c474a8f9846` | PR #48 source; governance is on main; history retained. Delete ref when possible. |
| `checkpoint/2026-12-03-bootstrap` | `39c73d4ad95cc2fed06fbcbbe7ab0f8a33265a4b` | Recovery checkpoint; exact commit retained in main ancestry. Delete ref when possible. |
| `revised-paper-typst` | `dda2a832650de99f8ff7aceaf4bafcf57e76a642` | Historical Typst proposal baseline; history retained. Delete ref when possible. |
| `branch-inactivity-activation` | `23b9a1e128f997aa50874a945f2ee56978c8e9b1` | Retired experiment; history retained. Delete ref when possible. |
| `feat/branch-inactivity-single-comment` | `4f4ec16ce50494bf8769fbd08c5be3e3bdb5b3a6` | Retired automation experiment; history retained. Delete ref when possible. |
| `retire-repo-notifications` | `8cde3e5f56e15b5caed31063245933b17d217201` | Retired notifier implementation/removal history; history retained. Delete ref when possible. |
| `docs/post-merge-reconciliation` | `1d158a32620841134e2fce27701493ccf5845108` | PR #58 documentation source; history retained. Delete ref when possible. |
| `docs/post-integration-branch-audit` | `e1ea51d2fb71896ada37226872a67b10e8b8a461` | PR #61 documentation source; history retained. Delete ref when possible. |
| `docs/main-dashboard-reconcile` | `1d8a1b78b58915dc92fa0e02891d72cb02f175d8` | PR #63 dashboard source; history retained. Delete ref when possible. |
| `typst-preview` | `d83dec9bceca328f0cdcce60af46d4adaae2f99e` | Keep as generated-output branch; updated only by the main-only publisher. Also preserved in main ancestry. |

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
- [ ] Delete the eleven legacy branch refs after the GitHub connection provides delete-ref capability.
- [x] Retain `typst-preview` as the live generated-PDF publication target.
