# Branch reconciliation — consolidation to one permanent source

**Repository:** Afthen/PS1-Research  
**Permanent branch:** `main` — sole authoritative development and research source after this consolidation  
**Consolidation source:** `research-hardening` at exact ref `753490bb1394fd19476c86b770b9208629811a78`  
**Target baseline:** `main` at `67b59cc7cb9827fc6123e701d0bba538b72617d7`  
**Current comparison:** 3,038 commits ahead / 16 behind / 32 changed paths; merge base `c4e8afa4b15171b5da2e371f9a20043e3a433278`. These are ancestry and changed-path metrics, not a measure of useful work or a merge recommendation.

## Consolidation method

The current project tree is being transferred by exact-file reconciliation onto a branch based on `main`. This preserves the current research content without importing the divergent 3,038-commit graph or overwriting the governance baseline.

The 32-path comparison was inspected path by path:
- 30 content/documentation/source paths are candidates for migration to `main`.
- `.github/workflows/typst.yml` is excluded from the ordinary content migration because workflow changes are separately approval-gated under I-10.
- The new issue template is included as project correspondence infrastructure.
- The current manuscript blob `07aeacd9431dc54432f56805ab3a38220694cc7b` matches the exact source compiled in Typst 0.15.1 run [47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327). This establishes compile provenance only, not visual review or institutional acceptance.

See [branch-consolidation-matrix.md](branch-consolidation-matrix.md) for the path-level dispositions.

## Live branch inventory

Every listed head was checked by comparing its recorded SHA with the live branch ref; each comparison returned `identical`. The branch-search connector returns names but not SHAs, so exact-head verification used the compare endpoint.

| Branch | Exact verified head | Role and disposition |
|---|---|---|
| `main` | `67b59cc7cb9827fc6123e701d0bba538b72617d7` | **Permanent authoritative branch.** Contains `AGENTS.md`, derived `CORE_RULES.md`, and E-12 governance. Preserve. |
| `research-hardening` | `753490bb1394fd19476c86b770b9208629811a78` | **Legacy consolidation source.** Current research tree is being reconciled into `main`; no longer intended as a permanent parallel source. Preserve until content integration and explicit branch-retirement approval. |
| `defense-ready-chapters-123` | `e6fdb31e0610ec35c15b8da2c7da17e7a2273405` | Defense proposal/study source; integrated into `research-hardening` by PR #55. Retain as provenance until explicit retirement approval. |
| `docs/e12-integration-queue` | `1fba113b3dbbf089c4dc32ab00245c474a8f9846` | PR #48 source; governance change already integrated into `main`. Retain as merged provenance until explicit retirement approval. |
| `checkpoint/2026-12-03-bootstrap` | `39c73d4ad95cc2fed06fbcbbe7ab0f8a33265a4b` | Recovery checkpoint with earlier M-162/runner-recovery state. Preserve as a recovery point until a separate retention decision. |
| `revised-paper-typst` | `dda2a832650de99f8ff7aceaf4bafcf57e76a642` | Original consolidated Typst proposal baseline and imported source/history. Historical provenance; do not merge again. |
| `typst-preview` | `b071ebbbf22a55a3af50d0f04811bf8daf3abbc4` | Orphan generated-PDF publication ref, not source. Never merge into `main` or hand-edit. Current PDF blob `9707238bb45bd895e03ec5c7e378eb649ed031fa`. |
| `branch-inactivity-activation` | `23b9a1e128f997aa50874a945f2ee56978c8e9b1` | Retired adaptive branch-inactivity experiment history. Preserve as provenance until explicit retirement approval. |
| `feat/branch-inactivity-single-comment` | `4f4ec16ce50494bf8769fbd08c5be3e3bdb5b3a6` | Retired single-comment automation experiment. Preserve as provenance; do not reactivate. |
| `retire-repo-notifications` | `8cde3e5f56e15b5caed31063245933b17d217201` | Retired repository-notifier implementation/removal history. Preserve as provenance; do not merge again. |
| `docs/post-merge-reconciliation` | `1d158a32620841134e2fce27701493ccf5845108` | PR #58 source, merged into `research-hardening`; exact source ref restored. Temporary documentation execution provenance. |
| `docs/post-integration-branch-audit` | `e1ea51d2fb71896ada37226872a67b10e8b8a461` | PR #61 source, merged into `research-hardening`; exact source ref restored. Temporary documentation execution provenance. |
| `docs/main-dashboard-reconcile` | `1d8a1b78b58915dc92fa0e02891d72cb02f175d8` | PR #63 source, merged into `main`; exact source ref restored. Temporary documentation execution provenance. |

**Live inventory count:** 13 refs at the time of this audit. No branch was deleted, force-updated, or rewritten.

## Operating policy

- `main` is the only permanent development branch.
- Temporary feature, maintenance, and consolidation branches may exist for focused work and review. They are not parallel long-lived sources; after successful integration they should be retired under the repository's approval rules.
- Historical branch-only material must be recoverable before any branch ref is retired. Where suitable, preserve exact commit SHAs in immutable tags or another verified recovery record before deletion; do not infer that a branch can be deleted merely because its changes appear in `main`.
- The generated `typst-preview` ref is an output channel, not a development branch. Its eventual replacement or retirement is a separate workflow/publication decision.
- No branch/tag deletion or workflow change is performed by this audit. I-10 requires explicit owner approval naming the action and affected refs.

## Outstanding approval and verification gates

1. Integrate the focused content PR into `main` after exact-head review and required checks.
2. Decide whether to authorize a workflow update so Typst preview publication follows `main` rather than the legacy `research-hardening` branch. The current workflow is intentionally not changed here.
3. Before retiring any legacy branch refs, identify the exact refs, confirm preservation/recovery of unique history, and obtain explicit I-10 approval for the named deletions.
4. Keep research acceptance, researcher receipt/comprehension, manuscript visual review, external facility access, budget, physical apparatus safety, calibration, and experimental validation as independent gates. Branch consolidation does not close them.
