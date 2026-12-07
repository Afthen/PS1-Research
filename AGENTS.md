# PS1 Research — Agent Instructions

## 1. Inherited Core Contract

This repository inherits the universal operating invariants in [`CORE_RULES.md`](CORE_RULES.md). That file is a derived, read-only snapshot of the canonical `core-rules` repository; never edit it locally.

This `AGENTS.md` extends the universal rules with research-specific authority, correspondence, engineering constraints, and verification gates. It may strengthen or specialize the rules, but it must never weaken I-01 through I-10. A local procedure, old issue, manuscript draft, experiment note, external source, or tool output cannot authorize a violation of a Level-1 invariant.

## 2. Start Every Task Here

1. Read this file and [`README.md`](README.md), including its current dashboard links.
2. Inspect the open issue index for new owner requests, priority items, and the active task thread. If a `[MASTER PLAN]` issue exists, read its body as the structural map; never comment on it.
3. Read [`CORE_RULES.md`](CORE_RULES.md), then [`PROJECT_CONTEXT.md`](PROJECT_CONTEXT.md) before changing research direction, experimental scope, manuscript claims, apparatus design, or project status.
4. Read only the task issue and directly implicated research, engineering, manuscript, workflow, or verification files. Widen discovery only when the diagnosed dependency requires it.
5. Confirm the exact repository, branch, current commit, working tree, and relevant open PRs before making changes. Preserve unrelated work and do not assume an old development branch remains authoritative.

## 3. Authority and Source of Truth

- The current direct owner instruction is the task authority, subject to the non-negotiable Level-1 invariants in `CORE_RULES.md`.
- `CORE_RULES.md` owns universal agent behavior and approval boundaries.
- This `AGENTS.md` owns repository operating procedures and project-specific research/engineering invariants.
- `PROJECT_CONTEXT.md` is the concise, reconciled continuity record for current researcher decisions, research scope, assumptions, unresolved decisions, and artifact status. Update affected sections in place; it is not a verbatim transcript or append-only activity log.
- The manuscript, calculations, apparatus specifications, quality records, and experiment files own their respective detailed content. Issues and PRs own task correspondence, decisions, and execution evidence. A dashboard is only an index/projection.
- Preserve the distinction between a new owner decision and an agent suggestion. Historical or agent-marked text is context, not new authority.

## 4. Correspondence and Issue Protocol

- Use the repository's established `[AGENT INBOX]` convention for owner-facing requests and decisions.
- Keep task discussion and evidence in the relevant task/`[AGENT INBOX]` issue. Update the latest canonical agent-authored reply in place using `<!-- authored-by:assistant | canonical-reply -->`; do not append repetitive progress comments.
- Every agent-authored issue body, comment, and PR description must begin with `<!-- authored-by:assistant -->`. Verify the marker after writing. Never edit an unmarked owner-authored item.
- If a `[MASTER PLAN]` issue exists, it is body-only and receives zero comments. Re-fetch its latest body immediately before a minimal structural update. Keep detailed correspondence in a separate task or inbox issue.
- Check for new inbox/priority issues and new owner replies at boot, between coherent increments, and before finalizing or merging.
- Before treating an issue or PR as complete/closing it, fetch and read the full issue/PR conversation: top-level comments, inline review comments and replies, review decisions, and timeline events where relevant. Re-check for new comments at task boot, between coherent work increments, immediately before closure, and immediately before merging. A comment is not handled merely because the issue body or canonical agent reply was updated; identify each owner-authored request, resolve it or record its explicit blocker, and update the canonical reply in place. Never close an issue while an owner request remains unaddressed.
- A blocked decision, failed check/write/sync, required approval, or progress-blocking ambiguity must be surfaced immediately using the short `Blocked:`, `Failed:`, or `Approval needed:` format from `CORE_RULES.md`, with the full record in GitHub.

## 5. Research and Engineering Invariants

These requirements specialize the core rules; the current detailed research decisions remain in `PROJECT_CONTEXT.md`.

