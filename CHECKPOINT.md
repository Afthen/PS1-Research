# Session checkpoint — 2026-12-03

This branch is a recoverable snapshot of the active development state and session handoff. It is not the approved project baseline.

## Repository state at checkpoint creation

- Repository: `Afthen/PS1-Research`
- Baseline: `main`
- Active development branch: `research-hardening`
- Active branch head at snapshot: `692da771933c80c9d0394e5ff5ed9c374fcaded1`
- Active branch head after this session's documentation synchronization: `bd7bc10aa22e247f95dd3bd13b14ffddeb9ea07f`
- Manuscript: `manuscript/revised_proposal.typ`
- Current manuscript source commit: `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`
- Current manuscript blob: `eb83eab5c9f93b866694991ebe5ccc3c73609566`
- Current PDF preview: stale; last successful preview does not include current manuscript.
- Open blockers: issue #15 (facility/access, methods quote, safety and budget fit) and issue #33 (Typst CI runner job-start failure).

## Research contract and non-negotiable constraints

- Paper: Approach A — one traceable, characterized WCO batch.
- Machine: Approach B — adaptable prototype; untested capabilities remain design intent.
- Independent variable: measured WCO temperature immediately upstream of the atomizer.
- Primary outcome: maximum sustained mechanical brake/shaft power over a common predeclared load sweep.
- Secondary outcome: synchronized system-input-to-shaft efficiency.
- Useful output is mechanical shaft load; no electrical generator.
- WCO pre-processing is standardized (settling/separation, filtration, controlled dehydration, homogenization, sealed storage); it is not an independent variable.
- Hard all-in project limit: PHP 40,000. Conservative 2x safety interpretation: complete base-case estimate <= PHP 20,000 and 2x base case <= PHP 40,000.
- Do not compromise pressure-equipment safety, calibration, measurement validity, or institutional approval to meet budget.
- No facility access, equipment condition, legal permit, PME authorization, fabrication, testing, or compliance may be claimed without evidence.
- Rheology decision in issue #32: apparent dynamic viscosity versus shear rate and temperature; temperature-controlled steady-shear controlled-rate rotational rheometry with coaxial-cylinder/cup-and-bob geometry, using ISO 3219-2:2021 and ISO 3219-3:2026 guidance. Provider capability and quotation remain issue #15; density is measured at actual pump-inlet/treatment temperatures as applicable.
- Issue #28 selected descriptive engineering evaluation, not formal H0/H1 inferential significance testing; map shaft power and system-input-to-shaft efficiency over achieved inlet temperature and common brake-load sequence, with independent runs, repeatability, and propagated uncertainty.
- Visual PDF review remains deferred until the researcher declares the manuscript final/locked (issue #22).

## Current CI / local-check facts

- The last successful Typst preview is run 47017090916, source commit `fcff3330e169ed0752bbd3d55959b415745df58e`, artifact `typst-pdfs` (ID `15676521834`); it is stale.
- Current manuscript source is not verified compiled. Do not claim otherwise.
- Latest recorded Typst CI runner failures occur before steps/logs are created; no compiler diagnostic exists.
- A prior local preflight reported exact-blob matching for five notifier/workflow/build-script files, Node syntax checks, 11/11 notifier tests, YAML parsing, and shell syntax. This did not compile Typst.
- The current runtime has Node 22.16.0, npm 10.9.2, Git 2.47.3, but no Typst executable. Shell DNS/network cannot resolve github.com, so a normal private-repository clone or release download is unavailable in this runtime.
- GitHub connector operations remain available; use them to persist safe commits and update this checkpoint after meaningful progress.

## Continuation order

1. Read `README.md`, `PROJECT_CONTEXT.md`, the issue inbox protocol, execution plan, engineering plan, quality audits, cost register, and relevant issue discussions before changing research content.
2. Keep detailed explanations in the relevant document or issue. Keep README a concise dashboard of status, blockers, and links.
3. Edit existing agent-authored issue comments in place rather than append redundant comments. Never edit researcher-authored comments. Keep issue titles for inbox items in the format `[AGENT INBOX] - <topic>`.
4. Resolve issues through engineering judgement where possible; use issues for genuine researcher-only decisions/blockers.
5. Preserve source provenance; do not cite inaccessible catalogue-only or unauthenticated material as verified evidence.
6. Make small, safe commits on `research-hardening`. After each safe commit, advance this checkpoint branch to the corresponding commit (fast-forward only).
7. Run available checks locally where possible. If Typst 0.15.1 cannot be installed, record the exact blocker and never represent static checks as compilation.
8. Update the active README dashboard and this checkpoint only when the status materially changes. Do not merge development into `main` or mark the proposal submission-ready while safety, facility, cost, and approval gates remain open.


## Revalidation during 2026-12-03 continuation

- The checkpoint branch was created from the exact active branch head `692da771933c80c9d0394e5ff5ed9c374fcaded1`. This recovery merge carries forward the three later documentation commits on `research-hardening` while retaining the separate checkpoint history and `CHECKPOINT.md`.
- Re-ran local checks against exact Git-blob-matched repository files using Node 22.16.0, npm 10.9.2, PyYAML 6.0.3, and Bash: both JavaScript syntax checks passed; notifier suite passed 11/11; both workflow YAML files parsed; `bash -n scripts/check-typst.sh` passed.
- Exact local blob matching was confirmed for all five files listed in issue #33: notifier source, notifier tests, both workflow YAML files, and the Typst build script. The individual blob SHAs are preserved in the current agent reply on issue #33.
- Latest inspected Typst run `47024168159` (attempt 2) failed before allocation: job `143973176956` has runner ID 0, no runner name, and zero steps. No compiler diagnostic exists. No Actions jobs were started or rerun during this session.
- Typst 0.15.1 remains unavailable locally: no executable or package cache is present, and shell DNS cannot resolve `github.com`, preventing checkout/release retrieval. Static checks are not a substitute for a Typst compile. No PDF was produced, and the last successful preview remains stale (run `47017090916`, source `fcff3330e169ed0752bbd3d55959b415745df58e`).
- Current manuscript source remains commit `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`, blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`. The active branch head after this session's documentation-only synchronization is `bd7bc10aa22e247f95dd3bd13b14ffddeb9ea07f`. The three commits update canonical context, execution-plan status, and progress log; no manuscript source or executable code changed.
- Issue #33's existing agent-authored comment was updated in place (comment ID `7365549611`) with the local checks and latest runner evidence. Issue #15 remains blocked on researcher/institutional facility confirmation; no inquiry has been sent. Both remain open.
- No PDF visual review was performed; issue #22's explicit manuscript-lock gate remains in force.

## 2026-12-03 — Continuation checkpoint

- Active branch `research-hardening` is now at `4d72d8a0474b80bd65dfe193c9eb8474950a488a`. This commit removes a stale statement that treated steady-state system-input-to-shaft efficiency as awaiting researcher/adviser selection. The engineering plan now identifies it as the current secondary performance-map response, consistent with the shaft-output decision history in issues #13 and #28. Facility-specific implementation is still conditional on measuring all fuel, external electrical auxiliary, and external thermal inputs across the declared boundary.
- A local rerun in this runtime completed the 11-test branch-inactivity suite, Node syntax checks, both workflow YAML parses, and `bash -n scripts/check-typst.sh`. The two manually rehydrated JavaScript files did not reproduce the exact Git blob SHA, so treat this as supplemental only; the earlier exact-blob local verification recorded in `quality/progress-log.md` is the authoritative source-matched check.
- Typst 0.15.1 is still unavailable locally, no cached package/binary exists, and the runtime cannot resolve GitHub for download. No Typst compilation, PDF artifact, or visual review was produced. No GitHub Actions run was started.
- Continue from `research-hardening`; keep `main` unchanged. The open gates remain issue #15 (facility, lab/provider, budget and legal-access verification) and issue #33 (a successful current-source Typst build/artifact/preview). Continue Phase 04 sentence-level claim verification after resolving the repository's source/engineering-document consistency.

## 2026-12-03 — M-163 documentation reconciliation

- Active branch is now `68b55f6f751e860caefd778a6435fd3bf720f740`. The prior metric-note fix was followed by a documentation-only consistency commit updating the canonical context, quality directory map, and progress log. The execution plan and manuscript remain unchanged.
- The engineering plan now describes steady-state system-input-to-shaft efficiency as the current secondary performance-map measure, not an undecided recommendation. The two documentation maps distinguish selected measurement decisions (including the researcher-selected coaxial-cylinder rheology method) from facility-specific implementation and qualified review that remain pending.
- The checkpoint merge preserves both the prior checkpoint history and the active branch lineage. It does not merge development into `main`.


## 2026-12-03 — M-164 efficiency-metric consistency checkpoint

- Active development branch `research-hardening` is now at `6c2bccf30efc947dc4e2b87d488846b5f351ac20`. M-164 removes stale approval language that called steady-state system-input-to-shaft efficiency an agent recommendation and asked for the researcher to confirm metric terminology after issues #13 and #28 had already selected the shaft-output performance-map contract.
- The engineering plan, methodology recommendations, master execution plan, manuscript audit, and progress log now agree: steady-state system-input-to-shaft efficiency is the secondary research outcome and primary system-efficiency measure. Actual startup sequencing, classification of startup-only versus continuing energy inputs, and measurement of every active input remain facility/pilot implementation requirements.
- The manuscript source was not changed; it remains commit `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`, blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`. No Typst compile or PDF was produced, and no GitHub Actions job was dispatched.
- The local checks remain limited as described in issue #33: Node syntax checks, 11/11 notifier tests, workflow YAML parsing, and shell syntax passed; this runtime's two manually rehydrated JavaScript files did not match the recorded blob SHAs, so the new rerun is supplemental rather than exact-source verification.
- Open gates remain issue #15 (facility, equipment, laboratory quotes, cost and professional/regulatory clearance) and issue #33 (current-source Typst compile, artifact upload and preview parity). Keep `main` unchanged and do not perform visual PDF review before issue #22's explicit lock condition.


## 2026-12-03 — M-165 prior-art screen checkpoint

- Active `research-hardening` is now at `5540bafab8daa67df88ed70ea2cf1e9c257ec1df`. Added M-165 for Niederholtmeyer US4392820A (priority 29 December 1980; published 12 July 1983), an earlier used-crankcase-oil boiler/preheater patent. It discloses separate conventional/waste-oil feeds, recovered-heat or electric fuel preheating, temperature sensing/control, filtration, pressure relief/return, and conventional startup/shutdown fuel.
- The patent's fuel is vehicle crankcase/lubricating oil, not WCO. The 180–230 °F embodiment is not a WCO setpoint or safety recommendation. It remains internal prior art only; no manuscript/bibliography/core-RRL changes were made. It does not provide WCO atomizer-inlet-temperature testing, steam-expander shaft measurement, or synchronized fuel-plus-auxiliary efficiency evidence.
- The M-165 updates are in `quality/gap-validation-audit.md`, `quality/source-search-log.md`, `quality/claim-evidence-matrix.md`, `quality/manuscript-audit.md`, `quality/master-execution-plan.md`, `quality/progress-log.md`, and `PROJECT_CONTEXT.md`.
- The current manuscript source is unchanged at commit `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`, blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`. No Typst build or GitHub Actions run was dispatched.
- Open gates remain issue #15 (facility/equipment/laboratory/budget/professional approval) and issue #33 (current-source Typst compile, artifact and preview parity). Keep `main` unchanged; visual review remains blocked until issue #22's explicit lock.


## 2026-12-03 — M-166 local-check dashboard clarification

- Active `research-hardening` is now at `bdf6dc8ffc4331e7bae96507acf08c65f19a530d`. README distinguishes the earlier exact-Git-blob preflight recorded in the progress log from the current-runtime scratch rerun, which passes syntax, 11/11 notifier tests, YAML parsing, and shell syntax but is not exact-source verification because the rehydrated JavaScript files did not reproduce upstream blob SHAs.
- No application source or manuscript changed. Typst 0.15.1 remains unavailable locally; no compile/PDF or GitHub Actions run was produced.


## 2026-12-03 — M-167 Typst CI manual-dispatch recovery path

- Active `research-hardening` is now at `bdd1812c788bd56d47e69b6eed2f7f46fec3cd60`. The workflow correction changes the preview-publication condition so a `workflow_dispatch` run on `research-hardening` publishes `revised_proposal.pdf` to `typst-preview`, just like a normal push.
- The current manuscript remains commit `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`, blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`. Its two M-162 commits contain `[skip ci]`; GitHub's skip instruction suppresses push/pull-request events, not manual dispatch. The Typst workflow exists on default branch `main` with manual dispatch enabled.
- The latest unsuppressed Typst attempt is run `47026752695` on source `0354d9d0b2259b03fead9a2fbacec05e77a178bf`; job `143981443264` failed before runner allocation (runner ID 0, empty runner name, no steps). Separate notifier jobs on Dec 3 at 04:21–04:22 UTC show the same pre-allocation failure. The GitHub Status page currently reports Actions operational; the Dec 2 Webhooks/Actions incident was resolved at 20:51 UTC.
- Exact-source local checks: updated workflow YAML parses and its preview-publication condition includes manual dispatch; `bash -n scripts/check-typst.sh` passes. Both the workflow and script locally re-created for checking match their current GitHub blob SHAs exactly (`d3cbfd93...` and `4d2d7dc4...`). The local environment has no Typst 0.15.1 executable/package cache and cannot resolve GitHub, so no local PDF was compiled.
- No hosted-runner attempt was dispatched because the researcher reported Actions usage at 100%. The connected GitHub integration cannot inspect account billing budgets or administrative Actions settings. The remaining owner-side check is account included-compute/spending budget and repository/org hosted-runner policy; alternatively, a configured self-hosted runner can avoid GitHub-hosted compute usage.
- No current PDF or preview was produced. The last successful preview still points to source `fcff3330e169ed0752bbd3d55959b415745df58e`. Keep issue #33 open until a manual run on `research-hardening` compiles all Typst sources, uploads `typst-pdfs`, and updates `typst-preview` with matching source commit and manuscript blob. Keep `main` unchanged and issue #15 untouched.


## 2026-12-03 — M-168/M-169 Phase 04 accessible-source challenge

- Active `research-hardening` is now at `1813e179f8a931b0e22b872ed8275ca38ee6a642`. The checkpoint merge includes the Phase 04 source-screen and documentation commits without changing `main`.
- Added M-168 for DOI `10.24905/jureng.v17i2.119`: a late-2026 raw-WCO flame study comparing ambient air, water-vapour and naphthalene-vapour supply. The OJS and PDF conflict on author count/volume; the PDF says fuel consumption was not recorded, so its claimed efficiency values are not reconstructable. No useful boiler steam or shaft-expander output is measured.
- Added M-169 for DOI `10.58267/petrogas.v8i2.223`: a late-2026 WCO stove blower-energy study reporting blower electrical power and WCO volume use, but no useful heat load or thermal efficiency. The OJS and PDF disagree on title/byline; fuel-energy estimates use literature density/LHV and the paper documents no repeat count or measurement uncertainty.
- Both sources remain internal-only, not part of the 8-local/7-international core RRL or the 56-entry bibliography. Neither is an exact comparator for controlled raw-WCO atomizer-inlet temperature, a boiler/steam expander, direct torque × speed shaft power, and the full fuel-plus-auxiliary energy boundary. The research gap remains provisional; no first-ever/national-absence claim is permitted because local thesis/full-text leads remain unresolved.
- Updated `quality/gap-validation-audit.md`, `quality/source-search-log.md`, `quality/claim-evidence-matrix.md`, `quality/citation-audit.md`, `quality/rrl-balance-audit.md`, `quality/manuscript-audit.md`, `quality/master-execution-plan.md`, `quality/progress-log.md`, and `PROJECT_CONTEXT.md`. The manuscript source itself was not changed because these two sources do not justify a citation or new core RRL row.
- No Typst build, PDF/visual review, or GitHub Actions run was performed. `main` remains unchanged. Issues #15 and #33 remain untouched/open; issue #22's final-lock gate still controls visual production.


## 2026-12-03 — Phase 05/06 paper-work checkpoint

- Active branch `research-hardening` is now at `02f89bfd4c837387926303ba25bcad0f7d4a2472`; this checkpoint merge includes its full tree and preserves the earlier checkpoint lineage. The approved `main` baseline remains separate.
- Phase 04 is complete as a bounded accessible-source audit: the 8-local/7-international core RRL, 56-entry bibliography and claim–evidence crosswalk are retained; the gap remains provisional and no national-absence/first claim is made. M-168/M-169 remain internal-only due metadata conflicts/evidence limitations.
- Phase 05 received a targeted text-only revision in manuscript commit `da5f71f37476732ee234d1e1d46770be1b419d9a`. The prior-art paragraph was split; the atomizer-inlet measurement point is consistent in the study question/objective/method; the operational definition ties the title's burner-inlet wording to the sensor position; the Chapter III opening and facilities placeholder were tightened. No research scope or safety requirement changed. Coauthor comprehension and approval remain pending.
- Phase 06 register is `quality/adversarial-defense-readiness.md`, containing 27 likely panel questions, defensible answers, and S1/S2 hold requirements. Phase 06 is not passed because actual pressure-equipment design/approval, facility/expander access, complete budget fit, validated fuel delivery, calibrated torque/speed chain and steam-state instrumentation remain unverified.
- Current plan status is in `quality/master-execution-plan.md`; the research dashboard and canonical context are synchronized. `quality/manuscript-audit.md` records M-170. Phase 04 closed; Phase 05 remains open for coauthor review; Phase 06 remains open for external engineering evidence.
- No Typst build, PDF visual review, or GitHub Actions run was performed. Issue #15, issue #33 and issue #22 were not changed. Keep `main` unchanged.


## 2026-12-03 — M-171 calculation review and efficiency-boundary correction

- Active `research-hardening` is now at `88be77be38c5607d49b167e7fe34fa591788d0b8`; this checkpoint merge includes the full active branch tree.
- M-171 corrects the efficiency wording: when external thermal input is zero, auxiliary electrical input remains in the denominator. “WCO-to-shaft” and “mixed-fuel fuel-to-shaft” describe the steady-state fuel mix only. The manuscript and defense register use the clarified wording.
- The Chapter III equations for torque, shaft power, specific WCO consumption, fuel-energy rate, efficiency and supporting steam-side rates were checked for units and their stated assumptions. The as-fired NCV/GCV equations match current CHPQA Guidance Note 29 v3, GN29.12, page 4. This is a text-level audit only; instrument uncertainty, data, and measurement-chain validity remain unverified.
- Current Phase 04 status: bounded accessible-source audit complete; 8 local / 7 international core RRL, 56 bibliography entries with evidence-matrix records, provisional gap; no first-ever/national-absence claim.
- Phase 05: selective clarity edits committed; coauthor comprehension and approval remain pending. Phase 06: 27-question panel-defense register recorded; not passed because pressure-equipment design/approval, facility/expander, complete budget, fuel delivery, torque/speed chain, and steam-state measurement remain S1 gates.
- The manuscript remains uncompiled and unvisually reviewed under the current instruction; Typst work was skipped. Issue #15, issue #33 and issue #22 were not changed. `main` remains unchanged.


## 2026-12-03 — M-174–M-176 continuation / bootstrap handoff

- Canonical active development branch: `research-hardening`, head `cf86fba9060bd5bf4b6e774c5693e08da691cb19`. Do not treat this checkpoint branch's older snapshot tree as canonical; the current working tree is on `research-hardening`. The checkpoint branch has diverged only through its checkpoint-history commits, while the active branch contains the latest project files. No history was rewritten and `main` remains unchanged.
- Current manuscript blob on `research-hardening`: `b3043a102e66ba6248b7019b2292bef76af61d2f`. Manuscript drafting continues normally; no Typst validation, compilation, PDF generation, preview publication, or visual review was attempted, per issue #33 and the issue #22 lock gate.
- Researcher confirms EARIST has no apparatus usable for this study. The EARIST inventory/trainer route is closed and no EARIST equipment may be counted in-kind. External facility/provider outreach and quote collection are deferred until next semester. At restart, approach DOST-ITDI CED first for facility/technical capability, OneLab separately for WCO characterization referral, and DOST-MIRDC for calibration after instrument selection; compare other hosts after the DOST response. Issue #15 remains open; no DOST service, host, or access is assumed.
- Issue #33 was renamed `[DEFERRED] - Typst validation after manuscript completion` and updated with exact restart criteria. The last successful preview remains stale (run `47017090916`); do not present it as current.
- M-174 confirmed the manuscript feedstock-property table now includes density at the actual pump-inlet temperature as well as each treatment temperature when distinct. M-175 reconciled the DOST-first deferral across dashboard, context, execution plan, facility drafts, verification notes, and cost register. M-176 closed the obsolete EARIST inventory workstream in the cost register. Progress records are in `quality/progress-log.md`.
- Continue from the canonical active branch. Next work is non-host-dependent manuscript/evidence/engineering review and Phase 05/06 hardening. Do not claim submission readiness, facility feasibility, design approval, fabrication, testing, or measured performance. Keep `main` unchanged.


## 2026-12-03 — M-177 expander-state clarification and current source pointer

- Canonical `research-hardening` head at this checkpoint: `ccb48299c74b582a2a740922e745023e6b3c137a`.
- Latest manuscript-changing commit: `b5396166648fcdbb6cec49734388e3db11232368`; current manuscript blob: `402daf48f2b028b0c590fd7e479361d54ddac907`.
- M-177 distinguishes the common approved expander-inlet pressure/temperature/quality target (controlled within predeclared tolerances) from steam mass flow (measured as a process response, not presumed constant). The manuscript, methodology recommendations, defense register, audit, master plan, and progress log are aligned. Actual expander map, target tolerances, steam-flow meter, and pilot acceptance criteria remain unverified.
- README and PROJECT_CONTEXT now carry current manuscript provenance and M-177. Issue #33 records the same source/blob and remains deferred until substantive content completion. No Typst compile, PDF generation, CI dispatch, preview publication, or visual review was performed.
- Continue from `research-hardening`; this checkpoint branch is a bootstrap/handoff record, not the canonical working tree. No history rewrite or merge into `main` was performed.


## 2026-12-03 — M-178 acknowledgment provenance and source pointer

- Canonical active branch `research-hardening` head: `62a4972bcc6ce35d2de2ec83e2cbccffdb263d7d`.
- Latest manuscript-changing commit: `2f53c65e40ca10f5b9ae8f8cc3c762bbcc608690`; manuscript blob: `954e70d76cca8b85e3c37b0b4565f52ab3d48768`.
- M-178 removed prospective external partners/laboratory personnel from the acknowledgment until an actual contribution is confirmed. The adviser identity and required institutional wording remain for researcher confirmation.
- Phase 05 status now records M-177 and M-178. Issue #33 contains the current source/head/blob and remains deferred. No Typst validation, compilation, PDF, CI dispatch, preview publication, or visual review was performed.
- Continue from `research-hardening`; `main` remains unchanged.


## 2026-12-03 — Dashboard provenance recheck

- Active `research-hardening` head: `cb9eb514e6c547d631e90ac37c0ea12ccd5f4918`; current manuscript-changing commit: `2f53c65e40ca10f5b9ae8f8cc3c762bbcc608690`; manuscript blob: `954e70d76cca8b85e3c37b0b4565f52ab3d48768`.
- README, issue #33, and this checkpoint now point to the same manuscript source/blob. No Typst validation or PDF was produced; the current preview remains stale by design until the researcher-deferred final validation stage.
