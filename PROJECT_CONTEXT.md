# Project Context

> **Purpose:** This is the repository's maintained working context for future conversations and agents. It is a reconciled project-state document, **not a verbatim chat transcript and not an append-only history**. The latest explicit researcher decisions and verified repository artifacts take precedence over older discussion.

**Last reconciled:** 2026-12-02  
**Repository:** [Afthen/PS1-Research](https://github.com/Afthen/PS1-Research)  
**Active working branch:** `research-hardening` (created from the merged `main` baseline)  
**Baseline consolidation PR:** [PR #1 — merged](https://github.com/Afthen/PS1-Research/pull/1)  
**PR state at last inspection:** PR #1 merged by squash into `main` on 2026-12-01; `research-hardening` is the current development branch and has no open PR yet.  
**Merged baseline commit:** `55e6ad89fb5f1910f91196f1d268c1bac5e34870`

---

## 1. How to use and maintain this file

This file is the canonical continuity layer for the project.

When a new conversation or work session adds information:

1. Read this file and inspect the relevant repository artifacts before making changes.
2. Compare the new information against the current decisions and evidence.
3. Update affected sections **in place**. Merge new facts, replace superseded decisions, and remove obsolete assumptions.
4. Preserve unresolved questions as unresolved. Do not turn suggestions, estimates, or proposed design features into confirmed facts.
5. Keep this file concise enough to serve as working context. Do not paste raw chat transcripts or append every assistant response.
6. Update the reconciliation date and the short **Latest reconciliation** section below. That section describes only the current reconciliation; it is not a running activity log.
7. Use Git commits and repository diffs as the durable record of what changed between versions of this file.

Older source records named `research/history/model-turn-01.md` through `model-turn-08.md` remain in the repository as imported discussion material. They are historical inputs, not independent current instructions. Their useful decisions and reasoning have been consolidated here. Do not delete those source files unless the user explicitly asks for their removal.

If a future discussion contradicts this document, distinguish a clear new user decision from an assistant suggestion. A clear new user decision supersedes the older state. Otherwise, investigate and record the discrepancy instead of silently choosing one.

---

## 2. Project identity and invariant

### Research invariant

> Convert locally available waste cooking oil into useful steam through an engineered, experimentally evaluated combustion and boiler system.

The project is a mechanical-engineering investigation of an energy-conversion system. Waste cooking oil provides the alternative-fuel and waste-recovery motivation; fuel conditioning, controlled delivery, atomization, combustion, heat transfer, and steam generation form the engineering chain.

### What must remain true

- WCO is the primary fuel.
- The system must produce useful steam.
- The work must contain substantive mechanical-engineering design.
- Performance must be experimentally measurable and reproducible.
- Pressure-equipment and combustion safety are engineering requirements, not afterthoughts.
- The study must distinguish demonstrated performance from design intent and future capability.

### Paper and machine are deliberately different in scope

The agreed split is **Approach A for the research paper and Approach B for the physical machine**.

| Dimension | Research paper — Approach A | Machine — Approach B |
|---|---|---|
| Feedstock | One traceable, characterized commercial WCO source/batch | Design may accommodate a broader range of WCO properties |
| Purpose | A controlled, defensible experiment | An adaptable engineered prototype |
| Evidence | Results from the one defined feedstock and tested conditions | Design provisions plus whatever adaptability is actually tested |
| Permissible claim | Performance under the study's stated conditions | Potential adaptability; do not claim universal compatibility without validation |

The machine may incorporate adjustable fuel preheating, replaceable filtration stages, controllable fuel delivery, and controllable combustion-air supply. These are design capabilities, not proof that every type of WCO has been tested successfully. The paper must not imply multi-feedstock validation when the experiment uses one controlled feedstock.

---

## 3. Current research direction

### Working title

**Design, Fabrication, and Experimental Evaluation of an Integrated Waste Cooking Oil Combustion–Steam Generation System: Effect of Fuel Preheating Temperature**

This is the title currently used in `manuscript/revised_proposal.typ`. It remains subject to adviser approval.

### Central research question

How does the temperature of pretreated WCO immediately before entering the burner affect the operational stability and thermal performance of an integrated small-scale combustion and steam-generation system?

### Experimental factor

- **Sole independent variable:** WCO temperature measured immediately upstream of the burner atomizer.
- **Treatment levels:** Three levels, denoted `T1`, `T2`, and `T3`.
- Do not assign arbitrary numeric setpoints. Establish the feasible range only after feedstock characterization, viscosity–temperature assessment, preliminary operation, and safety review.
- Do not copy temperature values from studies using different fuels, atomizers, engines, or burner configurations.

### Outcomes

**Primary outcomes**
- Steam-generation rate (mass per unit time).
- Overall system energy efficiency.

**Supporting outcomes**
- WCO mass-consumption rate.
- Specific fuel consumption (kg WCO/kg steam).
- Objective combustion-stability indicators.
- Exhaust-gas temperature, measured at a consistent location.

Combustion stability should be recorded using defined observations such as total operating time, uninterrupted operating duration, flameouts, fuel-feed interruptions, and nozzle-clogging events. Avoid relying only on subjective descriptions such as flame colour or visual stability.

### Controlled conditions

Hold these as consistently as the apparatus allows, and record deviations:

- WCO source, batch, preparation, and handling.
- Burner and atomizer configuration.
- WCO mass-flow rate (not merely volumetric flow).
- Combustion-air supply.
- Feedwater inlet temperature and flow/measurement condition.
- Boiler operating condition and pressure setpoint.
- Start-up, stabilization, steady-state measurement interval, and shutdown procedure.

Temperature changes can alter density and viscosity. A fixed volumetric delivery setting does not necessarily maintain the same fuel mass-flow rate. Fuel delivery therefore needs gravimetric measurement or another validated mass-flow method.

---

## 4. Experimental and calculation framework

### Feedstock

Use one traceable commercial food-establishment WCO source for the paper's experiment. Select the supplier only after access, permission, quantity, and traceability are confirmed. Do not assume that Jollibee, KFC, or any other named establishment has agreed to supply oil.

Record source, collection date, original oil type if known, usage/handling history, and batch identity. Standardize settling, filtration, and dehydration. Characterize relevant properties subject to laboratory capability, including density, viscosity, moisture, insoluble solids, heating value (LHV), and flash point where feasible. Filtration alone must not be treated as proof that water or dissolved contaminants have been removed.

### Trial structure

- Conduct preliminary tests to select safe and practical `T1`, `T2`, and `T3`.
- Verify instrument readings and confirm that fuel mass flow and air supply can be held sufficiently constant.
- Conduct at least three **independent** trials per temperature; five is the preferred target if resources allow.
- Randomize treatment order where practical.
- Repeated sensor readings within one run are not independent experimental replicates.

### Measurement and data reduction

- Determine steam production by mass over a defined steady-state interval. A condensate collection method is acceptable only after capture losses and repeatability have been checked.
- Establish the steam thermodynamic state. Do not assume dry saturated steam or quality (x=1) without evidence.
- Determine WCO consumption gravimetrically, accounting for return flow, leakage, and fuel inventory outside the weighed supply where applicable.
- Use accepted steam tables or an accepted water/steam formulation for enthalpy values.

Core relationships in the current manuscript:

```text
Steam-generation rate:
m_dot_s = m_s / t

WCO mass-consumption rate:
m_dot_f = (m_f,initial - m_f,final) / t

Specific fuel consumption:
SFC = m_dot_f / m_dot_s

Useful steam-energy rate:
Q_dot_s = m_dot_s (h_s - h_fw)

Overall system energy efficiency:
eta_system = Q_dot_s / (m_dot_f * LHV_WCO + E_dot_aux) * 100%
```

All energy-rate terms must use compatible units. Include external auxiliary electricity for equipment inside the chosen system boundary, such as the preheater, blower, and fuel pump. If recovered combustion heat is used for preheating, define the boundary so recovered heat is not double-counted.

### Statistical treatment

Summarize each treatment using mean and sample standard deviation. A one-way ANOVA may be considered for each primary response if independent-trial data and its assumptions support it. Welch's ANOVA or a non-parametric alternative may be appropriate if assumptions are not reasonably supported. Use an appropriate post-hoc method only when justified. Account for testing two primary outcomes, for example with a Holm adjustment. If only three independent trials per level are feasible, state the resulting limitations and treat conclusions cautiously. Final sample-size justification and statistical choices still require adviser/statistical consultation informed by preliminary variability.

---

## 5. Research gap and claim boundaries

The broad idea of burning WCO, preheating it to reduce viscosity, atomizing it, and integrating waste-oil combustion with steam-generation equipment is **not by itself a defensible novelty claim**. Related prior work already exists.

Discussion and manuscript material have identified, among others:

- Susilawati et al. (2020): WCO use in a simple stove.
- Zhao et al. (2020): direct combustion of waste oils in a domestic stove with performance/emissions analysis.
- Anufriev et al. (2021): diesel and waste-oil combustion in a steam burner.
- Gad et al. (2021): diesel/waste-cooking-oil blends and spray/combustion characteristics in an industrial boiler.
- Anufriev et al. (2022): waste-oil combustion with a steam burner and low-power boiler.
- Lapirattanakun and Charoensuk (2017): porous-media burner using waste vegetable oil.
- Ho et al. (2024): air-assisted atomization of WCO and a fuel-spray heating funnel.
- Additional 2026 waste-oil / sludge-palm-oil studies noted in the discussion and manuscript reference list.

These are leads and comparisons, not a substitute for checking the actual papers and their exact methods. The Philippine literature search is not exhaustive. Verify each source, publication details, and the specific claims attributed to it before final submission.

**Provisional contribution to substantiate:** controlled experimental evaluation of how burner-inlet WCO preheating temperature affects operational stability and useful steam-generation performance in this particular small-scale integrated system, using a characterized local commercial WCO feedstock.

Do not claim that no similar system exists until a comprehensive literature review supports that statement.

### Explicit exclusions from the current study

- No steam turbine, steam engine, or mechanical-power-generation stage. Steam is the final useful output.
- No multi-feedstock comparison as an experimental factor.
- No fuel-air-ratio study as an independent factor; hold air supply consistently.
- No unsupported claims of toxic-emission reduction, complete combustion, or regulatory emissions compliance. Such claims require appropriate calibrated gas analysis and a defined protocol.
- No commercial-boiler comparison unless a valid comparative design is added.
- No assertion that the apparatus has been fabricated, tested, certified, or proven safe before that work is actually completed.

---

## 6. Safety and engineering constraints

The proposed system involves combustion and pressurized steam. The pressure-containing equipment must be designed, fabricated, inspected, commissioned, and tested with qualified engineering oversight and in accordance with the applicable codes and legal requirements determined for the actual project.

Before fabrication/operation, establish the design and operating pressures, capacity, materials, vessel calculations, joints, heat input, water-level controls, pressure relief, instrumentation, inspection and pressure-test requirements, operating procedure, and emergency controls. A homemade welded tank or an informal leak check is not evidence of boiler safety.

Testing must not proceed with missing, bypassed, or unverified safety devices. No code-compliance or safety-certification claim may be made without the required documented review and approvals.

---

## 7. Manuscript, formatting, and Typst workflow

### User-specified manuscript format

- Paper: A4.
- Margins: 2 cm on all sides.
- Typeface: **Arial Narrow**.
- Size: **12 pt throughout**.
- Line spacing: single.
- Paragraph alignment: justified.
- Base word-space width: equal to the measured height of the capital letter `I` at the specified font and size. This is a glyph-height requirement, not “200% word spacing.”

Justification may expand spaces to fill a line. Any implementation must distinguish the requested base inter-word spacing from additional spacing introduced by full justification. Measure the actual capital-I glyph in the final font/style; do not approximate it as a percentage of a normal space.

### Current implementation status

The current manuscript source has A4 paper, 20 mm margins, and justified paragraphs. However, at the last source inspection it still contained:

- `Libertinus Serif`, 11 pt as the global text style.
- `spacing: 200%` for word spacing.
- `leading: 0em` for paragraph leading.

Therefore the exact Arial Narrow/12 pt/capital-I-height specification is **not yet implemented**. Do not describe the PDF as meeting all user formatting requirements until the source and rendered PDF confirm it.

### Uploaded Arial Narrow archive assessment (2026-12-02)

The user uploaded `arial-narrow.zip`. It contains `Arial Narrow/Arial Narrow.ttf` and a generic download-site `readme.html`.

Font metadata inspection found:
- Family: Arial Narrow (also registered with typographic family Arial / subfamily Narrow).
- Face in the file: **Bold**, full name “Arial Narrow Bold” — not the regular face.
- OpenType `OS/2.fsType = 8`, indicating restricted-license embedding.
- The archive does not establish a Microsoft distribution licence or permission to redistribute/embed the font in the repository/CI.

**Decision:** do not commit this font asset, redistribute it, or embed it in the generated PDF. Obtain a properly licensed, embeddable font file/route for Arial Narrow before implementing it in CI. The Microsoft font-list page identifies the family but does not itself provide the font file. Do not substitute a visually similar condensed font without the user's approval.

### Typst build

- Manuscript: `manuscript/revised_proposal.typ`
- Workflow: `.github/workflows/typst.yml`
- Check script: `scripts/check-typst.sh`
- CI pins Typst compiler version `0.15.1`.
- Workflow compiles every `.typ` source and uploads generated PDFs as the `typst-pdfs` artifact for 14 days.
- Build script writes to `${RUNNER_TEMP}/ps1-research-typst` by default.

After any manuscript or formatting change:
1. Compile with the pinned Typst version.
2. Inspect compiler diagnostics and confirm the artifact is generated.
3. Download the artifact from the newest successful run.
4. Render and visually inspect the actual PDF pages, including cover, section transitions, tables, equations, references, and page breaks.
5. Do not claim visual verification unless the generated pages were actually inspected.

The latest inspected successful Typst CI run on `main` is [run 46717021298](https://github.com/Afthen/PS1-Research/actions/runs/46717021298) for commit `55e6ad89fb5f1910f91196f1d268c1bac5e34870`. It compiled the 26-page proposal PDF with Typst 0.15.1. Compilation success does not establish formatting compliance or technical correctness.

---

## 8. Current repository artifacts

| Path | Role / authority |
|---|---|
| `README.md` | Repository entry point, status, and navigation |
| `PROJECT_CONTEXT.md` | Canonical reconciled project context |
| `manuscript/revised_proposal.typ` | Current revised Chapters I–III proposal; primary manuscript source |
| `research/source-material/original-draft.pdf` | Original supplied PDF retained as primary historical source |
| `research/source-material/original-draft-transcription.md` | Text conversion of the original draft; contains source-conversion limitations |
| `research/history/model-turn-01.md` … `model-turn-08.md` | Historical discussion inputs, preserved for provenance; not current instructions |
| `quality/citation-audit.md` | Source-existence and bibliographic metadata audit |
| `quality/manuscript-audit.md` | Initial manuscript, formatting, and adversarial findings |
| `quality/claim-evidence-matrix.md` | Claim-level boundaries and limitations for cited studies |
| `quality/unverified-literature-leads.md` | Unauthenticated research leads requiring primary-source verification |
| `quality/methodology-recommendations.md` | Candidate measurement, control, and analysis methods; not yet approved by the researchers or adviser |
| `.github/workflows/typst.yml` | Typst CI workflow |
| `scripts/check-typst.sh` | Compiles every tracked Typst source |

Generated PDFs are CI artifacts rather than committed source files. The original draft and historical discussion files are retained in their dedicated locations; no research history has been discarded.

The revised manuscript remains a working proposal. Its unresolved researcher-verification items are not evidence of completed fabrication, testing, code review, or safety approval.

---
 
## 9. Unresolved decisions and next actions

These remain open until confirmed by the researchers, adviser, qualified engineer, or available facilities:

- [ ] Adviser approval of the revised research direction, title, and experimental factor.
- [ ] Confirmed fabrication/testing facility and site constraints.
- [ ] One WCO supplier, permission, adequate quantity, collection traceability, and batch plan.
- [ ] Laboratory access and final list of fuel characterization tests.
- [ ] Numeric treatment temperatures based on measured properties and preliminary safe operation.
- [ ] Demonstrated ability to hold and measure fuel mass-flow rate across temperature treatments.
- [ ] Validated steam mass measurement method and steam-quality/superheat determination.
- [ ] Qualified-engineer determination of applicable pressure-equipment rules, design, fabrication, inspection, testing, and safety devices.
- [ ] Final instrument selection, calibration/verification, measurement uncertainty, and data-acquisition plan.
- [ ] Feasible independent trial count, randomization/blocking, power/sample-size rationale, and final statistical plan.
- [ ] Decision on whether emissions measurement is feasible; otherwise retain the current no-emissions-claim boundary.
- [ ] Exhaustive Philippine and international literature search, novelty validation, and source-by-source reference checking.
- [ ] Confirmation of institutional manuscript template and final front matter/acknowledgment details.
- [ ] Properly licensed and embeddable Arial Narrow regular/bold/italic faces, or an explicit user-approved alternative.
- [ ] Implement and verify 12 pt Arial Narrow, single spacing, justified text, and capital-I-height base word spacing.
- [ ] Remove researcher-verification notes from the submission copy only after each item is resolved and the manuscript is updated.

---

## 10. Latest reconciliation

As of 2026-12-02, the revised integrated WCO combustion–steam proposal and repository housekeeping have been squash-merged into `main` in commit `55e6ad89fb5f1910f91196f1d268c1bac5e34870` (PR #1). The paper/machine split (Approach A / Approach B), one controlled WCO feedstock, one independent variable (burner-inlet preheating temperature), steam as the final useful output, and explicit safety/claim limits remain the governing decisions. The merged proposal is a working Chapters I–III draft, not final acceptance.

The uploaded font archive was inspected but rejected for repository/CI use because it contains only the Bold face and carries a restricted embedding flag. The manuscript formatting requirement is therefore still pending a licensed font solution. The generated PDF was visually inspected: it is A4 and has no obvious clipping in the sampled pages, but the current source still uses Libertinus Serif 11 pt, 200% word spacing, 9 pt references, and smaller headers/footers. It does not meet the stated Arial Narrow 12 pt throughout requirement. The cover page spacing and author-name layout also need refinement.

This document now consolidates the eight archived `model-turn-*.md` source files, the original draft transcription and PDF, the merged `main` baseline, the current manuscript and PR state, the latest formatting/font decisions, and the candidate methodology recommendations. The literature set now includes Philippine pressurized-WCO-stove precedents by Namoco et al. (2017) and the ISAT U 2024 BSME thesis catalogue record; WCO/steam-assisted combustion by Nur Ichsan (2023); waste-oil/steam-assisted combustion by Yulianto (2022) and the apparently related Wibowo et al. (2023) project; and other comparators by Wirawan et al. (2017), Sudarno et al. (2024, 2025), Asmoro et al. (2025), Irawan et al. (2025, 2026), Chamidy et al. (2025), Fernanda et al. (2026), and Simpao et al. (2026). The USM micro-steam-generator thesis lead remains unauthenticated. The possible USM thesis remains unauthenticated. A first citation audit verified the listed publications and identified a wrong author attribution for Gad et al. (2021); the manuscript has been corrected to Ahmed Mahfouz. The Pugazhvadivu and Jeyachandran (2005) DOI already in the manuscript was rechecked and is correct. APA 7 in-text citations for works with three or more authors have also been normalized to et al. The literature audit now tracks seven close comparators: Wirawan et al. (2017), Sudarno et al. (2024, 2025), Asmoro et al. (2025), Irawan et al. (2026), Fernanda et al. (2026), and Simpao et al. (2026). The current gap is narrowly defined around pressurized useful-steam output, burner-inlet temperature as the sole factor, controlled fuel mass-flow, and full auxiliary-energy accounting; it remains provisional pending a broader search. The latest manuscript revision adds a candidate continuous mass-flow control architecture, replaces arbitrary 3–5 replicate targets with a pilot-based power-analysis requirement, adds a JCGM uncertainty framework, distinguishes HHV measurement from LHV derivation, defines independent trials, and requires a water/steam mass-balance check. A possible University of Southern Mindanao micro-steam-generator thesis remains an unauthenticated local-literature lead and must be verified before the novelty claim is accepted. The citation register contains 28 references; the Gad et al. author attribution is corrected, and the Pugazhvadivu and Jeyachandran DOI was verified as correct. Future sessions should reconcile new discussion into these sections instead of appending raw conversation text.