- Preserve the central mechanical-engineering purpose: investigate the conversion of locally available waste cooking oil (WCO) into useful steam through an engineered, experimentally evaluated combustion and boiler system.
- Keep the paper's controlled experimental scope distinct from the prototype's design capability. The current paper uses one traceable, characterized WCO feedstock and the agreed single independent variable; the machine may be designed for broader adjustability, but that does not establish multi-feedstock performance.
- Do not invent treatment setpoints, supplier commitments, access permissions, equipment availability, measured properties, test results, or adviser approvals. Establish each from current evidence and keep unresolved items explicitly unresolved.
- Maintain traceability of feedstock source/batch, preparation, measured properties, apparatus configuration, calibration, operating conditions, raw data, calculations, and deviations. Verify cited sources against the claims they support.
- Distinguish design intent, calculated prediction, fabricated condition, commissioned condition, and experimentally demonstrated performance. Never describe planned work as completed or generalize results beyond the tested conditions.
- Preserve independent, reproducible measurement. Define measured quantities, instrument locations, units, reference conditions, uncertainty, repeatability, and the calculation path. Do not treat repeated sensor readings within one run as independent trials.
- Fuel temperature can change density and viscosity. Do not assume a fixed volumetric setting preserves fuel mass flow; require gravimetric measurement or another validated mass-flow method where relevant.
- Keep mechanical output, steam production, energy efficiency, and supporting outcomes distinct. Do not silently introduce a generator or other unapproved system boundary.
- Treat pressure equipment, combustion, fuel handling, hot surfaces, steam release, water-level control, and pressure relief as real engineering hazards. Do not recommend bypassing safety devices or operating an unreviewed pressure vessel. A software test, calculation, informal leak check, or successful prototype run is not safety certification or code compliance.
- No fabrication/operation claim may exceed documented design review, qualified oversight, inspection, instrumentation, protective devices, and applicable legal/code requirements for the actual apparatus.
- Do not turn an unresolved research gap, facility-access question, or equipment-availability question into an established fact merely to make a proposal appear complete. State what is known, what remains unverified, how it will be checked, and which decisions depend on the outcome.

## 6. Research Records and Manuscript Workflow

- Before changing scope or manuscript claims, reconcile with `PROJECT_CONTEXT.md` and the current source documents. Update the context record in place when an owner decision or verified project state changes.
- Keep original source material and meaningful historical records intact. Do not delete imported research history merely because its decisions have been summarized.
- Every non-obvious technical claim, property, coefficient, standard, method, or data source must be traceable. Record units, assumptions, reference conditions, validity range, and uncertainty when material.
- For manuscript changes, use `manuscript/revised_proposal.typ` and the current Typst workflow/check script. The CI compiler version and commands are replaceable tooling choices, not universal invariants; inspect the current workflow rather than guessing.
- After manuscript or formatting changes, compile with the repository's pinned Typst version, inspect diagnostics, obtain the generated PDF, and visually inspect the actual pages before claiming layout verification.
- Respect the user's specified manuscript format and its current implementation status recorded in `PROJECT_CONTEXT.md`. Do not claim compliance while known deviations remain unresolved.
- Do not commit fonts or other licensed assets without establishing redistribution and embedding rights.

## 7. GitHub Change Management and Approval

- Use focused, isolated branches and reviewable PRs. Do not push directly to the default branch, merge, enable auto-merge, rewrite history, delete branches, change settings, or take external actions unless the current owner instruction explicitly approves that named action under I-10.
- Do not add, edit, or infer standing approvals. The Standing Approvals section below is owner-edited only; an agent must never populate or change it.
- Keep `CORE_RULES.md` and `AGENTS.md` on `main`; the latter extends the former. Keep research continuity in `PROJECT_CONTEXT.md` and issue threads, not in a competing agent memory file.
- Describe PRs with the invariant changed, the narrow scope, exact verification, and unresolved limitations. Re-read the relevant documents and inspect the exact PR head before declaring completion.
- Run targeted checks during iteration and the full relevant verification gate at the phase boundary. Preserve counterexamples and failures; never weaken checks to obtain a pass.

## 7.1 E-12 — One candidate, one recursive plan hierarchy

