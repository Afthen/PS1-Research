<!-- authored-by:assistant -->

# Chapters I–III defense-readiness matrix

**Purpose:** Track the actual Project Study 1 final-exam deliverable: a coherent, evidence-backed, defensible proposal consisting of Chapters I–III for the 9 December 2026 defense.  
**Working handoff target:** Sunday, 6 December 2026, 20:00 Asia/Manila.  
**Proposal source:** `manuscript/revised_proposal.typ` on `defense-ready-chapters-123`.  
**Current compiled source commit:** `dc350ce31ab88f59efe1347aad7e9ec358dbe6fa`.  
**Manuscript blob:** `f9a4b72b1bc3029dbe26487fbbbecb83cdaa7f6a`.  
**Typst validation:** [run 47465189187](https://github.com/Afthen/PS1-Research/actions/runs/47465189187) passed with Typst 0.15.1; compiled PDF artifact [15909090635](https://github.com/Afthen/PS1-Research/actions/runs/47465189187/artifacts/15909090635). This confirms compilation and artifact generation for exact source commit `dc350ce31ab88f59efe1347aad7e9ec358dbe6fa` only. The PDF is 55 pages, A4, SHA-256 `3f4d252c7bfecfa6253de6ffa017e59d716241d8cdbe4384316134daf533fa5d`; text extraction confirms the chapters, references, and M-186 correction are present. This is not page-by-page visual review. The resulting PDF is 55 pages, A4; this is metadata/compile evidence, not a page-by-page visual review. The latest source restores normal Typst word spacing (`text.spacing: 100%`); the official course/institution line-spacing, font, margin, and cover requirements are still unconfirmed. Visual inspection remains locked under issue #22.  
**Parent:** [Master Plan #49](https://github.com/Afthen/PS1-Research/issues/49).

## 1. Completion standard

The defense deliverable is **proposal readiness**, not completed construction or final thesis validation. The standard is that the researchers have completed the work that is actionable and relevant to proposing the study this semester, can explain the decisions and methods, can defend the prior-art boundary, and disclose what remains provisional.

Chapters I–III are a mature, revisable baseline. Next-semester facility selection, physical design finalization, fabrication, calibration, pilot work, and experiments may change them. Those tasks stay in the lifecycle plan; they must not be falsely described as already completed or treated as pre-defense prose defects.

### Status vocabulary

- **Written / documentary basis present:** the relevant section or method exists and has been reviewed at the stated textual or calculation level.
- **Pre-defense audit:** work can and should be completed before the Sunday handoff using the current evidence and manuscript.
- **Researcher confirmation:** only the team, adviser, or institution can verify the fact or approval.
- **Next-semester execution gate:** requires a physical resource, external provider, instrument, qualified site review, or experimental data; retain it as a conditional method/holdpoint rather than inventing an answer.

## 2. Chapter-by-chapter audit

### Chapter I — The Problem and Its Background

| Section | Current state | Defense-readiness judgment | Remaining action |
|---|---|---|---|
| Introduction / research context | Present; links WCO handling, conditioning, combustion, steam generation and mechanical output. It acknowledges WCO preheating/atomization and related steam-system prior art. | Written; bounded claim needs final citation/wording check. | Ensure no “first,” architecture-novelty, national-absence, emissions-benefit, or broad deployment claim appears. Keep claims specific to evidence. |
| Theoretical framework | Present; includes viscosity/fuel delivery, atomization, combustion stoichiometry, steam expansion, shaft power and system-input boundary. | Equations and assumptions received a bounded text-level review (M-181); this is not a full numerical design audit. | Recheck equation symbols, units, assumptions and the text that explains them; use the equation walkthrough in the study guide. |
| Conceptual framework | Present as a relationship table linking controlled conditions, atomizer-inlet temperature, and responses. | Proposal-level structure present. | Confirm that the narrative and table agree on one independent factor, primary/secondary outcomes, and the energy boundary. |
| Statement of the Problem / research gap | Present; prior art explicitly defeats broad WCO preheating and integrated waste-oil steam-system novelty. | Researchers' bounded gap is established from the documented accessible-source audit; it is to be challenged at the defense, not pre-approved as a separate adviser gate. | Researchers must be able to explain why the gap is narrow, what prior art already exists, and what evidence limitation remains. Reopen only if authenticated exact prior art defeats it. |
| Research Questions | Five questions cover feedstock properties, power map, efficiency map, supporting responses and the best tested temperature. | Written; maps to the stated objectives. | Check numbering and answerability; RQ5 is an integrative selection question, not a fifth independent factor. |
| Performance-mapping framework | Present; uses shaft-power and efficiency maps over achieved WCO temperature and common brake load. | Written and aligned with the selected configuration-specific engineering-map analysis. | Keep “load sweep” as the common operating sequence, not a second independent research factor. |
| Objectives | General and seven specific objectives are present. | Written; design/fabrication objectives are conditional on verified access and approvals. | Confirm each objective has a matching question, method, measurement and intended output. |
| Scope / delimitations | Present; one traceable commercial WCO source/batch; no generator, multi-feedstock experiment, unsupported emissions or broad deployment claims. | Written; supplier and final test envelope intentionally unselected. | Keep these exclusions consistent in the abstract/title/presentation if those are added. |
| Significance / definitions | Present. The glossary now names “Atomizer-inlet WCO temperature” consistently. | Written. | Check language and institutional style; do not describe proposed benefits as measured outcomes. |

### Chapter II — Review of Related Literature and Studies

| Section | Current state | Defense-readiness judgment | Remaining action |
|---|---|---|---|
| Philippine/local core literature | Eight pursued local studies/reports are organized by technical contribution and limitation. | Bounded 8-local core audit is documented. | Recheck that every row accurately states what the source measured and what it cannot establish. |
| International core literature | Seven pursued international studies are organized by fuel conditioning, atomization, burners and boiler/steam outcomes. | Bounded 7-international core audit is documented. | Recheck source-specific claims, especially any numbers or efficiency values; do not transfer another fuel/system's setpoints or results. |
| Patent and adjacent prior art | Waste-oil/WCO boiler and external-combustion steam-system disclosures are acknowledged outside the 8/7 peer-reviewed core. | Broad system novelty is expressly withdrawn. | Preserve the distinction between patent disclosure, abstract/catalogue lead, full-text study, and experimental validation. |
| Comparative synthesis | Present; compares feedstock, preheating, atomization, steam production, shaft measurement and the complete energy boundary. | Researcher-owned gap is bounded, with inaccessible/unauthenticated leads disclosed. | Ensure the final synthesis says “the researchers establish this bounded contribution” and does not turn missing full text into evidence of absence. |
| References / citation integrity | The current manuscript has 56 bibliography entries; the source-to-claim records cover the 15 core rows and prior formula/theory checks. M-186 corrects the moisture-bound hydrogen branch in the LHV conversion. | Current defense-branch citation-presence check confirms 56/56 bibliography entries are cited and all 56 have claim–evidence-matrix records (M-187); this does not establish sentence-level support. | Complete the focused sentence-level source-support pass on central novelty, methods, legal and numerical claims; the 56-entry citation-presence/orphan check is complete for the current source. Historical 45-entry counts and pre-M-184 provisional-gap language in the chronological audit must remain explicitly marked as historical, not current state. |

### Chapter III — Methodology

| Section | Current state | Defense-readiness judgment | Remaining action |
|---|---|---|---|
| Research design | Present; single-factor temperature treatment, same brake-load sequence, independent run defined as a separate startup–steady-state–shutdown cycle. | Written; appropriately avoids default population inference. | Be able to explain why repeated sensor readings within a run are not independent runs and why the load sweep is not a second factor. |
| Research locale / facilities | Explicitly says the site remains to be selected. | Properly disclosed, but facility must not be represented as secured. | Keep as a next-semester dependency. Do not invent a laboratory or institution. |
| Feedstock selection / preparation | Source-selection criteria and standardized settling, filtration, dehydration, homogenization and storage are described. | Procedure written; actual restaurant/source permission and oil batch remain future execution work. | Keep actual source, quantity and properties as unfilled until confirmed. |
| Feedstock properties | Table defines density, shear-dependent viscosity, moisture, solids, acid value, HHV, LHV, hydrogen and flash point methods. M-186 now distinguishes total as-received hydrogen (including moisture hydrogen) from hydrogen already corrected to exclude it. | Proposal method specified; laboratory suitability/provider and measured values remain open. | Confirm the laboratory's hydrogen reporting convention and exact moisture basis before applying the appropriate dry-basis conversion; no numeric LHV is valid until this is known. |
| System description / apparatus | Functional chain is written. The leading proposal candidate is now a small single-cylinder reciprocating steam engine with reaction-arm brake/dynamometer; impulse turbine remains a conditional alternative. | Stronger proposal-level concept, but no component is selected or available. | Explain the candidate rationale and selection conditions; do not insert assumed ratings, pressure, steam flow or dimensions. |
| Variables / measurements | Independent, dependent, supporting and controlled variables are tabulated. | Written and aligned with the research questions. | Check all labels against the glossary and energy boundary. |
| Research instruments | Measurement types and minimum functions/ranges are described. | Proposal-level instrumentation requirements present; actual models/ranges/calibration unavailable. | Clearly label instruments as required/candidate, not equipment already owned or calibrated. |
| Experimental procedure | Staged design review, characterization, circuit verification, calibration/pilot operation, controlled trials and data screening. | Detailed future procedure present. | Maintain conditional wording for safety approval, equipment access and pilot-derived operating criteria. |
| Data reduction / calculations | Direct torque, speed, shaft power, gravimetric fuel rate, LHV, fuel input, auxiliary input, efficiency and conditional steam balances are specified. M-186 corrects moisture-bound hydrogen treatment in the LHV conversion. | Bounded equation/assumption review exists (M-181), with the new LHV-basis correction pending current-source build verification. | Check common power units and measurement planes; confirm the laboratory's hydrogen reporting convention; do not report boiler heat duty if the required mass/energy balance is unavailable. |
| Performance-map / statistical treatment | Common load curves, per-run results, practical differences and uncertainty; no default p-values or population claim. | Written and consistent with the research purpose. | Explain the engineering-map choice; run count and stability thresholds remain pilot-dependent. |
| Uncertainty / quality control | Covariance-aware equations, uncertainty budget structure, synchronization, steady-state acceptance and validity checks are described. | Documentary framework present; numerical uncertainty values require actual instruments and pilot data. | Do not claim numeric uncertainty or treatment resolution before calibration and pilot measurements. |
| Safety considerations | Detailed pressure equipment, PME/DOLE, relief, low-water/high-pressure trips, exhaust/ventilation, guarding, overspeed and shutdown holdpoints. | Documentary hazard/holdpoint coverage present; no site-specific legal or safety acceptance. | Explain the no-fabrication/no-operation boundary. Actual design responsibility, site risk assessment and permit status are next-semester gates. |

## 3. Research-question traceability check

| Question | Must appear in | Measurement / analysis |
|---|---|---|
| RQ1 — What are the characterized WCO properties? | Objectives 1; Chapter III feedstock methods/instruments | Single batch, documented preparation, validated properties and basis/uncertainty. |
| RQ2 — How does temperature change shaft-power/load performance? | Objectives 2–4; Chapter III research design, variables and procedure | Achieved atomizer-inlet temperature; direct synchronized torque × speed over common brake-load sequence. |
| RQ3 — How does system-input-to-shaft efficiency vary? | Objective 6; Chapter III energy boundary and data reduction | Shaft power divided by every continuing fuel input, included auxiliary real power and any external thermal input, on the same interval. |
| RQ4 — What supporting responses change? | Objective 5; Chapter III measurements/procedure | Fuel consumption, co-fuel, steam flow/state, auxiliary power, stability and exhaust temperature. |
| RQ5 — Which tested temperature produces the greatest valid sustained shaft power? | Objective 7; Chapter III performance-map analysis | Select only among valid tested conditions within approved limits; report corresponding efficiency and uncertainty. |

## 4. Pre-defense critical work — due Sunday, 6 December, 20:00 PHT

1. **Final source/claim audit:** prioritize the bounded gap and central prior-art statements, numeric claims from studies, measurement standards, equations/methods, boiler safety/legal statements, and the citation-to-bibliography reconciliation. A reference appearing in the bibliography is not proof that every claim attributed to it is supported.
2. **Cross-chapter consistency:** verify title/glossary, independent variable location, one-factor hierarchy, RQ/objective mapping, primary/secondary outcomes, all-input energy denominator, steam measurement planes, independent-run definition, and scope exclusions.
3. **Proposal-level architecture and calculations:** explain the functional chain and provisional reciprocating-expander/reaction-arm candidate. Independently check any actual numeric calculations present. Do not create numeric values where the necessary facility/supplier/property inputs do not exist.
4. **Researcher confirmations:** verify authors' names, adviser/recipient, cover date, required institutional template/signatures, and any required submission elements. These are human/institutional facts, not agent-inferable.
5. **Manuscript validation:** a local Typst executable was not present in the inspected runtime. The previous M-184 GitHub Actions attempts failed before hosted-runner allocation (issue #33). A successful build of the current defense branch is not yet evidenced. Try only a valid available compiler/runner path; record exact version, source commit, diagnostics and PDF. Do not call a stale PDF current.
6. **Visual/format review:** issue #22's manuscript-lock procedure still controls visual inspection. A deadline does not itself constitute the researchers' declaration that the manuscript is substantively final. Obtain that declaration before page/layout inspection.
7. **Institutional format confirmation:** the prior Typst source used `text(spacing: 200%)`, which controls word spacing rather than line spacing; this has been restored to `100%` normal word spacing. Typst's official [text documentation](https://typst.app/docs/reference/text/text/) defines this property as word spacing, while [paragraph documentation](https://typst.app/docs/reference/model/par/) identifies `leading` as line spacing. EARIST's official [transparency seal](https://earist.edu.ph/transparency-seal-2025/) lists an **EARIST Research Manual 2015**, but the manual file itself was not exposed on the public [Research Manual page](https://earist.edu.ph/research/research-research-manual/), and no current College of Engineering Project Study template was verified. The team must obtain/confirm the actual course/department template and requirements. `leading: 0em`, Libertinus Serif 12 pt, A4, and 20 mm margins remain implementation choices until confirmed. Do not infer line spacing or font from the 200% typo. Do not perform visual inspection before the issue #22 unlock.
7. **Study package:** complete the chapter guide and oral-question practice; each member explains the research gap, variables, key equations, measurement logic, limitations and their actual contribution in their own words.

## 5. Next-semester work — explicitly not a Sunday pre-defense checklist

- Confirm the host/site, permission, facility inventory, utilities, operator and external-use conditions.
- Select and document the one commercial WCO source and traceable batch; conduct the specified characterization and obtain method-suitable laboratory service.
- Verify the complete fuel pump/filter/line/nozzle circuit in an approved enclosed non-ignition test; then determine feasible T1–T3 from measured properties, circuit capability, safety review and temperature-resolution criteria.
- Select the actual expander, brake/load, boiler, burner, atomizer, pressure boundary and materials from verified maps/nameplates/supplier data. Complete numerical sizing from closed mass/energy balances, not generic efficiencies or copied setpoints.
- Confirm the complete bill of materials and services within the current base-case/all-in budget rules.
- Complete qualified PME design responsibility, DOLE classification/permit/inspection determination, institutional/host permission, site risk assessment and approved commissioning.
- Select and calibrate instruments; establish synchronized acquisition, numerical uncertainty, quantitative steady-state limits, pilot repeatability and independent-run count.
- Fabricate/commission only after approvals; conduct approved trials, preserve raw data, and develop Chapters IV–V.
- Revisit Chapters I–III wherever actual measured properties, selected equipment, pilot results, safety review or the final test protocol changes them.

## 6. What the team must never claim at the defense

- That the system has already been fabricated, commissioned, tested, calibrated, inspected, or approved.
- That a named facility, boiler, expander, restaurant supplier, laboratory, instrument, quotation or in-kind resource is confirmed when it is not.
- That T1–T3, boiler pressure, steam flow, burner rating, output power, or component dimensions are known when they remain conditional.
- That a patent or a prior WCO/steam system does not exist; the general architecture and preheating concept are prior art.
- That the study proves broad environmental benefit, emissions reduction, population-level significance, or performance for all WCO.
- That a bibliography/reference count proves every claim is supported or that team comprehension is established by the written document.

**Completion rule:** Only the final defense-readiness report under Master Plan #49 may state whether the current Chapters I–III package meets the professor's stated final-exam deliverable. The lifecycle research can remain incomplete while the proposal is ready for this defense; those are different acceptance questions.
