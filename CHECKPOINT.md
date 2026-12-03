# Session checkpoint — 2026-12-03

This branch is a recoverable snapshot of the active development state and session handoff. It is not the approved project baseline.

## Repository state at checkpoint creation

- Repository: `Afthen/PS1-Research`
- Baseline: `main`
- Active development branch: `research-hardening`
- Active branch head at snapshot: `692da771933c80c9d0394e5ff5ed9c374fcaded1`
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
