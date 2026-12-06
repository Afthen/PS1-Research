# Branch consolidation matrix — `main` target

**Parent:** [Master Plan #64](https://github.com/Afthen/PS1-Research/issues/64)  
**Source ref:** `research-hardening` at `753490bb1394fd19476c86b770b9208629811a78`  
**Original target baseline:** `main` at `67b59cc7cb9827fc6123e701d0bba538b72617d7`  
**Post-integration target:** `main` at `58a10fc7be7d7016253acf6f33212377886b48a2`  
**Integration result:** PR #66 squash-merged to `main` at `58a10fc7be7d7016253acf6f33212377886b48a2`  
**Commit-graph comparison after squash integration:** 3,038 commits ahead / 17 behind / 32 merge-base paths; merge base `c4e8afa4b15171b5da2e371f9a20043e3a433278`.

## Disposition rule

The current content tree was transferred by PR #66; do not merge the divergent commit graph. Preserve existing `main` governance. The workflow is excluded because editing `.github/workflows/` is separately approval-gated. The historical branch inventory and exact SHAs are in [branch-reconciliation.md](branch-reconciliation.md).

## Path-by-path reconciliation

| # | Path | Main baseline | Legacy source | Disposition | Reason / verification boundary |
|---:|---|---|---|---|---|
| 1 | `.github/ISSUE_TEMPLATE/agent-inbox.md` | Absent | Added | **Integrated** | Project inbox template; does not alter workflow execution or approval rules. |
| 2 | `.github/workflows/typst.yml` | Existing workflow | Modified | **Defer — approval required** | Changes trigger/dispatch/publish behavior and targets `research-hardening`; requires explicit I-10 workflow approval and separate review. |
| 3 | `PROJECT_CONTEXT.md` | Older state | Reconciled current state | **Integrated + reconciled** | Current research context is authoritative; branch metadata is updated to the one-permanent-branch model while prior dated entries remain historical. |
| 4 | `README.md` | Dashboard points to hardening | Current lifecycle dashboard | **Integrated + dashboard rewritten** | Root dashboard must point to files on `main`, not a parallel source branch. |
| 5 | `engineering/boiler-thermal-sizing-basis.md` | Absent | Added | **Integrated** | Evidence-led thermal sizing method; preserves unselected numerical design decisions as unresolved. |
| 6 | `engineering/shaft-power-measurement-plan.md` | Absent | Added | **Integrated** | Current measurement architecture and validation requirements; not a final apparatus specification. |
| 7 | `manuscript/revised_proposal.typ` | Older 620-line version | Current 837-line version | **Integrated** | Source blob `07aeacd9431dc54432f56805ab3a38220694cc7b` matches the manuscript compiled in Typst run 47669085327. Compilation is not visual review or institutional approval. |
| 8 | `quality/README.md` | Short index | Current index | **Integrated + reconciled** | Adds current quality records and corrects branch inventory references. |
| 9 | `quality/adversarial-defense-readiness.md` | Absent | Added | **Integrated** | Defense question register; does not prove researcher comprehension. |
| 10 | `quality/authorship-audit.md` | Absent | Added | **Integrated** | Text-only prose/authorship audit; not an AI-detector score or authorship certification. |
| 11 | `quality/branch-reconciliation.md` | Absent | Prior audit | **Integrated + disposition reconciled** | Must reflect 13 pre-existing legacy/provenance refs, current comparison, and consolidation policy rather than recommending permanent parallel development. |
| 12 | `quality/citation-audit.md` | Older audit | Expanded audit | **Integrated** | Current citation verification and evidence limits. |
| 13 | `quality/claim-evidence-matrix.md` | Older matrix | Expanded matrix | **Integrated** | Current claim-to-source support and limitations. |
| 14 | `quality/defense-quick-reference.md` | Absent | Added | **Integrated** | Defense recall sheet; researcher receipt remains unverified. |
| 15 | `quality/defense-readiness-matrix.md` | Absent | Added | **Integrated** | Section-level readiness and evidence map; does not waive unresolved human/institutional gates. |
| 16 | `quality/defense-study-guide.md` | Absent | Added | **Integrated** | Study guide grounded in the proposal; not a substitute for researcher understanding. |
| 17 | `quality/facility-inquiry-drafts.md` | Absent | Added | **Integrated** | Next-semester DOST-first inquiry drafts; drafts are not sent correspondence or proof of access. |
| 18 | `quality/gap-validation-audit.md` | Absent | Added | **Integrated** | Bounded gap/prior-art audit with explicit inaccessible-source limitations. |
| 19 | `quality/issue-inbox-protocol.md` | Absent | Added | **Integrated** | GitHub issue correspondence procedure; local rules remain governed by `AGENTS.md` / `CORE_RULES.md`. |
| 20 | `quality/manuscript-audit.md` | Earlier audit | Expanded audit | **Integrated** | Current manuscript audit and dated findings; preserves bounded verification claims. |
| 21 | `quality/master-execution-plan.md` | Absent | Added | **Integrated + branch metadata updated** | Lifecycle plan remains the detailed execution record; historical branch-specific entries are retained as history. |
| 22 | `quality/methodology-recommendations.md` | Absent | Added | **Integrated** | Selected methods, candidate approaches, and applicability cautions; final facility-specific validation remains open. |
| 23 | `quality/progress-log.md` | Absent | Added | **Integrated** | Chronological provenance log; retain as history, do not rewrite dated entries to conceal old branch usage. |
| 24 | `quality/provenance-register.md` | Absent | Added | **Integrated** | Records original inputs and evidence classes; preserves provenance. |
| 25 | `quality/research-cost-estimate.md` | Absent | Added | **Integrated** | Current conditional cost estimate and unpriced items; does not imply budget feasibility. |
| 26 | `quality/research-traceability-matrix.md` | Absent | Added | **Integrated** | Research question/objective/measurement/evidence traceability. |
| 27 | `quality/researcher-verification-notes.md` | Absent | Added | **Integrated** | Internal researcher confirmation checklist; not proof that confirmations occurred. |
| 28 | `quality/rrl-balance-audit.md` | Absent | Added | **Integrated** | RRL balance, recency, and evidence-tier audit. |
| 29 | `quality/source-search-log.md` | Absent | Added | **Integrated** | Search provenance and limitations; retain exact historical search record. |
| 30 | `quality/unverified-literature-leads.md` | Short list | Expanded list | **Integrated** | Preserves unauthenticated leads explicitly as unverified, not as cited evidence. |
| 31 | `scripts/optimize-rrl-columns.py` | Absent | Added | **Integrated** | Supporting PDF-based layout utility; output is only a candidate and must not bypass manuscript-lock/visual-review rules. |
| 32 | `scripts/requirements-layout.txt` | Absent | Added | **Integrated** | Pinned dependency for the layout utility. |

## Current disposition summary

- 31 non-workflow paths were integrated into `main` by PR #66 at `58a10fc7be7d7016253acf6f33212377886b48a2`.
- 1 path (`.github/workflows/typst.yml`) remains intentionally unchanged pending explicit workflow authorization.
- No path is discarded.
- No divergent historical commits are merged.
- No pre-existing legacy branch or tag is deleted or rewritten. GitHub automatically removed the temporary `consolidation/main-only` source branch after PR #66 merged.
- Existing `main` `AGENTS.md` and `CORE_RULES.md` remain unchanged and authoritative.

## Required follow-through

1. **Complete:** exact PR #66 diff and imported source blobs were reviewed; the PR's exact-head Typst CI run passed.
2. **Complete:** root dashboard, project context, lifecycle plan, and branch inventory were reconciled to the post-merge `main` state.
3. Decide separately whether to authorize the Typst workflow update so builds/publishing follow `main`.
4. Preserve exact history and obtain explicit authorization before retiring any legacy branch refs.
