# Project Context

> **Purpose:** This is the repository's maintained working context for future conversations and agents. It is a reconciled project-state document, **not a verbatim chat transcript and not an append-only history**. The latest explicit researcher decisions and verified repository artifacts take precedence over older discussion.

**Last reconciled:** 2026-12-02 (evening session)  
**Repository:** [Afthen/PS1-Research](https://github.com/Afthen/PS1-Research)  
**Active working branch:** `research-hardening` (created from the merged `main` baseline)  
**Baseline consolidation PR:** [PR #1 — merged](https://github.com/Afthen/PS1-Research/pull/1)  
**PR state at last inspection:** PR #1 merged by squash into `main` on 2026-12-01; `research-hardening` is the current development branch and has no open PR yet.  
**Merged baseline commit:** `55e6ad89fb5f1910f91196f1d268c1bac5e34870`

---

## 1. How to use and maintain this file

This file is the canonical continuity layer for the project. The complete phase hierarchy and measurable exit criteria are maintained in [`quality/master-execution-plan.md`](quality/master-execution-plan.md); use this file for current project facts and decisions, and the plan for execution structure.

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

> Convert locally available waste cooking oil into useful mechanical shaft work through an engineered, experimentally evaluated combustion, boiler, and steam-expander system.

The project is a mechanical-engineering investigation of an energy-conversion system. Waste cooking oil provides the alternative-fuel and waste-recovery motivation; fuel conditioning, controlled delivery, atomization, combustion, heat transfer, and steam generation form the engineering chain.

### What must remain true

- WCO is the primary fuel.
- The system must convert WCO heat into measurable mechanical shaft work through a steam expander/engine.
- Steam is the working fluid/intermediate energy carrier, not the final product; no electrical generator is included.
- The work must contain substantive mechanical-engineering design of the fuel system, burner/boiler integration, steam expander/load, and measurement arrangement.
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

**Design, Fabrication, and Experimental Evaluation of an Integrated Waste Cooking Oil-Fired Steam-to-Shaft Power System: Effect of Fuel Preheating Temperature**

This is the proposed working title for the revised scope; the manuscript has not yet been edited to reflect the approved shaft-output direction. It remains subject to adviser approval.

### Central research question

How does the temperature of pretreated WCO immediately upstream of the burner atomizer affect brake shaft power and steady-state system fuel-to-shaft efficiency of an integrated WCO-fired boiler/steam-expander system under a defined mechanical load and controlled fuel mass flow?

### Experimental factor

- **Sole independent variable:** WCO temperature measured immediately upstream of the burner atomizer.
- **Treatment levels:** Three levels, denoted `T1`, `T2`, and `T3`.
- Do not assign arbitrary numeric setpoints. Establish the feasible range only after feedstock characterization, viscosity–temperature assessment, preliminary operation, and safety review.
- Do not copy temperature values from studies using different fuels, atomizers, engines, or burner configurations.

### Outcomes

**Primary outcomes**
- Brake/shaft power delivered by the steam expander under a defined mechanical load.
- Overall fuel-to-shaft system efficiency, including external auxiliary electrical input.

**Supporting outcomes**
- Steam-generation/consumption rate and measured steam pressure, temperature, and state.
- Shaft torque and rotational speed (the measured quantities used to calculate brake power).
- WCO mass-consumption rate and specific fuel consumption (kg WCO/kWh shaft output).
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
- Boiler/steam-expander operating condition and pressure setpoint.
- Mechanical brake/dynamometer load setting, selected during preliminary tests and held consistently across fuel-temperature treatments.
- Start-up, stabilization, steady-state measurement interval, and shutdown procedure.

Temperature changes can alter density and viscosity. A fixed volumetric delivery setting does not necessarily maintain the same fuel mass-flow rate. Fuel delivery therefore needs gravimetric measurement or another validated mass-flow method.

---

## 4. Experimental and calculation framework

### Feedstock

Use one traceable commercial food-establishment WCO source for the paper's experiment. Select the supplier only after access, permission, quantity, and traceability are confirmed. Do not assume that Jollibee, KFC, or any other named establishment has agreed to supply oil.

Record source, collection date, original oil type if known, usage/handling history, and batch identity. Apply one standardized feedstock-preparation protocol to the entire experimental batch: controlled settling/gravity separation, decanting, coarse filtration, fine filtration selected from pump/nozzle requirements, controlled dehydration with safe vapor handling, homogenization, and sealed compatible storage. Record raw and conditioned batch mass, moisture, insoluble solids, and mass yield. Characterize relevant properties subject to laboratory capability, including density, viscosity over the actual operating-temperature range, moisture, insoluble solids, acid value, gross heating value (HHV), derived lower heating value (LHV), and flash point. Apply the identical preparation protocol to all trials; pre-processing is a controlled constant, not a second independent variable. Full oil distillation/refining is not included by default because the study is direct combustion, not biodiesel production; add targeted treatment only if a measured contaminant or pilot failure justifies it. An oxygen-bomb calorimeter ordinarily determines HHV; LHV must be derived using measured hydrogen content and moisture or another justified, laboratory-validated method. Do not label HHV as LHV. Filtration alone must not be treated as proof that water or dissolved contaminants have been removed.

### Trial structure

- Conduct preliminary tests to select safe and practical `T1`, `T2`, and `T3`.
- Verify instrument readings and confirm that fuel mass flow and air supply can be held sufficiently constant.
- Compute brake power and fuel-to-shaft efficiency for each independent run from measured quantities; propagate instrument uncertainty and summarize independent-run repeatability. Formal inference/sample-size power analysis is optional only if the final question requires population-level claims and the design supports it; no default ANOVA, Bonferroni, or fixed sample-size prescription.
- A three-to-five-run-per-level range is for preliminary shakedown only; it is not presumed statistically powered. If resource limits force a small final sample, classify the study as exploratory and report effect sizes and confidence intervals without treating nonsignificance as proof of no effect.
- Define an independent trial as a separate startup–steady-state–shutdown cycle after the apparatus returns to documented starting conditions. Randomize treatment order and block by day or WCO batch where material.
- Repeated sensor readings within one run are not independent experimental replicates.

### Measurement and data reduction

- Determine steam production by mass over a defined steady-state interval. Condensate mass may represent steam mass only after capture completeness and repeatability have been validated.
- Close a water/steam mass balance for each run, accounting for feedwater, recovered condensate, blowdown, venting/relief discharge, leakage, and change in boiler inventory. Flag runs with unquantified losses.
- Establish the steam thermodynamic state. Do not assume dry saturated steam or quality (x=1) without evidence.
- Determine WCO consumption gravimetrically using a candidate variable-speed positive-displacement pump with load-cell feedback; independently verify mass-flow across treatment temperatures and operating pressure.
- Measure real auxiliary electrical energy using a suitable true-power analyzer, including the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition system, controls, and other loads inside the declared boundary. Do not use nameplate ratings as measured energy.
- Use accepted steam tables or an accepted water/steam formulation for enthalpy values.

Core relationships for the revised candidate system:

```text
Steam-generation/consumption rate:
m_dot_s = m_s / t

WCO mass-consumption rate:
m_dot_f = (m_f,initial - m_f,final) / t

Brake/shaft power:
P_shaft = 2*pi*N*T / 60
where N is shaft speed in rpm and T is measured torque in N·m

Specific fuel consumption:
SFC = m_dot_f / P_shaft
(use a consistent energy or power basis, e.g. kg/kWh)

Steam-energy rate (supporting subsystem measurement):
Q_dot_s = m_dot_s (h_s - h_fw)

Overall fuel-to-shaft system efficiency:
eta_shaft,system = P_shaft / (m_dot_f * LHV_WCO + E_dot_aux) * 100%
```

All energy-rate terms must use compatible units. Include measured external auxiliary electricity for all equipment inside the chosen system boundary. If recovered combustion heat is used for preheating, define the boundary so recovered heat is not double-counted.

### Statistical treatment

Calculate the primary outcomes for each independent run, then report individual values, descriptive repeatability (mean, standard deviation/range), and propagated measurement uncertainty. Plot outcomes against actual measured WCO inlet temperature and report absolute/percentage changes with uncertainty. Formal inference (regression or group comparison) is conditional, not mandatory: use it only if the final question requires population-level generalization and the number/design of independent runs support it. Do not prescribe ANOVA, multiplicity correction, or a generic power-analysis sample size before pilot data and the final design exist. If the run count is small, present an engineering characterization with explicit limitations rather than a p-value-driven conclusion.

---

## 5. Research gap and claim boundaries

The broad idea of burning WCO, preheating it to reduce viscosity, atomizing it, and integrating waste-oil combustion with steam-generation equipment is **not by itself a defensible novelty claim**. Related prior work already exists.

The expanded search confirms that the broad ideas of WCO combustion, WCO preheating, pressurized WCO stoves, waste-oil/steam-assisted combustion, and integrated boiler/burner systems are not new in isolation. The current source set includes:

- **Philippine WCO-stove precedents:** Namoco et al. (2017) modified a pressurized kerosene stove for restaurant-derived WCO; the 2024 ISAT U library catalogue records a BSME thesis titled *Pressurized Used Cooking Oil Stove* (Gaitan et al., 2024), but its full text is not yet available.
- **WCO preheating/burner studies:** Hernady et al. (2019) used direct and burner-heat preheating modes; Wirawan et al. (2017) examined WCO preheating and atomization; Pratama et al. (2025) varied burner air-hole geometry; Wibowo (2025) and Marwanto (2025) describe a UNTAG Cirebon WCO-preheater thesis cluster whose full texts and project relationship require review.
- **Steam-assisted waste-oil/WCO combustion:** Yulianto (2022) and the apparently related Wibowo et al. (2023) project used water steam to intensify a used-lubricating-oil flame; Nur Ichsan (2023) tested WCO and used oil with water-vapor assistance; Irawan et al. (2025) and Chamidy et al. (2025) also used steam as combustion assistance rather than a separately delivered product.
- **Other WCO/steam comparators:** Sudarno et al. (2025) measured WCO-stove steam production using a water-boiling-test vessel; Irawan et al. (2026) used WCO in a steam-pressurized incinerator burner; Fernanda et al. (2026) integrated a steam boiler with a waste-oil stove to generate combustion airflow; Asmoro et al. (2025) (international core RRL) measured WCO-stove electrical consumption separately from thermal efficiency and supports auxiliary-inclusive energy accounting; Simpao et al. (2026) studied WCO/waste-oil blends in a Philippine stove.
- **Adjacent waste-oil systems:** Sudarno et al. (2024), Anufriev et al. (2021, 2022), Gad et al. (2021), and other cited works provide burner, atomization, steam-burner, or boiler context.

The defensible contribution is therefore not “first WCO burner,” “first preheated WCO stove,” “first WCO steam generator,” or “first mini steam power plant.” The researcher has now selected a mechanical shaft load as the useful end-use and excluded a generator. The revised provisional contribution is a controlled evaluation of how **measured burner-inlet WCO temperature** affects **brake/shaft power and steady-state system fuel-to-shaft efficiency** at a defined mechanical load, while holding WCO mass flow and combustion-air conditions controlled and including every fuel and active external auxiliary electrical input in the same synchronized boundary. Label the efficiency WCO-to-shaft only if WCO is the sole steady-state fuel; otherwise include co-fuel energy and label the result mixed-fuel fuel-to-shaft efficiency. A 2015 Polsri thesis already reports a kerosene/WCO-blend mini steam power plant; the candidate gap must therefore be narrower than the general WCO/steam-power concept. This exact combination remains provisional because several closest local records are not fully accessible: ISAT U Gaitan et al. (2024) is catalogue-only; the UNTAG Cirebon Wibowo/Marwanto/Purnomo cluster is abstract/index-only with possible shared project lineage; Nur Ichsan (2023) has restricted Chapters IV–V; and the USM micro-steam-generator lead could not be authenticated and is excluded from technical claims. Do not treat these access limitations as evidence of absence or require researcher outreach where it is not possible. Yulianto (2022) and Wibowo et al. (2023) appear to be one project lineage and must not be counted as independent studies without confirmation.

The current manuscript bibliography contains 38 entries; source existence is not the same as full claim verification. Several records are abstracts, catalogue entries, or theses with restricted chapters. The claim-evidence matrix and citation audit identify these limitations; the remaining source-by-source claim audit is still open.

### Explicit exclusions from the current study

- No electrical generator or grid-connected power-generation stage. The useful output is mechanical shaft power from a small steam expander/engine driving a measured brake/dynamometer load. The exact expander type remains to be selected after feasibility and prior-art review.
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

The current manuscript source has A4 paper, 20 mm margins, and justified paragraphs. Body text, headings, tables, captions, references, running headers, and footers now use 12 pt Libertinus Serif. Heading hierarchy is expressed through bold/italic weight and paragraph structure rather than larger point sizes.

The main equation font is explicitly set to New Computer Modern Math at 12.056 pt to match the visible lowercase x-height of 12 pt Libertinus Serif. The measured glyph bounds are 433/1000 em for Libertinus Serif and 431/1000 em for New Computer Modern Math; the scale is therefore 12 × 433/431 = 12.0557 pt. This is a visual-height match, not a claim that the math font's nominal point size is exactly 12.000 pt. Subscripts and nested subscripts retain normal mathematical script sizing.

Fractions are forced to display style with math.display; the two calorimeter quality fractions that were embedded in prose have been moved into centered display equations so their full height does not disrupt paragraph line spacing. The current build and representative equation pages have been visually checked; see the 2026-12-02 typography update below.

The exact Arial Narrow/capital-I-height specification is **still not implemented**. The source still uses spacing: 200%, which doubles normal word-space width rather than setting it to capital-I height. Do not describe the PDF as meeting all institutional typography requirements until the licensed Arial Narrow route and word-spacing requirement are resolved.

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

The latest inspected successful Typst CI run on `research-hardening` is [run 46722204542](https://github.com/Afthen/PS1-Research/actions/runs/46722204542) for manuscript commit `4f80ad5507668f441cece8d5ffed501c65856734`. It compiled a 31-page A4 proposal PDF with Typst 0.15.1. The rendered text was extracted for a prose-only review, and sampled pages were inspected. Compilation success does not establish formatting compliance or technical correctness.

---

## 8. Current repository artifacts

| Path | Role / authority |
|---|---|
| `README.md` | Repository entry point, status, and navigation |
| `PROJECT_CONTEXT.md` | Canonical reconciled project context |
| `quality/master-execution-plan.md` | Durable hierarchical execution plan, phase status, and acceptance criteria |
| `manuscript/revised_proposal.typ` | Current revised Chapters I–III proposal; primary manuscript source |
| `research/source-material/original-draft.pdf` | Original supplied PDF retained as primary historical source |
| `research/source-material/original-draft-transcription.md` | Text conversion of the original draft; contains source-conversion limitations |
| `research/history/model-turn-01.md` … `model-turn-08.md` | Historical discussion inputs, preserved for provenance; not current instructions |
| `quality/citation-audit.md` | Source-existence and bibliographic metadata audit |
| `quality/manuscript-audit.md` | Manuscript, formatting, and adversarial findings |
| `quality/claim-evidence-matrix.md` | Claim-level boundaries and limitations for cited studies |
| `quality/unverified-literature-leads.md` | Unauthenticated research leads requiring primary-source verification |
| `quality/methodology-recommendations.md` | Candidate measurement, control, and analysis methods; not yet approved by the researchers or adviser |
| `quality/authorship-audit.md` | Text-only prose-quality and authorship-provenance review; not an AI-detector score |
| `.github/workflows/typst.yml` | Typst CI workflow |
| `scripts/check-typst.sh` | Compiles every tracked Typst source |

Generated PDFs are CI artifacts rather than committed source files. The original draft and historical discussion files are retained in their dedicated locations; no research history has been discarded.

The revised manuscript remains a working proposal. Its unresolved researcher-verification items are not evidence of completed fabrication, testing, code review, or safety approval.

---
 
## 9. Unresolved decisions and next actions

These remain open until confirmed by the researchers, adviser, qualified engineer, or available facilities:

- [ ] Adviser approval of the revised research direction, title, and experimental factor.
- [ ] Verify the actual safe expander/boiler/brake/instrument inventory and derive the maximum sustained shaft-power operating point that fits the 2× budget rule (issue #16); confirm whether the conservative ≤₱20,000 base-case interpretation is correct.
- [ ] Confirmed fabrication/testing facility and site constraints.
- [ ] EARIST ME laboratory/workshop inventory: confirm each required instrument/facility's presence, condition, calibration status, operating limits, booking rules, and permission for this project.
- [ ] Replace the partial PHP research-cost allowance with a complete, quote-backed budget after the apparatus and EARIST resource gaps are known.
- [ ] One WCO supplier, permission, adequate quantity, collection traceability, and batch plan.
- [ ] Laboratory access and final list of fuel characterization tests.
- [ ] Numeric treatment temperatures based on measured properties and preliminary safe operation.
- [ ] Demonstrated ability to hold and measure fuel mass-flow rate across temperature treatments.
- [ ] Validated steam mass measurement method and steam-quality/superheat determination.
- [ ] Qualified-engineer determination of applicable pressure-equipment rules, design, fabrication, inspection, testing, and safety devices.
- [ ] Final instrument selection, calibration/verification, measurement uncertainty, and data-acquisition plan.
- [ ] Feasible independent trial count, randomization/blocking, measurement-uncertainty budget, and computation-first data-reporting plan; formal inference only if justified by the final research question.
- [ ] Decision on whether emissions measurement is feasible; otherwise retain the current no-emissions-claim boundary.
- [ ] Exhaustive Philippine and international literature search, novelty validation, and source-by-source reference checking.
- [ ] Confirmation of institutional manuscript template and final front matter/acknowledgment details.
- [ ] Properly licensed and embeddable Arial Narrow regular/bold/italic faces, or an explicit user-approved alternative.
- [ ] Implement and verify 12 pt Arial Narrow, single spacing, justified text, and capital-I-height base word spacing.
- [ ] Remove researcher-verification notes from the submission copy only after each item is resolved and the manuscript is updated.

---

**2026-12-02 — HHV-to-LHV method clarification:** UK CHPQA Guidance Note 29 v3 (2026), GN29.12, provides a candidate basis-explicit NCV/LHV conversion for alternative solid/liquid fuels using measured dry-basis hydrogen and as-received moisture; if the laboratory reports hydrogen on an as-received basis, convert it to dry basis using moisture, and if it reports dry-ash-free hydrogen/heating value, measured ash is needed for conversion to dry basis; measured ash is additionally required if the laboratory reports a dry-ash-free value. GN29.13 uses as-fired GCV for CHPQA accounting, while this study's proposed NCV/LHV convention must be stated separately. The equation and basis conversions are recorded in `engineering/shaft-power-measurement-plan.md` and `quality/methodology-recommendations.md`; this is not a WCO-specific test standard, and the testing laboratory must confirm raw-WCO method suitability and report the exact calorimetry/elemental/moisture/ash-if-needed bases. No manuscript or bibliography change has been made.

**2026-12-02 — Efficiency-boundary recommendation:** The current efficiency plan now recommends, pending researcher/adviser confirmation, using steady-state system fuel-to-shaft efficiency as the primary outcome. The preferred window begins only after startup/pilot fuel is shut off and predeclared WCO-only steady state is reached; label the result WCO-to-shaft only if WCO is the sole steady-state fuel. If pilot/co-fuel continues, include its energy rate, hold its rate/composition fixed, and label the result mixed-fuel fuel-to-shaft efficiency. Startup/pilot fuel and startup-only electrical energy are recorded separately and excluded from the steady-state denominator only if they end before the window; any input continuing during steady state is included. A start-to-stop cycle efficiency requires complete-cycle fuel and auxiliary-energy accounting. This recommendation is not an approved researcher decision, and the manuscript remains unchanged until the Phase 03/04 gates pass.

## 10. Latest reconciliation

As of the evening of 2 December 2026, repository housekeeping and the initial proposal baseline are consolidated into `main` through PR #1, while expanded research, methodology, and manuscript hardening remain on the unmerged `research-hardening` branch. The current manuscript is a working Chapters I–III proposal, not a final or defense-ready submission. The researcher has confirmed mechanical shaft power under a brake/dynamometer load and excluded a generator (issue #13); the manuscript still describes steam as the final useful output; per the researcher's clarification in issue #25, update its information content incrementally as scope decisions, source claims, and methods are verified, while keeping unverified apparatus/lab/adviser details provisional. The final coherence review follows the Phase 04 gap and Phase 03 feasibility gates; visual/layout checks remain locked until explicit final approval. The README links the master execution plan and summarizes all phase states; Phase 04 evidence/gap verification is the active research priority, while Phase 03 remains blocked by unverified facility/apparatus access (issue #15).

**Current verification updates (2 December 2026):** M-01's candidate fuel-flow architecture is now specified as a variable-speed positive-displacement pump with an isolated gravimetric weigh tank, filtered mass-slope feedback, no unaccounted return flow, and independent timed gravimetric verification at or near the burner inlet; hardware selection and hot-WCO/pressure validation remain open. M-98 now has a documented candidate basis-explicit HHV-to-NCV/LHV conversion from UK CHPQA Guidance Note 29 v3 (2026), but the laboratory must still confirm raw-WCO method suitability and the exact calorimetry/hydrogen/moisture bases. M-99 has an agent-recommended primary metric of steady-state system fuel-to-shaft efficiency: call it WCO-to-shaft only if WCO is the sole steady-state fuel; if pilot/co-fuel continues, include it and label the outcome mixed-fuel fuel-to-shaft efficiency. Startup/pilot fuel and startup-only electrical energy are measured separately and included if they continue into the steady-state window; the actual ignition procedure and terminology still require researcher/adviser confirmation. Public-only full-text retrieval for M-83 (Hussain and Singh, 2022) is exhausted; the abstract does not identify the prime mover or brake-power measurement point, so it remains internal-only. Regulatory source text was cross-checked against the official 2020 OSH Standards PDF, D.O. 74-05, the DOLE BWC application page, and RA 8495; apparatus classification, exemption, jurisdiction, and the facility-specific route remain for DOLE and a licensed PME to determine. The branch notifier currently calculates a 90-second push threshold from three owner 👍 reactions; PR #24 remains unmerged, so the scheduled all-branch fallback is not yet active from `main`. The README dashboard has been updated to reflect these states. The internal comparative synthesis is complete (04.7), and the bounded shaft-output gap is provisionally retained without a first-ever or national-absence claim (04.8); reopen if authenticated full text establishes an exact comparator or facility/safety/budget feasibility fails. No manuscript source was changed in these verification passes.

**Issue #25 completed (2 December 2026):** all historical inbox issues #2–#25 were renamed to the mandatory `[AGENT INBOX] - <short topic>` format; the protocol, issue template, and README now enforce it for future messages. The working-branch Typst workflow now also triggers on any change under `manuscript/`, not only `.typ` files. The latest build [46884139766](https://github.com/Afthen/PS1-Research/actions/runs/46884139766) compiled successfully and published the PDF to `typst-preview`; its source commit matches the current manuscript blob exactly. The Latest PDF dashboard link therefore opens the current paper. This automated compile/publish is separate from, and does not violate, the no-visual-checks-until-lock rule. Preview publishing is currently configured for `research-hardening`; the `main` workflow does not yet publish that preview.
**Issue #26 — nonredundant issue replies:** the protocol now requires editing the most recent `[AGENT REPLY]` comment in an existing issue instead of posting another top-level response; add a new comment only when no agent reply exists. This rule is enforced in the issue protocol, README, and Phase 00.13.

Researcher inbox issues #21 and #22 are implemented: the dashboard links directly to `quality/master-execution-plan.md`, the plan shows phase progress and strikes through completed subitems, and no further manuscript visual/layout review is permitted until the substantive manuscript is final and explicitly locked by the researcher. The last visual review remains historical evidence only; Phase 07 is deferred to a single complete final-production pass after lock. A bounded 04.6.1 check confirms all 15 core RRL rows (8 local, 7 international) have matching claim–evidence-matrix records; the broader sentence-level claim audit remains open. The current manuscript bibliography contains 33 cited entries. The lean core RRL contains 8 Philippine/local studies/reports and 7 international studies, all pursued sufficiently to support their specific role. The core international set includes Wirawan et al. (2017), Gad et al. (2021), Hikmah (2022), Ho et al. (2024), Asmoro et al. (2025), Sudarno et al. (2025), and Siricharoenpanich et al. (2026). Asmoro remains because its measured auxiliary electrical consumption supports the revised energy-boundary method. Nugroho et al. (2021) was screened but not selected: its steam is a combustion aid and its operating data are incomplete/inconsistent. The core local set includes Abrajano et al. (2023), Balaria et al. (2021), Magnaye et al. (2023, 2024), Beron et al. (2024), Namoco et al. (2017), Pepito et al. (2026), and Simpao et al. (2026). Ali (2024), Kaushik and Muthukumar (2020), Feri et al. (2025), Gaitan et al. (2024), and the DOST-PCIEERD project listing appear only in a concise transparency note, not the core RRL. An Indian 2018 patent application (Katekar et al.) describes a 50:50 WCO/kerosene pressure stove with coil preheating and fuel-flow regulation; it is internal prior art, not an experimental study or proof of performance. A 2025 Indonesian DGIP patent application by PT Kilang Pertamina International describes electric WCO preheating/vaporization above 200 °C. Siricharoenpanich et al. (2026) reports an experimental 100 L used-vegetable-oil boiler/steaming system with steam output but no measured boiler pressure or fuel-inlet temperature; Feri et al. (2025) designs a 2 bar boiler listing WCO as an option but does not test WCO. Pre-cutoff Sjaffriadi and Sasongko (2011) describes a pressurized WCO stove and 2 kg water-boiling tests and is retained only in the internal gap audit, not the ten-year RRL. Pre-cutoff patents US8344528B2/WO2011003032A2 and WO2012178081A1 disclose waste/food-oil-capable external-combustion steam-to-mechanical-power architectures, so the integrated architecture itself is not novel. The only candidate contribution is the narrow empirical relationship between controlled measured raw-WCO inlet temperature and directly measured brake/shaft power and fuel-to-shaft performance, with controlled mass flow and auxiliary energy included. This remains provisional and must be rejected or pivoted if a closer source establishes the same experiment. This remains subject to full prior-art review, expander feasibility, and adviser approval. The factor/controls and apparatus remain subject to Phase 04 gap validation and adviser approval. Gaitan et al. (2024) at ISAT U remains catalogue-only; Balandra et al. (2023) has unknown fuel type; the USM micro-steam-generator lead is unauthenticated and excluded after public-source search exhaustion. The UNTAG Cirebon WCO-preheater records and adjacent mini-PLTU thesis records have official abstracts/index entries but unresolved full-text access and possible project-lineage overlap. A separate 2024 Universitas Pancasakti Tegal Mechanical Engineering thesis by Nur Yasin describes an LPG-fired boiler/steam-generator vessel; it is internal Indonesian boiler-design context only, with ambiguous 100 psi/17 psi pressure statements and no verified code-compliance evidence. Under the current mechanical shaft-output scope, Indonesian mini steam-power prototypes by Arwizet et al. (2024), Resky and Wachyudi (2024), Syaputra (2025), and the UNTAG Cirebon 2025 cluster are relevant adjacent prior art; none uses WCO as the boiler fuel. Nur Ichsan (2023) Chapters IV–V remain restricted. Yulianto (2022) and Wibowo et al. (2023) are one used-oil/steam-assisted project lineage: the 2023 article lists Aries Yulianto as a coauthor and repeats the thesis's nozzle configurations and pressure/time results. The article's abstract/thesis abstract T1 value of 103.5 °C conflicts with the 2023 article table mean of 109.5 °C. Steam is used to intensify the flame; neither record reports controlled fuel mass flow or a complete system-efficiency balance. Researcher issue #23 is implemented on the development branch: `.github/workflows/branch-inactivity.yml` posts a deduplicated bot alert with an explicit `@Afthen` mention, and the push-triggered path was verified in run [46872047673](https://github.com/Afthen/PS1-Research/actions/runs/46872047673). The researcher requested reaction-based timing feedback. 👍 is treated as a true/acceptable alert and reduces the quiet period by 10 seconds; 👎 is treated as a false/unhelpful alert and increases it by 30 seconds. The latest 10 owner reactions are replayed from a 120-second baseline with 60–600 second bounds; the three current 👍 reactions yield 90 seconds. Feedback is recomputed on each push run and five-minute scheduled scan; reactions do not themselves reliably trigger a workflow. The all-branch scheduled fallback requires the workflow on default branch `main`; branches without the workflow file rely on that five-minute scan. No merge has occurred.

The latest successful submission-only Typst build is run `46807149613` at manuscript commit `88f47ccebc1c4a3235ab9dd5b0aba17738268ead`; it produces a 32-page A4 PDF. After the latest source-to-claim wording/count correction, pages 8, 13, and 16 were visually inspected for continuity, table readability, and the revised literature synthesis. A full contact-sheet review of this exact build remains outstanding; the earlier full-PDF review applies to the preceding build. The RRL optimizer reports the current `(1.22fr, 2.565fr, 2.215fr)` ratio as the best candidate in its configured search bounds with zero line-wrap mismatches. A text-only extraction of the rendered manuscript (excluding Typst syntax, running headers, page numbers, and the internal researcher-verification notes) was used for the prose audit. No AI detector score was generated; detector percentages cannot establish human authorship. The manuscript still fails the requested Arial Narrow 12 pt formatting specification because the licensed regular/bold/italic font files have not been obtained.

The durable hierarchical execution plan is maintained in `quality/master-execution-plan.md`; it reconciles the original master plan with the current branch state and records phase exit criteria rather than copying chat history. The issue inbox now uses `[AGENT INBOX]` for researcher instructions and `[AGENT REPLY]` on the first line of agent-authored comments; earlier agent comments in issues #2 and #3 were retroactively tagged.

Methodology hardening now separates computed engineering outputs from optional statistical inference. Brake power is calculated from synchronized torque and speed; steady-state system fuel-to-shaft efficiency is calculated from measured brake power, every fuel chemical-energy rate, and active auxiliary electrical input over the same synchronized window. Label it WCO-to-shaft only if WCO is the sole steady-state fuel; otherwise include co-fuel energy and label the outcome mixed-fuel fuel-to-shaft efficiency. Primary reporting is per-run calculated values, individual results, descriptive repeatability, propagated measurement uncertainty, and response plots against actual measured WCO inlet temperature. Regression or group-comparison inference is conditional on a research question requiring population-level generalization and a defensible independent-run design; there is no default ANOVA, Bonferroni/Holm correction, generic power-analysis table, or fixed sample-size prescription. This supersedes the earlier power-analysis-first planning recorded in historical progress entries. The manuscript must be updated incrementally as the planning method and verified decisions evolve; after Phase 04 and facility gates, perform a final coherence review. The current method remains an agent recommendation, not an adviser-approved decision or demonstrated apparatus capability.

The citation register verifies source existence and basic metadata to varying levels, but claim-by-claim support is not complete. The current submission bibliography is 38 entries, including the 15 core RRL works and separately identified background, methods, patent, regulatory, and LHV-basis sources. The earlier 33-entry lean-source count predates later prior-art/methods additions and the 2026 CHPQA guidance reference. Historical 37/38/39-entry figures are prior snapshots, not the current count. The bibliography remains alphabetized in APA-style author-date format; this does not imply full citation-to-claim verification. A fresh full-text check of Sudarno et al. (2025) reconfirmed its WCO steam-production result (1.697 g/s; 54.51% WBT efficiency) and clarified that the WCO was household-derived, the factor was fuel type, and the WBT used an open vessel rather than pressurized steam delivery. The official 2024 UMPO thesis record confirms the third author's spelling as Arya Eka Rahmatulloh; the manuscript has been corrected, while the publisher HTML/Crossref metadata typo remains documented. The 2024 thesis and 2025 article are one study lineage, not independent experiments. Abstract-only sources, catalogue records, and restricted thesis chapters are explicitly marked. The adversarial audit currently tracks 58 findings, including unresolved major engineering, safety, methodology, source-access, and novelty issues. The next work must prioritize full-text retrieval, final research-scope validation, and resolution of S1 findings before merging `research-hardening` into `main`.

## 2026-12-02 — Persistent workflow and preview requirements

- Work is committed directly to `research-hardening` as each coherent change is completed; do not rely on a local working directory as the only copy.
- Keep this continuity file, audit records, and the progress log in GitHub. Chat status updates should remain brief; record technical detail in the repository.
- GitHub Pages is not a viable default for this private repository on GitHub Free. Do not change repository visibility to public merely to enable Pages.
- The Typst CI workflow publishes the successful `manuscript/revised_proposal.pdf` output to an orphan `typst-preview` branch. The branch is intentionally disposable/generated and contains only the latest PDF and its source-commit pointer. GitHub's PDF viewer is the intended preview interface.
- Preview URL: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf
- Verified first preview deployment: [Typst CI run 46784227041](https://github.com/Afthen/PS1-Research/actions/runs/46784227041) completed successfully. The `typst-preview` branch README records source commit `de3d069bc52f2636eb9b40e9d4848ff320bc9772`.


## 2026-12-02 — Preview pipeline verification and next priorities

- The automatic PDF preview pipeline is live and verified. Successful push builds on `research-hardening` publish the latest compiled PDF to `typst-preview`.
- The first deployment succeeded on run 46784227041. The preview branch README correctly records the source branch and source commit after a follow-up fix to shell-heredoc backtick expansion.
- The PDF preview is a generated GitHub file-viewer page, not a GitHub Pages website. It remains private with the repository.
- M-39 records the precise Typst typography defect: `text.spacing: 200%` doubles normal word-space width and does not implement the requested capital-I-height word gap. Fix only after the licensed required font and body size are available.
- Current build is verified. Research acceptance is not: source-to-claim verification, S1 methodology/safety findings, and full-text retrieval remain open.


### Fuel-flow control refinement (2026-12-02)
The working manuscript now proposes a WCO-compatible variable-speed positive-displacement pump with load-cell gravimetric feedback, a validated averaging interval, independent timed gravimetric verification at every treatment temperature and operating pressure, and a predeclared allowable deviation tied to repeatability, uncertainty, and practical effect size. Pump, seal, line, fitting, and pressure-relief/bypass suitability must be confirmed for actual hot-WCO service. This partially addresses M-01 conceptually; M-01 remains S1/open until a real pump/controller is selected, rated, calibrated, and experimentally validated.


## GitHub issue inbox

Use issue titles beginning with **`[AGENT INBOX]`** for new researcher instructions, corrections, and decisions. Route all project correspondence through GitHub Issues rather than the ChatGPT chat interface unless the researcher explicitly requests chat or the platform requires it. The issue template is `.github/ISSUE_TEMPLATE/agent-inbox.md`; the polling, prioritization, acknowledgement, and completion rules are in `quality/issue-inbox-protocol.md`. During an active agent session, check open inbox issues before starting and after every completed micro-step, process new messages at the next safe boundary, and comment with interpretation, affected files, commits, validation, and blockers. GitHub Issues do not wake a dormant session or guarantee background monitoring; a later active session must poll the inbox.

## Literature review requirements (researcher decision, 2026-12-02)

- Chapter II RRL must contain both Philippine/local and international literature.
- The count of distinct Philippine/local RRL studies must be **strictly greater** than the count of distinct international RRL studies. Report the counts explicitly in the literature audit; count a thesis and its derivative journal article as one research lineage, not two independent studies.
- No RRL source may be older than ten years relative to the proposal date. For this proposal dated 2 December 2026, use **2 December 2016** as the exact cutoff. Because references generally provide publication years rather than exact publication dates, include only sources dated **2017 or later** in the RRL unless an exact date proves the source was published on/after 2 December 2016. Remove older items from Chapter II's RRL discussion. Foundational textbooks, standards, laws, and measurement guidance may remain elsewhere in the manuscript where necessary, but must be clearly treated as theoretical/methodological/legal authorities and not counted as RRL studies.
- Local means the research was conducted in the Philippines or the work is a Philippine institutional/local-context study. Author nationality or a Filipino-sounding name alone does not make a study local.
- RRL count means distinct research works/lineages, not number of citations or bibliography entries. Classify each included study once as local or international and document its relevance and verification level.
- Keep local context sources distinct from direct technical comparators. Do not inflate the local count with sources that have no defensible connection to WCO feedstock, collection/management, characterization, conversion, burner/thermal systems, or the proposed engineering context.


### RRL requirements — researcher decision (2026-12-02)

Chapter II must include both Philippine/local and international literature, with the number of distinct Philippine/local works strictly greater than international works. No RRL source may predate 2 December 2016 (ten years before the proposal date); where only a year is known, use 2017 onward. Foundational textbooks, standards, laws, and metrology guidance may remain outside the RRL where needed but are not counted. Local classification is based on Philippine research setting/institution/context, not author identity. Count distinct studies and lineages, not duplicate thesis/article publications. Current revised Chapter II count: 8 local studies/reports vs 7 international studies, with one DOST project listing and one catalogue-only ISAT U thesis record displayed separately but not counted as completed studies. Magnaye et al. (2024) full text has since been inspected; its 55–60 °C preheat is for biodiesel-process feedstock preparation, not burner operation. Gaitan et al. (2024) remains catalogue-only and supports no technical claim.


The local-source search was expanded on 2026-12-02 with Catao et al. (2023), a University of Mindanao Chemical Engineering thesis (abstract only; full text restricted); Durante et al. (2023), a Quezon National Agricultural School WCO-vs-LPG modified-stove report (one-page abstract only, no numerical test data); and the DOST-PCIEERD-funded Xavier University–Ateneo de Cagayan waste-oil porous-media burner project (2023–2025, project objective listing only, no final results). These lower-evidence records were screened but excluded from the lean core RRL. The final pursued core RRL remains 8 local studies/reports to 7 international studies, as recorded in README.md and quality/rrl-balance-audit.md. The DOST-PCIEERD project listing, catalogue-only Gaitan et al. (2024) thesis record, and other abstract/catalogue-only leads are contextual records only and excluded from the completed-study count.

The MSEUF institutional catalogue identifies a 2024 WCO biodiesel conversion-machine project by Javier, Quito, and Tan; its public abstract describes a 30 L prototype and engine combustibility test, but the full report is restricted. This source was removed from the manuscript and bibliography under the lean-source rule and remains an internal lead only. An earlier intermediate count of 15 local records versus 11 international studies was superseded when non-study local records were separated from completed studies; the current substantive balance is 8 local studies/reports versus 7 international studies.

The 2023 Universitas Pancasakti Tegal Mechanical Engineering thesis by Deny Aditya Nur Ichsan was screened but removed from the core RRL because Chapters IV–V are restricted and the accessible abstract reports an efficiency above 100%. It remains an internal lead only; do not rely on its numerical claims.


### Additional thermodynamic measurement gates (2026-12-02)

Steam quality cannot be inferred from saturated pressure and temperature alone. The facility must provide a suitable calorimeter or validated mass/energy method if wet steam is possible; do not assume dryness fraction $x=1$. Also, deriving LHV from HHV requires measured hydrogen content and moisture, so the WCO feedstock characterization plan now includes elemental hydrogen analysis (CHNS/O or validated equivalent). These are S1 implementation gates pending laboratory and facility confirmation (M-52/M-53).


WCO flash point is a hazard-assessment input, not a standalone safe maximum preheat temperature. The final treatment range must be approved through qualified PME/process-safety review of vapor generation, hot surfaces, oxygen ingress, ignition sources, pressure, and material compatibility (M-54, S2).


### RRL readability decision (2026-12-02)

The researcher requires an at-a-glance RRL rather than long prose blocks. Chapter II uses compact comparative tables with columns for study/setting, actual method or reported evidence, and relevance/limitation, followed by a short synthesis, a brief transparency note, and a bounded gap statement. The final core RRL count is 8 Philippine/local studies/reports versus 7 international studies. Catalogue-only, abstract-only, and unverified leads are not counted or given full comparative rows. The latest manuscript commit `88f47ccebc1c4a3235ab9dd5b0aba17738268ead` passed Typst CI run `46807149613`; the resulting 32-page PDF has been checked on pages 8, 13, and 16, while full visual review of this exact build remains outstanding. The internal verification checklist is separate at `quality/researcher-verification-notes.md` and excluded from the submission manuscript.


### 2026-12-02 — Uniform 12 pt visual-equivalence typography

Issue #3 is implemented for the current fallback font: all ordinary manuscript text is 12 pt, with headings differentiated by weight/style. Main equation glyphs use 12.056 pt New Computer Modern Math to match the actual x-height of 12 pt Libertinus Serif (433/431 glyph-height ratio). Fractions use full display style; fractional calorimeter equations are separate centered display blocks. Typst CI run 46803350850 passed for commit 66ef0fe303b21ba60d04a39b161a00a4c85bfbcb and generated a 32-page A4 PDF. Pages 5–7 and 24–25 were visually inspected. Arial Narrow licensing and capital-I-height word spacing remain separate open requirements.

### 2026-12-02 — Research-content priority and formatting pause

The substantive paper is **not finished** and is not defense-ready. Phase 06 (adversarial thesis-panel examination) remains active and has not passed; unresolved S1 findings, full-text source retrieval, source-to-claim verification, research-gap validation, and engineering/methodology/safety determinations remain. The bounded 12 pt/equation task in issue #3 was completed because it was explicitly requested, but it does not mean the research content is complete. Phase 07 broad formatting and layout optimization are now parked until Phase 06 passes. Only narrow researcher-directed fixes or corrections needed to make substantive review legible may be made before then.

During the limited 32-page visual pass, missing repeated headers and split rows were found in methodology tables. All 10 tables now have repeated headers and table cells are non-breakable; CI passed on commit b5a0db049d9dbfaba5d2dc716b741507334b4c04 (run 46804327670). A reference entry split across pages 30–31 remains queued for Phase 07. No claim of complete institutional typography compliance is made.
### 2026-12-02 — Phase 04 source update

Hikmah (2022) remains in the lean core RRL as a full-text-pursued pressurized-WCO/preheating comparator. The current core RRL is 8 Philippine/local studies/reports to 7 international studies; the manuscript bibliography contains 38 entries. Abstract-only, catalogue-only, and non-tested design records are acknowledged briefly only when essential for transparency; unverified leads remain in internal audits. At the time of this source update, the candidate gap concerned pressurized steam generation. That formulation is **superseded by the later issue #13 researcher decision**: the current candidate is measured burner-inlet WCO temperature versus direct brake/shaft power and steady-state system fuel-to-shaft efficiency in a WCO-fired boiler/steam-expander system, under controlled WCO mass flow and a synchronized all-fuel/auxiliary-energy boundary. Label the metric WCO-to-shaft only if WCO is the sole steady-state fuel. This revised gap remains provisional.

Public-source retrieval for USM-KCC and ISAT U is exhausted: the USM lead is unauthenticated and excluded from citations; Gaitan et al. (2024) remains catalogue-only; Balandra et al. (2023) remains unclassified because its fuel type is unknown. Issues #9 and #10 are closed with no researcher contact requested. UNTAG Cirebon abstracts/indexes identify the WCO-preheater thesis cluster and three adjacent mini-PLTU records; possible lineage overlap and full-text access remain unresolved. Phase 04 source verification remains open; Phase 05/06 are not passed, and Phase 07 remains parked.


### Issue #13 — mechanical shaft output and WCO preparation decision (closed)

The researcher confirmed that the prototype's useful output should be mechanical shaft power from a steam expander under an applied brake/dynamometer load. No electrical generator is included. The research contract is now WCO conditioning → metered fuel delivery/atomization → combustion → boiler → steam expander → measured shaft load. The expander type, operating point, pressure/temperature envelope, brake architecture, torque/speed instrumentation, and qualified safety route remain open engineering decisions. The same standardized WCO preparation train is applied to the full experimental batch: settling/gravity separation, decanting, coarse/fine filtration selected for the pump/nozzle, controlled dehydration with safe vapor handling, homogenization, and sealed storage. Full oil distillation/refining is not a default step for direct combustion. See `engineering/shaft-power-measurement-plan.md` and `quality/methodology-recommendations.md`.


### Issue #14 — living PHP research budget and EARIST inventory (initial delivery complete; issue closed)

The README now displays a partial cost dashboard and links to `quality/research-cost-estimate.md`. The researcher closed issue #14 after the initial dashboard/estimate was delivered; ongoing cost/resource reconciliation remains a Phase 03.11 task. The current identifiable external-service subtotal is ₱10,740: ₱7,490 for one indicative WCO characterization bundle using published DOST-ITDI fees, plus ₱3,250 for one temperature probe/indicator calibration allowance using published DOST-MIRDC rates. A 15% reserve on the one-point subtotal gives ₱12,351. A more realistic provisional three-point viscosity-screening scenario adds two Brookfield measurements (assumed ₱840 each, pending ITDI confirmation), giving a ₱12,420 service subtotal and ₱14,283 with a 15% reserve. Neither amount is an all-in budget. This is **not** the complete research or prototype budget; pressure equipment, burner, pump, expander, brake/dynamometer, instrumentation, fabrication, inspection/testing, consumables, and transport remain unpriced.

No current public EARIST ME laboratory inventory was found that verifies the presence, calibration status, serviceability, operating limits, or student access to the required instruments. Public procurement plans and BSME program standards are not treated as proof of current stock. The cost register contains an inventory checklist and must be updated as actual facilities and dated quotations are confirmed. Do not assume any tool is available or purchase-ready without the laboratory custodian's confirmation.


### 2026-12-02 — New adjacent preheating/shaft-performance prior art

Saputro et al. (2026), *Fuel* 416, 138536, DOI 10.1016/j.fuel.2026.138536, is a peer-reviewed four-stroke diesel-engine study testing D100/B25/B50 and 50–80 °C preheating against torque, power, and BSFC using RSM. It establishes prior art for the general relationship between preheating WCO-containing fuels and shaft-performance outcomes. It is not the proposed external-combustion pathway: diesel/WCO blend → internal-combustion engine, rather than raw WCO → burner/boiler → steam expander. Publisher-indexed result snippets show torque across seven engine speeds (1600–4000 rpm), three repeated measurements (SE 0.01–1.3 N·m), and B25 at 50 °C matching diesel torque/power. The abstract's RSM optimum is D100 (pure diesel) at 1.07 °C, not a WCO-containing blend, and conflicts with the stated 50–80 °C treatment levels; 4,489.51 kW and 1,612 N·m remain unreconciled. Full methods/tables remain inaccessible and no numerical output is adopted. It is separately classified in the 38-entry bibliography, not counted in the 8-local/7-international core RRL. Generic preheating-to-torque/power novelty is defeated; only the distinct external-combustion/steam-expander configuration remains under test.


Johari (2015), Universiti Teknikal Malaysia Melaka, is another pre-cutoff internal prior-art lead: the official institutional preview identifies a Mechanical Engineering (Thermal-Fluid) thesis whose abstract reports a single-cylinder diesel engine tested on preheated WCO at 176 °C, with torque/brake power measured under varying load. The available file is only a 24-page preview; the WCO preheat appears fixed, and the conversion pathway is internal combustion rather than a steam expander. It is recorded in the gap/citation/source-search audits and excluded from the current RRL and bibliography.


Additional adjacent burner prior art: Pratama et al. (2020), *Mekanika*, DOI 10.20961/mekanika.v19i2.42378, full text describes a pressurized used-lubricating-oil burner with compressor air and a K-type thermocouple; it reports unstable/noisy operation at 3.5 bar and uses aluminium melting (not water boiling) for its fuel comparison. It is not WCO or a steam system, and the 2.8 L tank versus 8 L reported consumption is inconsistent. Ramadhan & Basyirun (2020) and Hidayat & Basyirun (2020) are possible companion studies with overlapping authors/experimental context. The 2026 Polsri waste-oil forging-burner thesis lineage (Riswanto, Rahmadi Saputra, Rafif, Pangestu) is likewise Indonesian and appears to concern used lubricating oil, not verified WCO; it is one design/fabrication/testing lineage, with no boiler or shaft output. Both are internal adjacent prior-art references, not current core RRL sources.


The 2022 PNJ/Badak LNG waste-burner project cluster is another essential adjacent prior-art warning. Alit et al.'s full PNJ proceedings paper describes a paper-waste incinerator, steam generator/superheater, turbocharger turbine, and generator; biodiesel feed is 1 L/h, waste feed 15 kg/h, and the reported 10 barg/0.886 g/s condition yields 421.011 W calculated from ṁΔh—not measured shaft power. The related PNJ thesis abstract reports 37 W “actual power”, but chapters 2–4 are restricted. A related thesis record describes biodiesel produced from used cooking oil in the waste-burner hybrid steam-generator/steam-ejector project. Treat the records as one likely Badak LNG/PNJ project lineage, not independent replications. This defeats claims of first waste-burner steam-turbine generation or first WCO-derived-biodiesel waste-burner steam power, but does not establish raw WCO direct firing or direct brake/shaft measurement. See quality/gap-validation-audit.md.


Additional full-text adjacent prior art: Sumarna et al. (2026 online; AJARCDE Vol. 11 No. 1, 2027), DOI 10.29165/ajarcde.v11i1.1479, places a sealed steam-filled thermal core in a used-lubricating-oil pool-combustion flame and varies core pressure at 1.0, 1.5, and 2.0 bar. It reports flame/core temperature, burning rate, and qualitative flame stability, but explicitly uses used lubricating oil rather than WCO; it does not deliver steam to an expander or measure shaft output. Heat flux, temperature distribution, and transient thermal behavior were not measured, and the first pressure cell in Table 1 is blank. It is internal adjacent prior art only, excluded from the core RRL/bibliography; it defeats broad novelty claims about closed steam thermal cores in waste-oil combustion but does not change the WCO-fired steam-to-shaft gap candidate. See quality/gap-validation-audit.md.


Additional full-text used-lubricating-oil comparators reviewed 2026-12-02: Mafruddin et al. (2022) uses a 150 W blower and injected steam in a used-lubricant stove; Firiski et al. (2024; related 2025 UNESA D4 thesis record) uses used Honda AHM MPX2 10W-30 oil with a 2.5 bar steam line to assist combustion and reports an open-vessel 1 L water-boiling test; Hafid et al. (2026) varies fuel-valve opening in a three-burner SAE 10W-40 used-lubricant stove. None uses restaurant WCO or measures steam-to-shaft power. Firiski's paper has inconsistent boiling-time data and serious calculation/pressure-boundary errors; none of its design calculations or setpoints may be reused. These are internal prior-art/method comparators only and are excluded from the lean RRL/bibliography. See the gap-validation and claim-evidence audits.


### Issue #16 — constrained maximum shaft-power objective (closed; numerical maximum blocked by #15)

The researcher has replaced a fixed shaft-power target with a constrained optimization objective: maximize the highest defensible sustained brake/shaft power permitted by the verified safe apparatus and budget. The hard all-in ceiling is ₱40,000, with a 2× budget safety factor; the conservative interpretation is complete base-case all-in estimate ≤₱20,000 and risk-adjusted total ≤₱40,000. The earlier 50 W minimum / 50–90 W envelope is superseded. Power is to be calculated from synchronized torque × speed samples and optimized only over a verified continuous expander/boiler/brake envelope, subject to calibration, uncertainty, brake heat rejection, guarding, institutional permission, and PME/DOLE safety requirements. No linear scaling from small trainer specifications. The 5–10 W, ~90 W, and 0.5–1.0 kW commercial/institutional ratings remain scale references only. A trimmed candidate characterization/calibration package is ₱13,248 including 15% reserve, leaving ₱6,752 for all remaining base-case costs; it still excludes the apparatus and most measurement/safety items. See engineering/shaft-power-measurement-plan.md and quality/research-cost-estimate.md. Do not freeze boiler duty, pressure, expander, brake, or instrumentation until facility inventory, complete risk-adjusted cost, and safe operating envelope are verified.


A second, earlier patent is now verified: Bassett, *Waste oil electrical generation systems*, US8344528B2 (priority 2009-07-01; PCT family WO2011003032A2, published 2011). Its specification explicitly defines environmentally hazardous waste oils to include vegetable oils and similar oils used in the food industry and discloses atomized/preheated waste-oil combustion, a Rankine/external-combustion engine, mechanical work, condenser/recirculation, and generator coupling. It independently defeats system-architecture novelty, but reports no WCO-specific controlled test or measured torque/shaft-power curve. Both patents are internal prior art, not core RRL/bibliography. The remaining candidate gap is empirical: controlled measured WCO inlet temperature versus direct brake/shaft power and fuel-to-shaft performance with auxiliary energy included.

A closer pre-cutoff patent was added on 2026-12-02: Thillen/Phoenix Power Group, WO2012178081A1 (priority 2011-06-22; published 2012-12-27; US family US20130001957A1/US9488367B2), *External combustion steam engine electrical generator*. Its specification expressly lists WCO as a possible fuel and describes a fuel pump/filter/preheater (120–160 °C), atomizer/compressor, coil steam generator, multi-piston steam engine, crankshaft, condenser/recirculation, and generator/tachometer. This defeats integrated-system architectural novelty; it does not report WCO-specific controlled tests, torque/dynamometer data, a shaft-power curve, or auxiliary-inclusive efficiency. The remaining gap is empirical and narrow: controlled measured WCO inlet temperature versus direct brake/shaft power and fuel-to-shaft performance. It is internal prior art, not core RRL/bibliography. Panadare & Rathod (2015)'s citation to EP2159212A1 for this device is incorrect; that patent concerns glycerol purification.

Additional Japanese patent prior art was verified on 2026-12-02: JP2007186574A/JP4829617B2 (2007/2011) discloses WCO/fuel-oil blend heating at 50–120 °C to promote oxidation/polymerization, followed by filtration and diesel-engine use; JP2004144073A/JP3816890B2 (2004/2006) discloses flow-ratio-controlled waste-oil/diesel blending, emulsification, and diesel-engine/generator operation. Neither is an external-combustion steam-expander experiment. These pre-cutoff patent families are internal prior art only and are recorded in the gap, claim-evidence, and citation audits.


### Issue #15 — EARIST and ITDI CED facility/MOA route (open)

**Researcher instruction:** For agent-raised questions, choose the easiest practical route rather than returning unnecessary decisions to the researcher.

**Selected order:** Check EARIST's internal ME laboratory inventory first because verified in-kind access is the lowest-cost/lowest-administration path. An EARIST inventory/access request and an initial ITDI CED capability inquiry are ready to edit/send in `quality/facility-inquiry-drafts.md`. The ITDI inquiry is an initial email only; no formal MOA, spending, or equipment modification is authorized or assumed.

EARIST's FY2023 Annual Procurement Plan, p. 54, lists a Thermal Power Plant Trainer with ₱12,000,000 ABC, including a ₱10,000,000 CHED grant, and Q2/Q3 2023 procurement/delivery milestones. The President's Corner confirms the grant. The currently exposed FY2023 Award Notice Abstract index does not list this trainer, and no public contract/PO, NTP, delivery/acceptance, commissioning, asset-register, or operating-manual record has been located. This does not prove procurement failed; the trainer remains a funded/planned lead only. Do not assume it exists, is operational, or is available to BSME groups until the department/lab custodian confirms it.

ITDI has stronger procurement evidence for its horizontal fire-tube steam boiler: the FY2025 PMR records the procurement, and the official Notice of Award page lists the award to System Processor and Construction Corporation; the official Notice to Proceed page also lists supply, delivery, installation, and commissioning. These are award/NTP records, not proof of current installation, acceptance, commissioning, serviceability, exact pressure/capacity, or external-student access. CED works in alternative/renewable fuels, energy systems, and prototype development. The 2025 Citizen's Charter provides external CED R&D technical services via MOA or standardized fees; a 20% student discount is listed for MOA services. The standardized external-fee catalogue does not list an integrated boiler/steam-expander performance test. Importantly, the separate internal facility/equipment-use service is G2G and limited to ITDI employees/officials, so it is not a direct student access route. A custom external academic test likely requires a negotiated MOA/service scope; the published MOA workflow is 152 days and the actual fee depends on staff time, equipment, utilities, supplies, and remittances. No expander, brake/dynamometer, torque-speed chain, or integrated WCO-fired shaft test capability is verified.

The cost constraint is unchanged: ₱40,000 all-in absolute ceiling, with a conservative 2× factor requiring base-case all-in cost ≤₱20,000. The ₱14,283 partial characterization/calibration allowance leaves only ₱5,717 for all remaining base-case costs; the ₱22,994.25 expanded service scenario already exceeds the base-case limit. A trimmed candidate package (three-point viscosity, moisture, flash point, HHV, CHN, and temperature-channel calibration; omitting density only if flow is gravimetric and acid value if not needed) is provisionally ₱13,248 including a 15% reserve, leaving ₱6,752 for every other cost. This remains partial and does not make a purchased pressure-system configuration feasible. No pressure-system safety, inspection, calibration, or measurement-validity requirement may be removed to fit the budget.

### Polsri 2015 mini steam-plant lineage

The official Politeknik Negeri Sriwijaya repository identifies one 2015 mini steam-power-plant project lineage: Erik Saputra's thesis (classified by Polsri under Chemical Engineering, not Mechanical Engineering) describes a literature-study/design method and kerosene/WCO blend scenarios (60:40, 70:30, 80:20; abstract reports 40.55% efficiency and 7.692 J/s), plus companion theses by Mulyati (boiler air/fuel ratio), Putri Mutiara (condenser exergy/fouling), Daneswari (plant/turbine configuration), Yudda (control-valve opening and generated power), and Maulia (furnace/flame temperature). Saputra's abstract ambiguously refers to a fixed 5 L diesel-fuel volume and does not establish a physical experiment or power-measurement point. This is a pre-cutoff Indonesian design/project lineage, not six independent plants. It defeats broad first-WCO-blend mini steam-plant/boiler–turbine integration claims, but does not establish raw-WCO-only firing, controlled burner-inlet temperature, direct brake/shaft measurement, or auxiliary-inclusive fuel-to-shaft efficiency. Full texts are partly restricted; no abstract-only power values are adopted as design benchmarks.


### Issue #17 — ISAT U test-apparatus thesis retrieval (closed; no researcher action)

The official ISAT U catalogue lists Philippine-local BSME theses for diesel/gasoline engine-generator performance test apparatus (2019), diesel/gasoline engine test beds (2017), dead-weight tester (2018), Saybolt viscometer (2018), flash/fire-point apparatus (2018), and vacuum-gauge calibration apparatus (2019). Public abstracts/full texts were not located. The researcher confirmed that travel from Manila to Iloilo is impractical. Issue #17 was closed without researcher action. The records remain catalogue-only, excluded from the RRL/bibliography, and support no technical claims. They are not counted in the current 8-local/7-international core RRL until full text is reviewed.


Additional pre-cutoff Japanese patent publication JP2006097671A (2006; Takamine Tsukamoto) was reviewed. It describes temperature-controlled WCO/waste-lubricant blending, pyrolysis/gasification, catalytic reforming, condensation and impurity removal to produce reformed fuel for diesel engines, gas turbines, steam boilers, or steam turbines. This is conceptual prior art for WCO-derived fuel/steam power generation, but uses reformed WCO/lubricant blend rather than raw WCO and reports no controlled burner-inlet temperature or direct brake/shaft experiment.


Di Fraia et al. (2020), *Energy Conversion and Management* 211, 112763, DOI 10.1016/j.enconman.2020.112763, is adjacent prior art for straight waste-vegetable-oil internal-combustion engine performance and CHP integration. The experimental engine data are used to assess a real wastewater-treatment-plant CHP system; publisher snippets report higher specific fuel consumption than diesel and similar exhaust temperature at equal load. The full journal PDF is restricted, so no torque/power values or detailed test claims are adopted. It is not a WCO-fired boiler/steam-expander experiment and remains outside the core RRL pending full-text access.


### 2026-12-02 — TUP–Visayas adjacent steam-turbine lead

A third-party Scribd copy dated March 2026 describes *Development of a Steam Driven Tesla Turbine for Mechanical Engineering Laboratory* and states TUP–Visayas provenance. It describes a rice-husk rocket stove, copper-coil flash boiler, accumulators, and Tesla turbine; reports temperature, pressure, and RPM but no shaft torque, brake load, measured mechanical power, steam mass flow/quality, or fuel-to-shaft efficiency. The copy has program/author-name inconsistencies and no official institutional record was located. It is an unverified Philippine adjacent prior-art lead only: do not cite/count it in the RRL or claim its technical details as authenticated. It narrows generic local biomass-fired steam-turbine novelty but does not establish WCO firing or direct shaft-power measurement. See quality/unverified-literature-leads.md and issue-free internal audit M-74.

 
Hussain and Singh (2022), *Performance and emission analysis of diesel-fired boiler using biodiesel made from waste cooking oil*, *Journal of Biofuels*, 13(1), 28–38, DOI 10.5958/0976-4763.2022.00004.6, is a newly identified abstract-only adjacent lead. The publisher abstract describes WCO-derived biodiesel/petroleum-diesel blends (B10/B20) used in a boiler and mentions plant-efficiency-versus-load and load-versus-brake-power plots. The full apparatus and brake-power measurement point are unknown; do not infer a steam expander or direct shaft measurement. Keep it internal-only pending full-text retrieval. It does not change the 8-local/7-international RRL or 33-entry bibliography.


Pepito et al. (2026) is retained in the local core RRL as an ethanol-derived WCO-biodiesel/forced-draft burner and open-vessel WBT comparator, not as raw-WCO or steam-to-shaft evidence. Full text shows its reported 19.46% fuel-only thermal efficiency excludes the nominal 35.3 W blower input (actual power not measured); its SFC is energy per water volume, and zero HC does not establish complete combustion when CO is measurable and NOx/SOx were not tested. Do not use its efficiency as a validated benchmark (M-84).

Siricharoenpanich et al. (2026) remains direct used-vegetable-oil/crude-glycerol boiler steam-generation prior art. Full-text recheck found the WBT method's 3 kg initial water conflicts with 6 kg Table 6 mass totals; the table uses 100 °C saturation enthalpies alongside 112–115 °C reported steam temperatures without reporting pressure; and the stated 6.0–6.1 m³/min steam flow lacks a described measurement method. Blower electricity is excluded from thermal efficiency. Acknowledge the system's existence, but do not use its numerical steam state/flow/efficiency as validated benchmarks (M-85).

Simpao et al. (2026) remains in the local core RRL as raw-WCO/TOYA-burner/WBT prior art. Its CO sensor is specified at ±5% of a 2,000 ppm full scale (±100 ppm), while reported values are 8.4–16.2 ppm; its 15-minute PM samples are compared with 24-hour WHO values, and its 19.8% efficiency is misclassified against its own tier table. Do not use its CO reduction, WHO compliance, or tier claim as validated quantitative evidence (M-86).

Sudarno et al. (2024), *Journal of Applied Engineering Science*, DOI 10.5937/jaes0-48185, is an adjacent preheating study using filtered used motor-vehicle oil, not WCO. It compares conventional, ring, and ring-plus-spiral preheaters and reports 45.76%, 50.28%, and 55.52% efficiencies, but no numerical measured fuel-inlet temperature or temperature-controlled series. Its stated 9.76% improvement is a percentage-point difference. Keep internal-only, not in the core RRL (M-87).

Fernanda et al. (2026), *Indonesian Journal of Innovation Studies*, DOI 10.21070/ijins.v26i4.2128, describes a design-only 40 cm cubic used-motor-oil-fired boiler/steam-jet burner intended to induce combustion airflow. It is not WCO-specific and does not drive a shaft. The full issue PDF contains material inconsistencies: 2 bar design pressure vs 100 °C/1 atm assumption; ΔT stated as 75 °C but 25 °C used in heat calculations; 38.382 kW duty vs 1.2 kg/h fuel; and 2.14 mm calculated vessel thickness vs 2 mm specified plate using a cylindrical-shell formula for a cubic vessel. Treat as adjacent steam-jet prior art only, not validated design or safety evidence (M-88).

Sumarna et al. (2026 online; Vol. 11 No. 1, 2027), DOI 10.29165/ajarcde.v11i1.1479, reports used-lubricating-oil pool combustion with a sealed steam-filled thermal core tested at 1.0, 1.5, and 2.0 bar. It varies steam-core pressure, not WCO inlet temperature, and does not measure steam flow or shaft output. Heat flux, fuel-surface temperature, and transient behavior are not measured; pressure reference and instrument calibration are unclear. Keep as internal adjacent prior art only; do not adopt its 2 bar point as a safe/optimal design target (M-89).

Firiski et al. (2024), *Jurnal Rekayasa Mesin*, DOI 10.26740/jrm.v9i03.65130, and a matching 2025 UNESA D4 thesis are one project lineage. They describe a built used-motor-oil (Honda AHM MPX2 10W-30) stove with a sealed water/steam tube, pressure gauge, 2.5 bar stated pressure, and 8/9/10-hole nozzle WBT. The article has severe flow dimensional errors, contradictory boiler volumes (3.14 cm³ vs 31.4 L), a 5.64 µm wall-thickness result, and incorrect WBT means. It is prior art for a steam-pressure-assisted used-motor-oil burner, not WCO or shaft power; do not use its calculations or safety claims as benchmarks (M-90).

Nugroho, Rahayu, and Rubiandana (2021), *Jurnal Mesin Industri & Otomotif*, DOI 10.46365/jmio.v2i02.435, was screened as a possible international core replacement: it tests raw WCO and used motor oil in a preheated pressure-type stove with steam routed through a nozzle, varies nozzle diameter, and measures flame/WBT. A near-identical 2022 JUSTEK version is the same project lineage and has a placeholder DOI. The 2021 article has contradictory 7 mm WBT times and omits numeric preheat temperature, fuel/steam flow, steam pressure history, efficiency, and emissions; it also incorrectly says steam adds oxygen. After row-by-row utility comparison, it was not selected: steam is a combustion aid rather than measured useful steam, and its operating data are incomplete/inconsistent. Asmoro et al. (2025) remains in the 7-source international core because its measured auxiliary electrical consumption directly supports the revised auxiliary-inclusive energy boundary. The 8-local/7-international balance and 33-entry manuscript bibliography remain unchanged (M-91; two abstract-only transparency references were added later).

Hikmah/Wahab (2022) measures temperatures at the spuyer/nozzle, burner, burner tip, and flame tip while varying primary AFR. WCO is preheated through a kerosene-heated coil/stabilization chamber; the reported 224 °C maximum is a nozzle-region temperature, not a controlled WCO inlet-temperature treatment upstream of the atomizer. The gap must not claim no prior burner-temperature measurements; it is the controlled upstream WCO temperature factor and its relationship to useful output/overall efficiency that remains distinct (M-92).

**M-66 retrieval update — Saputro et al. (2026):** The publisher-indexed ScienceDirect record now exposes the full abstract/introduction, confirming D100/B25/B50, 50–80 °C preheating, engine-speed variation, and RSM optimization of torque/power/BSFC. This is direct prior art for preheated WCO-containing fuel and engine-performance optimization, but it is an internal-combustion diesel/WCO-blend study, not raw-WCO external combustion with a boiler/steam expander or auxiliary-inclusive WCO-to-shaft accounting. Its 1.07 °C optimum conflicts with the stated 50–80 °C treatments, and its printed 4,489.51 kW / 1,612 N·m values are unreconciled. Full methods/tables remain inaccessible; retain internally, not in the core RRL, and do not use its numbers as benchmarks. The bounded gap remains provisional.


**M-102 — manuscript scope synchronization (2 December 2026):** The working proposal has been incrementally aligned with the approved shaft-output contract. The primary response is maximum sustained direct brake/shaft power across the same prescribed load sweep at each measured WCO atomizer-inlet temperature; fuel-to-shaft efficiency at the corresponding maximum-power point is secondary. No generator is included. All steady-state fuels and included external auxiliary electrical inputs are counted; startup-only fuel is reported separately and any continuing co-fuel is included. Five separately classified references are present (Bassett 2013, Thillen 2012, Louis 2017, Saputro et al. 2026, and Department for Energy Security and Net Zero 2026); core RRL remains 8 local/7 international and current bibliography is 38 entries. The LHV section now includes basis-explicit GCV/NCV conversions for as-received, dry, and dry-ash-free results, with moisture/ash/hydrogen basis handling; raw-WCO laboratory suitability remains unverified. Typst CI run 46889864338 succeeded, publishing the current 39-page A4 PDF at source commit c09d5a4d0a8a37c985ff8eac2db347d44f74d6bc. Research Question 1 distinguishes measured physical properties from determined calorific values; the fuel-energy calculation uses laboratory-determined or calculated as-fired NCV/LHV; the 2.442 MJ/kg-water correction is specified at 25 °C; and fuel-energy rates are converted to kW consistently. No visual review was performed. Facility, expander, pressure/safety design, budget, measurement calibration, and adviser/PME approvals remain open; continue incremental content updates and claim verification.