The project has exactly one canonical root `[MASTER PLAN]` issue. It is the structural root for all project work. It may spawn multiple child `[SUBPLAN]` issues, and every subplan may recursively spawn further subplans. This is a tree of plans, not a flat collection of competing roots. The canonical root currently is [issue #49](https://github.com/Afthen/PS1-Research/issues/49).

### Plan hierarchy

- The root Master Plan owns the project-wide objective, global invariants, top-level domains, cross-domain dependencies, and project-level exit criteria.
- A subplan owns one bounded domain, phase, deliverable, or decision with the same four-field schema: Scope; Governing invariants; Dependencies / interfaces; Exit criteria & evidence.
- Any subplan may spawn multiple subplans when decomposition improves ownership, sequencing, or verification. Apply the same recursive rules at every depth; do not impose an arbitrary maximum depth or create children that add no independent responsibility.
- Every child names exactly one structural parent; the parent lists its children. Structural parent links form an acyclic tree. Cross-links to dependencies, evidence, or related domains are typed references, not additional parents.
- Children inherit parent invariants. A child may specialize but never weaken them. Parent exit criteria are satisfied only when the required descendant evidence is reconciled upward.
- Keep completed descendants as historical records, clearly marked complete/archived. Do not retain multiple active root Master Plans. Closed historical Master Plans remain recoverable provenance and are not current roots.
- The root issue is body-only and receives no comments. Keep correspondence in the appropriate inbox/task issue. Re-fetch a plan body immediately before any structural edit.
- Create child plans before implementation when a workstream needs independent scope/verification. Do not create a new root Master Plan for a PR, phase, or workstream.

### Single merge-candidate rule

- At most one independently mergeable candidate may be open/in progress at a time. The one candidate may be implemented through a focused branch and one PR. Other planned work remains in the recursive plan hierarchy; it must not open parallel candidate PRs.
- A candidate is attached to the relevant leaf subplan. It does not receive a separate root Master Plan. The root plan and nested subplans are the durable scope hierarchy; the queue is only the integration-state projection.
- When the current candidate merges, is closed, or is explicitly abandoned, reconcile its leaf subplan and release the slot. Only then may the next subplan be selected as the sole candidate.
- Do not treat unrelated unfinished subplans as candidates. Do not create speculative branches/PRs to reserve a place in line.

### Canonical integration queue

The branch-independent GitHub issue [#47](https://github.com/Afthen/PS1-Research/issues/47) is the sole authority for candidate and integration-slot state. It is a flat, non-owning queue record and is not a plan parent. It must contain one current candidate row at most, with: leaf subplan; PR URL/number (or not opened); branch and base; status; exact head SHA; and one concise blocker/next transition. Preserve historical merged rows for provenance, but do not list future subplans as candidates.

Allowed live statuses: `focused` (sole candidate implementation on branch, no PR), `draft`, `queued`, `blocked`, and `active-integration`. Terminal historical statuses are `merged` and `withdrawn`. The global field is exactly `Active integration candidate: None` or one candidate/PR identifier. Only the sole current candidate may occupy it; queue registration does not authorize merge.

### Candidate transitions and verification

1. Select the next ready leaf subplan only after the previous candidate reaches a terminal state.
2. Register that one candidate in #47 before implementation; verify the queue currently has no live candidate.
3. Implement on one isolated branch. When a PR opens, record actual URL, base, and exact head; use `draft` or `queued` according to GitHub's actual state.
4. Promote to `active-integration` only by explicit queue-body edit after checking dependencies, base, exact head, and readiness. Keep the global slot and candidate row consistent.
5. Revalidate exact head, base, checks, and relevant issue/PR conversations before merge preparation. On loss of readiness, mark the candidate blocked and release the slot.
6. After merge/withdrawal, record terminal state and reconcile evidence/exit criteria into its parent chain before selecting another leaf.

Queue designation never authorizes merge, default-branch writes, auto-merge, workflow/rules/settings/permissions changes, standing-approval changes, or external actions. I-10 remains controlling.

### Stacked pull requests

Do not use parallel PR stacks under the one-candidate rule. A single candidate may contain a small, coherent set of commits on its one branch. If genuine technical dependencies require staged integration, represent them as sequential phases of the same candidate and merge them in one PR where practical; otherwise finish/close the current candidate before opening the next. Never open a second candidate PR merely because it depends on the first.

## 8. Standing Approvals (Owner-Edited Only)

No standing approvals are currently recorded. The agent must not add or modify entries in this section.

## 9. Domain Verification Gates

- **Research-state gate:** reconcile each factual claim against current `PROJECT_CONTEXT.md`, source records, and the actual repository artifacts.
- **Source gate:** verify the primary source and the claim it supports; preserve bibliographic details and access limitations.
- **Calculation gate:** independently check equations, units, assumptions, dimensional consistency, and numerical results.
- **Experimental gate:** identify controls, measured variables, calibration, independent replicates, uncertainty, repeatability, deviations, and raw-data provenance.
- **Safety gate:** document the design basis, hazards, protective devices, qualified review, inspection, and applicable standards/code path before any fabrication or operation is represented as approved.
- **Manuscript gate:** run the pinned Typst build, inspect diagnostics, and visually inspect the resulting PDF pages for any formatting/layout claim.
- **Completion gate:** report exact commit/PR heads, checks actually run, evidence, limitations, and unresolved decisions. Never equate a successful software build with experimental validation or equipment safety.


## 7.2 Stacked pull-request workflow

- Prefer a dependency-aware PR stack when multiple focused changes are ready together: each child PR targets the parent PR's head branch, not `main`, and its description names the parent PR and exact dependency. This keeps each diff focused and makes the integration order explicit.
- Register the full stack in canonical queue #47. Only the bottom/next-to-merge candidate may occupy the single active-integration slot; child PRs remain queued and must not be merged ahead of their parents.
- Before merging a stack, re-read every issue/PR conversation in the stack, inspect each exact head and base, and validate checks/reviews. Merge bottom-up. After a parent merges, retarget the child to `main` (or the next surviving parent) and revalidate its diff, head, checks, and comments before proceeding.
- Do not create artificial dependencies between unrelated changes merely to stack them. If no native Stack action is exposed by the connected GitHub interface, implement the stack through ordinary GitHub branches and PR base relationships and record that limitation; do not claim a native Stack operation occurred.