# Branch reconciliation — 4 December 2026

**Repository:** Afthen/PS1-Research  
**Authoritative branch:** `main`  
**Active research-development branch:** `research-hardening`  
**Scope:** All eight branch refs returned by GitHub on 4 December 2026, the merged PRs associated with those refs, and the current repository automation/manuscript dispositions.

## Method and decision rule

The branch inventory was reconciled against `main` using GitHub branch search, branch-to-main commit comparisons, the available merged PR metadata/diffs, and the authoritative project documents. A branch is not disposable merely because its PR is merged: retain provenance where its purpose is historical or it contains a recovery snapshot. Do not merge a branch just to eliminate divergence. The working rule remains: no development-to-`main` merge until the research acceptance gates pass and the researcher explicitly authorizes it.

The GitHub compare endpoint reports `research-hardening` as diverged from `main`, with 27 changed paths in the latest comparison. Ahead/behind commit counters are intentionally not treated as a measure of unique work: they move as documentation commits are added and reflect commit-graph reachability rather than useful file content. The file-level inventory below is the relevant content disposition. A broad merge/rebase would be unsafe without a dedicated review of the actual patch and source parity.

## Branch disposition

| Branch | Comparison / linked PR | Unique purpose and disposition |
|---|---|---|
| `main` | Default branch; PR #1 and historical cleanup/reversal PRs merged | Authoritative baseline. PR #1 established the consolidated research baseline. The optional repository notification experiment was subsequently discontinued again by researcher direction; its implementation-removal change is tracked separately. Historical PRs and CI failures remain provenance only. |
| `research-hardening` | Active development branch; diverged from `main` | Contains the current research work: M-178 manuscript source, research contract, engineering plans, cost model, evidence/citation audits, master plan, progress log, and issue protocol. It is not merged. It does not yet contain the later PR #37 main-branch notifier change. Keep it as the research working branch; reconcile current documentation and branch state without merging. |
| `checkpoint/2026-12-03-bootstrap` | Recovery snapshot; compared with `research-hardening` | Contains `CHECKPOINT.md` and a recoverable snapshot of an earlier M-162/runner-recovery state. Compared with the active branch it is behind on manuscript and research hardening and ahead only in the checkpoint-specific record and earlier document state. Preserve as a recovery/provenance branch; do not merge wholesale or treat it as current. |
| Historical PR #24 source ref | Historical PR merged | Retained as provenance for a discontinued repository experiment; not an active source branch. |
| Historical PR #37 source ref | PR #37 merged | Retained as provenance for a superseded repository experiment; not an active source branch. |
| `retire-repo-notifications` | PR #35 merged | Historical cleanup patch. Its state was later superseded and then retired again; retain the branch and PR only as provenance. |
| `revised-paper-typst` | PR #1 merged | Original consolidated research baseline. Its source material and history are represented in the merged baseline and later research-hardening work. Retain the ref as historical provenance; do not merge it again. |
| `typst-preview` | No common ancestor with `main` | Separate generated-preview/publication branch, not a source-development branch. The current preview is stale relative to M-178. Preserve its publication role; do not merge it into source branches. Issue #33 controls final validation/publication. |

## Main-versus-development content map

The `research-hardening` branch contains the working versions of the following unique content groups that are not part of the minimal `main` baseline:

- Research-control documents: `PROJECT_CONTEXT.md`, `quality/master-execution-plan.md`, `quality/issue-inbox-protocol.md`, and the progress/audit registers.
- Engineering deliverables: the shaft-power measurement plan and boiler/combustion thermal-sizing basis.
- Current manuscript and research evidence: M-178 `manuscript/revised_proposal.typ`, citation audit, claim–evidence matrix, gap/source-search records, methodology recommendations, authorship audit, and adversarial-defense register.
- Cost and execution material: the sourced cost register, facility inquiry drafts, researcher verification notes, and RRL balance audit.
- Supporting script: `scripts/optimize-rrl-columns.py` and its requirements file.

The current branch comparison also identifies changes to the Typst workflow and dashboard/context files. These must be included in the eventual PR review; do not equate the successful earlier Typst builds with a successful build of M-178.

## Discontinued repository experiment

The researcher has again discontinued the optional repository notification experiment. Its implementation is being removed from `main`; no related workflow, script, test, or dashboard item is part of the active repository state. Earlier PRs, issue comments, and CI failures remain immutable provenance, not active instructions.

## Remaining disposition

- **Phase 00.4 branch accounting:** complete for inventory, comparison, provenance, and disposition. The unmerged state is intentional and does not invalidate the inventory.
- **Development merge:** still prohibited by the existing project rule until Phases 03–07 acceptance gates pass and the researcher explicitly authorizes the merge.
- **Branch deletion:** no delete-branch operation is exposed by the connected GitHub actions. Merged/historical refs therefore remain as provenance; no destructive cleanup is attempted.
- **Research feasibility:** unchanged. Issue #15 remains deferred until next semester; no facility, apparatus, quotation, or safety approval is assumed.
- **Manuscript validation:** unchanged. Issue #33 defers Typst validation until substantive manuscript completion, and issue #22 separately requires the researcher's explicit manuscript lock before visual review.
