<!-- authored-by:assistant -->

# Chapters I–III defense-readiness matrix

**Purpose:** Track the actual Project Study 1 final-exam deliverable: a coherent, evidence-backed, defensible proposal consisting of Chapters I–III for the 9 December 2026 defense.  
**Defense date:** Wednesday, 9 December 2026. **Current candidate branch:** `defense/lean-manuscript-four-member`. The historical 6 December handoff target is superseded.  
**Proposal source:** `manuscript/revised_proposal.typ` on `defense/lean-manuscript-four-member`.  
**Current compiled source commit:** `7c9acd9b3dcf851db060245375936c953698d2d8`.  
**Manuscript blob:** `c71410fed12b75b4835d7e0f9abfda2d1ac5f076`.  
**Typst validation:** [run 47845961008](https://github.com/Afthen/PS1-Research/actions/runs/47845961008) passed with pinned Typst 0.15.1 at the exact manuscript source commit above; artifact [16072035803](https://github.com/Afthen/PS1-Research/actions/runs/47845961008/artifacts/16072035803). The current manuscript is 46 A4 pages (SHA-256 `7172bd07957522f3ec5d3477f0ffdd4d5471ba2cab42af1c30242d671c3f6ca0`); the defense deck is 7 widescreen slides (SHA-256 `c40b3ae29a44444cfd75599f02cf9aba4bc5acd668b4d298670eca812f40e7ec`). All seven grouped coursework PDFs also compiled, including the source-derived Chapter III extract with the root-anchored SVG asset; the coursework generator and workflow remain unchanged. Visual review is authorized by owner record #94, which supersedes historical lock #22; all 46 manuscript pages and all 7 slides were visually reviewed. This does not establish institutional-format compliance.  
**Planning references:** archived former umbrella record [#49](https://github.com/Afthen/PS1-Research/issues/49); standalone rehearsal task [#59](https://github.com/Afthen/PS1-Research/issues/59); course-evidence record [#53](https://github.com/Afthen/PS1-Research/issues/53).
 
## Current candidate status — 7 December 2026

- **Manuscript:** first lean pass completed for the theoretical framework, LHV basis, conditional steam/boiler balance, uncertainty/statistical treatment, and repeated energy-boundary explanation. Current output is 46 A4 pages; page count is not a target.
- **System diagram:** original editable native Typst component `manuscript/figures/proposed-system-schematic.typ`, with literature figure audit and source-to-feature traceability in `quality/system-schematic-source-map.md`. No published figure was copied.
- **Equation record:** `quality/equation-and-lean-audit.md` inventories the original mathematical content and records dispositions and changes.
- **Presentation:** seven slides assign first-response speaking roles to Iman (Member 1), Neil (Member 2), Ernest (Member 3), and Malgapo (Member 4). Timing and explicit handoffs are in `quality/defense-presentation-notes.md`; the role charter is aligned.
- **Build support:** the manuscript imports the native Typst schematic module; the source-synchronized coursework generator invokes its compact layout for the standalone Chapter III extract. Rendered-PDF typography and schematic geometry checks are included in the pinned Typst workflow.
- **Independent challenge:** the current lean candidate has been re-challenged against all 27 existing panel questions plus five new diagram/equation/boundary questions in `quality/adversarial-defense-readiness.md` (M-193). The documentary challenge is complete; Phase 06 remains not passed.
- **Remaining human gates:** all four members must individually understand the entire proposal, confirm their role, and rehearse the 4:55 sequence. The official PS1 template/rubric remains unprovided. Laboratory suitability, hydrogen reporting basis, facility, expander, boiler, burner/atomizer, brake, instrument/calibration, costs, and all site-specific safety/permit approvals remain unresolved.
- **Scope boundary:** no equipment is selected, fabricated, tested, or commissioned. No numerical T1–T3, operating pressure, steam rate, output power, or experimental uncertainty is asserted. This is a proposal, not a validated prototype.

> The source details and earlier completion entries below are historical snapshots. Where their source hashes, page counts, or visual-lock wording differ, this current candidate update governs. Owner visual-review authorization is recorded in issue #94 and supersedes issue #22.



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
| Introduction / research context | Present; links WCO handling, conditioning, combustion, steam generation and mechanical output; acknowledges WCO preheating/atomization and related steam-system prior art. | M-187 confirms citation presence; M-188 found no unqualified first-ever, architecture-novelty, or facility-approval claim. | Researchers must explain the bounded gap, prior art, and limits in their own words; the bounded source-support pass is complete under M-191. |
| Theoretical framework | Present; concise physical explanation of temperature-dependent viscosity/fuel delivery, atomization, combustion, steam expansion, shaft output, and the energy boundary. Theory-only dimensionless and stoichiometric equations are no longer displayed; calculation relations are consolidated in Chapter III. | Current equation/lean audit and exact-source Typst build are recorded under M-192 and `quality/equation-and-lean-audit.md`. | Researchers must explain the physical chain and derive the retained calculation equations; physical design values remain next-semester work. |
| Conceptual framework | Present as a relationship table linking controlled conditions, atomizer-inlet temperature, and responses. | Text-level alignment checked against the research questions and traceability matrix. | Preserve one independent factor; keep the brake-load sweep as a common operating sequence, not a second factor. |
| Statement of the Problem / research gap | Present; prior art explicitly defeats broad WCO preheating and integrated waste-oil steam-system novelty. | Researchers' bounded gap is established from the documented accessible-source audit; it is to be challenged at the defense, not pre-approved as a separate adviser gate. | Researchers must be able to explain why the gap is narrow, what prior art already exists, and what evidence limitation remains. Reopen only if authenticated exact prior art defeats it. |
| Research Questions | Five questions cover feedstock properties, power map, efficiency map, supporting responses and the best tested temperature. | Numbering and objective/method traceability checked. | Explain that RQ5 integrates the power/efficiency maps; it is not a fifth independent factor. |
| Performance-mapping framework | Present; uses shaft-power and efficiency maps over achieved WCO temperature and common brake load. | Written and aligned with the selected configuration-specific engineering-map analysis. | Keep “load sweep” as the common operating sequence, not a second independent research factor. |
| Objectives | General and seven specific objectives are present. | The objective-to-RQ/method/measurement crosswalk is recorded in the traceability matrix. | Preserve conditional language for design/fabrication objectives; do not present future work as completed. |
| Scope / delimitations | Present; one traceable commercial WCO source/batch; no generator, multi-feedstock experiment, unsupported emissions or broad deployment claims. | Written; supplier and final test envelope intentionally unselected. | Keep these exclusions consistent in the abstract/title/presentation if those are added. |
| Significance / definitions | Present. The glossary now names “Atomizer-inlet WCO temperature” consistently. | Written. | Check language and institutional style; do not describe proposed benefits as measured outcomes. |

### Chapter II — Review of Related Literature and Studies

| Section | Current state | Defense-readiness judgment | Remaining action |
|---|---|---|---|
| Philippine/local core literature | Eight pursued local studies/reports are organized by technical contribution and limitation. | Bounded 8-local core audit is documented. | Recheck that every row accurately states what the source measured and what it cannot establish. |
| International core literature | Seven pursued international studies are organized by fuel conditioning, atomization, burners and boiler/steam outcomes. | Bounded 7-international core audit is documented; adjacent Saputro (2026) is explicitly not a core RRL row and its inaccessible numerical outputs are not used as benchmarks. | Preserve source-specific limitations; do not transfer another fuel/system's setpoints or results. |
| Patent and adjacent prior art | Waste-oil/WCO boiler and external-combustion steam-system disclosures are acknowledged outside the 8/7 peer-reviewed core. | Broad system novelty is expressly withdrawn. | Preserve the distinction between patent disclosure, abstract/catalogue lead, full-text study, and experimental validation. |
| Comparative synthesis | Present; compares feedstock, preheating, atomization, steam production, shaft measurement and the complete energy boundary. | Researcher-owned gap is bounded, with inaccessible/unauthenticated leads disclosed. | Ensure the final synthesis says “the researchers establish this bounded contribution” and does not turn missing full text into evidence of absence. |
| References / citation integrity | The current manuscript has 56 bibliography entries; the source-to-claim records cover the 15 core rows and prior formula/theory checks. M-186 corrects the moisture-bound hydrogen branch in the LHV conversion. | Current defense-branch citation-presence check confirms 56/56 bibliography entries are cited and all 56 have claim–evidence-matrix records (M-187); this does not establish sentence-level support. | Bounded sentence-level source-support pass is complete for current proposal claims (M-191): 8/7 core RRL, prior art, method-source scope, LHV basis, and legal/safety holdpoints were reconciled to the evidence matrix. Remaining action is researcher comprehension and disclosure of source-access limits, not adding unsupported detail. |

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
| Data reduction / calculations | Direct torque/speed shaft power, gravimetric fuel rate, as-received LHV basis, all-input efficiency, conditional steam balances, and covariance-aware uncertainty are specified. | Current equation inventory, LHV consolidation, and exact-source Typst build are recorded in M-192 and `quality/equation-and-lean-audit.md`. | Confirm laboratory method suitability and exact hydrogen basis before numeric LHV; omit boiler heat duty if the required mass/energy balance is unavailable. |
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

1. **Source-support pass:** complete at the accessible-source/evidence level under M-191. The 8/7 core RRL, prior-art boundary, method-source scope, LHV basis, and legal/safety holdpoints were reconciled to the evidence matrix. Citation presence is complete (56/56) under M-187. Researchers must still understand source limitations; do not transfer another fuel/system's setpoints or results to this WCO prototype.
2. **Cross-chapter reconciliation:** the current source-level checks align title/glossary, atomizer-inlet independent variable, one-factor hierarchy, five RQs/seven objectives, primary/secondary outcomes, all-input energy denominator, steam measurement planes, independent-run definition, and scope exclusions. Recheck only if a source change alters one of these relationships.
3. **Researcher comprehension:** use the full [study guide](defense-study-guide.md) and [quick reference](defense-quick-reference.md). Each member must explain the research gap, variables, equations, measurement logic, limitations, and their own contribution in their own words.
4. **Researcher/institution confirmation:** verify author names, adviser/recipient, signatures, cover requirements, citation style, and the actual PS1/College of Engineering template. These are human/institutional facts, not agent-inferable.
5. **Manuscript build:** current defense source commit `b28645eda8768dcca04e081f17e131fcf47d1fda` passed pinned Typst 0.15.1 in [run 47466693507](https://github.com/Afthen/PS1-Research/actions/runs/47466693507); artifact [15909167709](https://github.com/Afthen/PS1-Research/actions/runs/47466693507/artifacts/15909167709) is the 55-page A4 PDF. This verifies compilation/text extraction only. The distinct lifecycle M-184 source on `research-hardening` remains blocked under issue #33; do not conflate the two builds.
6. **Visual/layout review:** issue #22's manuscript-lock procedure still controls visual inspection. A Sunday deadline or assistant judgment does not constitute the researchers' explicit declaration that the manuscript is substantively final. Obtain that declaration before page/layout inspection.
7. **Institutional format confirmation:** EARIST's official [Transparency Seal](https://earist.edu.ph/transparency-seal-2025/) links the **EARIST Research Manual 2015** at [the official PDF URL](https://earist.edu.ph/wp-content/uploads/2016/11/EARIST-RESEARCH-MANUAL-2015.pdf). The link is identifiable, but retrieval failed in this inspection session and the public [Research Manual page](https://earist.edu.ph/research/research-research-manual/) does not expose the manual text. No current College of Engineering PS1 template was verified. Obtain the actual course/department template. `leading: 0em`, Libertinus Serif 12 pt, A4, and 20 mm margins remain implementation choices, not verified requirements. Typst `text.spacing: 100%` is normal word spacing, not line spacing; do not infer the required line spacing from the former 200% typo.
8. **Final handoff:** reconcile the study materials to the exact source version and give the team the complete PDF/source/guide package by Sunday 20:00 PHT, leaving 7–8 December for study and essential corrections.
9. **Classroom activity crosswalk (issue #53):** The visible Activity 1 screenshot shows only a 100-point “GANTT Chart” task title, with no instructions or chart. Provisional default: keep it as a separate course deliverable; add a project schedule to the paper only if the full rubric or official PS1/College of Engineering template requires it, and place it where that format specifies. Activity 3 asks about the product problem/target market, prototype-success expectations, and selected-audience feedback. Those prompts do not align with the approved single-factor WCO-temperature / direct-shaft-power experiment; do not add market research, audience trials, or feedback-based evaluation to Chapters I–III. The existing Significance section already identifies relevant beneficiaries, while technical success is defined through the research outcomes and approved operating/measurement limits. Obtain the complete activity instructions/rubric before final course-requirement sign-off.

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

**Completion rule:** A defense-readiness conclusion must be grounded in researcher/team confirmation and institutional requirements actually supplied; document it in `PROJECT_CONTEXT.md` with evidence links. Rehearsal and delivery feedback remain tracked in standalone task #59. The lifecycle research can remain incomplete while the proposal is ready for this defense; those are different acceptance questions.


## 8 December 2026 — Native Typst figure and typography regression correction

The active manuscript candidate replaces the prior SVG with the native Typst module `manuscript/figures/proposed-system-schematic.typ`. The full manuscript uses its spacious layout and generated Chapter III uses the compact layout; both retain the same process paths, measurement planes, synchronized channels, energy boundary, caveats, caption, and literature citations. The source-to-feature map is authoritative for the detailed traceability.

The cover-title wrap defect was traced to a 6 pt baseline interval inside an inline bold text run. It is now a paragraph block with explicit 16 pt leading. The institutional masthead is four fixed 14 pt rows, with zero inter-row spacing and logo frames measured from the resulting block. The four lines use one consistent face/weight so line metrics remain uniform; the supplied straight quotation marks are preserved.

Pinned Typst 0.15.1 run [#48014509345](https://github.com/Afthen/PS1-Research/actions/runs/48014509345) passed at candidate head `b9e494c4eafc67d1cceaeffff3d1717e666ea451`; artifact [#16147505178](https://github.com/Afthen/PS1-Research/actions/runs/48014509345/artifacts/16147505178). The new Poppler-backed PDF geometry gate verifies the masthead, wrapped title, both schematic pages, and Chapter III caption/footer clearance. Page-scale visual review covered the title page, manuscript Figure 1, generated Chapter III Figure 1, and a dense unaffected body-text page. No clipping or text collisions were observed. This does not establish institutional-format acceptance.
