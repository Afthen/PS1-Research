# GitHub issue inbox protocol

**Message title convention:** `[AGENT INBOX] - <short topic>`

The hyphen and topic are mandatory. Never create an issue with the bare `[AGENT INBOX]` prefix. Keep the topic concise (about 3–8 words) and descriptive enough to distinguish the thread in the dashboard.

Example: `[AGENT INBOX] - Philippine RRL source balance`

Use the repository's **Agent inbox message** issue template. One issue should contain one coherent instruction or decision. Include links and acceptance criteria when they matter. Do not put secrets or credentials in issues.

## Authorship / correspondence markers

Because the GitHub connector may post through the researcher's account, GitHub's `user.login` is not a reliable way to distinguish researcher messages from agent messages. Use explicit body markers instead:

- Researcher instructions begin with or use the exact title prefix `[AGENT INBOX]`.
- Every agent-authored issue comment begins with **`[AGENT REPLY]`** as its first line.
- Never infer authorship from the GitHub account name, avatar, or displayed author. Read the marker and the full comment thread.
- Agent replies must not use the `[AGENT INBOX]` prefix, which is reserved for researcher instructions.

## Issue-as-diff rule

Treat each issue as a small, versioned work file rather than an append-only discussion thread.

- The **issue body is the canonical current state**: scope, decisions, requirements, dependencies, acceptance criteria, status, and links to authoritative artifacts. Update it in place when the state changes; do not append another copy of the same information.
- A researcher-authored comment is an incoming delta against that state. Read the complete thread, identify every unacknowledged researcher instruction/decision, and reconcile it into the issue body and the relevant plan/document. Do not treat the GitHub account identity as authorship evidence: an agent message must carry the exact `[AGENT REPLY]` marker.
- Acknowledge all newly observed researcher-authored comments. Consolidate acknowledgements and current response into the latest agent-authored top-level comment by editing it in place. Create a comment only if no agent reply exists. Every new agent-authored comment begins with `[AGENT REPLY]` on its first line.
- Preserve failure history and superseded decisions in the appropriate audit/progress record, with dates and disposition. The issue body should show the current state and link to that record; do not erase failures merely to shorten the thread.
- Do not rewrite unrelated closed-thread history. When a closed issue receives a new researcher instruction, reopen it only if the requested work remains actionable and is not already superseded; otherwise record the disposition in the current authoritative issue/document.

## Reply-edit rule

When a researcher adds a message to an issue that already has an `[AGENT REPLY]`, edit the **most recent agent-authored top-level comment** in place instead of posting another response. Add a new comment only when the issue has no prior agent reply. Keep the edited response consolidated and current; do not create duplicate progress replies.

## Communication channel rule

All project correspondence must be routed through GitHub Issues, not the ChatGPT chat interface. This includes acknowledgements, progress reports, decisions, questions, blockers, commit references, and verification results. Use the `[AGENT REPLY]` marker for every agent-authored comment. Use chat only when required by the platform or when the researcher explicitly asks for a chat response.

## Dashboard rule

Keep `README.md` as a compact dashboard, not a narrative report. Show only current status, active blockers/next actions, key project metrics, and links to the authoritative records. Move technical explanations, evidence summaries, decision history, and detailed progress into their dedicated documents or issues. Do not duplicate long sections from `PROJECT_CONTEXT.md`, the execution plan, or audit files in the README. A dashboard should remain scannable at a glance.

## Agent polling rule

While an agent session is actively working on this repository, the agent must:

1. Check open issues titled with the exact `[AGENT INBOX]` prefix before starting work.
2. After **each completed micro-step** (a discrete inspection, source verification, coherent edit, commit, or validation), immediately search open issues again before beginning the next micro-step.
3. If a new inbox issue exists, pause at the next safe boundary and read the full issue and comments. Acknowledge it, classify priority/dependencies, and add the requested work to the appropriate phase/subphase of quality/master-execution-plan.md with a deliverable and acceptance criterion. Do not immediately switch active work to a newly received low-level issue; resume the current planned task and execute queued work in plan order. Reprioritize only for an explicitly blocking issue, a safety/validity dependency, or an explicit researcher priority change.
4. If multiple inbox issues are waiting, record all of them in the plan and schedule them in creation order unless an issue explicitly marks itself `Blocking` or the researcher explicitly gives a different priority. A blocking instruction takes precedence.
5. Acknowledge the issue with an interpretation and planned action. After implementation, comment with exact files/decisions, commit SHA(s), test/build status, and any remaining limitations. Close only when the requested work is complete; otherwise leave open and explain the blocker.
6. Re-check the inbox after responding to an issue and before returning to the interrupted task.

## Important execution limitation

GitHub Issues are a durable **message queue**, not a live connection to an already-running ChatGPT session. Creating an issue does not, by itself, wake an agent, deliver a message into a chat, or guarantee background execution. The agent can poll and react to new issues only while an active session/tool workflow is running or when a later session is started and checks the inbox. No claim of continuous background monitoring should be made unless a separate, explicitly configured automation actually provides it.

## Current working branch

For the current hardening mission, work on `research-hardening`. Push every coherent change promptly. Do not merge to `main` until the acceptance criteria in the project context are met and the user authorizes/requests the merge.
