# PS1-Research — Master Execution Plan

**Purpose:** Maintain the complete research-development lifecycle as a durable, recursively decomposable work plan. This is an execution-control document, not a chat transcript.  
**Canonical project state:** `PROJECT_CONTEXT.md`  
**Active development branch:** `research-hardening`  
**Baseline:** `main`, PR #1 merged  
**Last reconciled:** 2026-12-02

## Current phase status — 2 December 2026

| Phase | Status | Current position |
|---|---|---|
| 00 — Repository baseline | In progress | PR #1 baseline merged; development branch remains unmerged; rolling inventory/cost gate open. |
| 01 — Research specification | In progress | Shaft-output contract and 2× budget objective recorded; facility, expander, operating envelope, and adviser approval unresolved. |
| 02 — Manuscript forensic audit | In progress | Initial audit exists; major scope/method and evidence defects remain. |
| 03 — Engineering defensibility | Blocked / in progress | Safe apparatus, facility access, mass-flow control, expander, torque/speed chain, uncertainty, and PME/DOLE route are unverified. Issue #15 is the researcher-side facility blocker. |
| 04 — Literature/evidence integrity | In progress — active | 8 local / 7 international core RRL and 33 bibliography entries retained; source-to-claim verification and final gap decision remain open. |
| 05 — Prose/authorship | In progress | Initial audit and targeted Chapter II revision exist; post-revision review and author confirmation remain. |
| 06 — Adversarial examination | In progress | S0/S1 findings remain; exit criteria not passed. |
| 07 — Final document production | Deferred | No further visual checks or layout fixes until the manuscript is final and explicitly locked (issue #22). |
| 08 — Integrated acceptance | Not started / blocked by prior gates | Final acceptance and defense readiness cannot pass before Phases 03–07. |

**Completed subitems** are shown with strikethrough in the phase task lists below. A phase is not complete merely because some subitems are complete; its exit criteria must pass. The active work sequence is Phase 04 evidence/gap verification alongside non-visual Phase 03 feasibility work, then the coherent manuscript rewrite and Phases 05–06. Phase 07 visual production is held until final lock.

## Mission

Produce a technically defensible, properly cited, internally consistent, academically credible mechanical-engineering research manuscript, together with an organized and reproducible research repository and a defensible thesis presentation.

The repository, research contract, source evidence, calculations, experimental method, manuscript, and defense must describe the same research. The manuscript is a verified expression of the research contract—not an independent source of truth.

## Governing research contract

- **System:** Controlled WCO combustion integrated with a pressure-rated boiler and a steam expander delivering measurable mechanical shaft power to a brake/dynamometer load.
- **Paper scope — Approach A:** One traceable, characterized commercial WCO source/batch; a controlled experiment.
- **Machine scope — Approach B:** The prototype may be designed with adaptable fuel-conditioning and delivery provisions, but capability must not be represented as experimentally validated unless tested.
- **Sole experimental factor:** WCO temperature immediately upstream of the burner atomizer.
- **Primary outcomes:** Brake/shaft power and overall fuel-to-shaft system efficiency.
- **Energy boundary:** Include external auxiliary electrical energy for all equipment inside the declared boundary.
- **Useful output:** Mechanical shaft power from a small steam expander/engine under an applied load. A generator is excluded. Expander type and load point remain to be selected.
- **Exclusions:** No unsupported emissions claims, no multi-feedstock experimental comparison, no arbitrary treatment temperatures, and no claims of fabrication, testing, certification, or regulatory compliance before evidence exists.
- **Safety:** Pressure-equipment classification, design, permits, inspection, testing, and professional responsibility require qualified PME and DOLE determination. No pressure-vessel fabrication or firing test before the applicable safety/regulatory route is established.

Changes to this contract require an explicit researcher decision and reconciliation in `PROJECT_CONTEXT.md`.

## Mission architecture and work breakdown

Each phase is recursively decomposable. A child task may be decomposed further whenever it contains multiple independent evidence or verification requirements. Every task must have an observable completion criterion; editing a file alone is not completion.

### Phase 00 — Repository and research baseline

**Objective:** Establish a recoverable, traceable baseline before modifying research content.

- **00.1 Access and state:** Confirm repository identity, permissions, default branch, active branches, PRs, issues, recent commits, and workflow state.
- **00.2 Inventory:** Enumerate all files; identify authoritative sources, supporting evidence, historical records, generated outputs, temporary artifacts, and uncertain files.
- **00.3 Provenance:** Identify the original proposal, current manuscript source, historical discussion, source PDFs, and derivative transcriptions.
- **00.4 Branch reconciliation:** Compare development branches with `main`; identify unique changes, conflicts, and recoverable work.
- **00.5 Disposition:** Assign each file a reasoned treatment: preserve, organize, archive, replace after verification, or remove only when proven obsolete/reproducible.
- **00.6 Baseline report:** Record the authoritative manuscript, branch strategy, known defects, and safe consolidation plan.
- **00.7 Inbox intake and scheduling:** Read every new researcher issue and its full comment thread, acknowledge it, classify its priority/dependencies, and place the requested work into the appropriate existing phase/subphase with a concrete deliverable and acceptance criterion. Do not immediately abandon the active task to execute a newly received low-level issue; queue it in the plan and resume work in phase order. Reprioritize only when the issue is explicitly blocking, creates a safety/validity dependency, or the researcher explicitly directs a priority change.
- **00.8 Cost baseline and facility inventory:** Maintain a PHP research-cost dashboard in `README.md` and a sourced line-item register in `quality/research-cost-estimate.md`. Separate confirmed prices/fees, provisional allowances, supplier quotations, and in-kind institutional resources. Audit EARIST laboratory/workshop inventory, calibration status, serviceability, access, and operating limits before assuming equipment is available or pricing purchases. Update the estimate whenever the design, inventory, test plan, or quotations change.
- ~~**00.10 Branch inactivity notifications (researcher issue #23):** Implemented `.github/workflows/branch-inactivity.yml` (commit `d858071e61100f8699a8e92995f8183c027cd4c5`). Every branch push waits 120 seconds, verifies the pushed SHA remains branch head, and posts one deduplicated notification to issue #23. A five-minute scheduled all-branch fallback and manual bootstrap scan are included; scheduled execution requires the workflow to be merged to default branch `main`. No branch is modified or deleted. Runtime notification verification remains pending the first eligible workflow run.~~
- ~~**00.9 Dashboard readability (issue #20):** Keep `README.md` as a scannable project dashboard, not a duplicate narrative report. Present current status, hard constraints, blockers, key metrics, and next action in compact tables/bullets; move detailed prior-art descriptions, methodology caveats, and cost assumptions to their linked authoritative registers. Preserve traceability and do not remove substantive evidence. **Complete:** README condensed into a short status table, decision/budget summaries, priorities, and links to authoritative registers; full source detail remains in supporting files.~~

**Exit criteria:** Every relevant file has a known purpose and provenance; all useful branch work is accounted for; no source material is destroyed or silently discarded.

**Current status:** Baseline consolidation PR #1 is merged. The active `research-hardening` branch contains substantial additional work and remains unmerged. The branch inventory and comparison are established; final branch consolidation is pending review and acceptance. Issue #14's requested initial PHP dashboard and partial estimate were delivered and the researcher closed the issue. Rolling cost/resource reconciliation remains part of Phase 03.11; the EARIST inventory and all-in prototype budget remain unverified.

### Phase 01 — Research specification and traceability

**Objective:** Establish one explicit research contract and prove that every objective can be measured.

- **01.1 Research identity:** Finalize the working title, engineering problem, research gap, general objective, specific objectives, research questions, and hypotheses if appropriate.
- **01.2 Scope:** Define the system boundary, feedstock source/batch, independent variable, dependent variables, controlled variables, limitations, and exclusions.
- **01.3 Variable operationalization:** Specify sensor locations, measurement units, treatment definitions, control tolerances, data-reduction equations, and acceptance conditions.
- **01.4 Traceability graph:** Link problem → gap → objectives → questions → variables → apparatus/method → measurements → analysis → conclusions.
- **01.5 Decision register:** Separate confirmed researcher decisions, evidence-backed facts, candidate designs, assumptions, and unresolved external approvals.

**Exit criteria:** No objective lacks a corresponding measurement; no measurement lacks a method and instrument; no conclusion exceeds the evidence; every unresolved decision has an owner or external dependency.

**Current status:** The researcher has explicitly selected mechanical shaft power under a measured brake/dynamometer load as the useful end-use and excluded a generator (issue #13). The revised contract is recorded in `PROJECT_CONTEXT.md`. Issue #16's decision is implemented and closed: maximize sustained measured shaft power under the 2× budget safety factor. The numerical maximum remains blocked by issue #15's unverified facility/expander chain. The agent-selected conservative working interpretation sets the base-case all-in estimate at ≤₱20,000 against the absolute ₱40,000 cap. Expander type, actual feasible output, load point, pressure/temperature envelope, facility, feedstock supplier, and qualified safety route remain unconfirmed.

### Phase 02 — Manuscript forensic and alignment audit

**Objective:** Understand the existing manuscript before revising it.

- **02.1 Source reconstruction:** Identify all Typst entry points, imports, assets, bibliography entries, generated content, and source dependencies.
- **02.2 Syntax-aware extraction:** Separate prose, headings, tables, captions, equations, citations, and document markup without losing technical meaning.
- **02.3 Structural review:** Check chapter organization, argument progression, repetition, contradictions, terminology, missing explanations, and unsupported assertions.
- **02.4 Technical review:** Check physical correctness, dimensional consistency, thermodynamics, mechanical-engineering relevance, units, assumptions, and terminology.
- **02.5 Contract alignment:** Trace every substantive manuscript claim and planned procedure to the research contract.
- **02.6 Finding register:** Record exact location, severity, objection, evidence, correction, scope impact, and verification procedure.

**Exit criteria:** All material defects are recorded and prioritized; the manuscript does not promise experiments, results, capabilities, or approvals outside the research contract.

**Current status:** Initial forensic and adversarial audit exists and has been expanded during hardening. Significant methodological and source-verification findings remain open.

### Phase 03 — Experimental and engineering defensibility

**Objective:** Establish that the proposed machine and experiment are physically possible, measurable, repeatable, and safe.

- **03.1 Fuel characterization:** Define traceable collection, batch handling, conditioning, sampling, and laboratory methods for relevant WCO properties. Confirm each method is suitable for the actual waste-oil matrix.
- **03.2 Fuel delivery:** Engineer a candidate mass-flow-control architecture; assess pump type, temperature/pressure/material compatibility, feedback, load-cell range/resolution, calibration, and independent gravimetric verification.
- **03.3 Burner and combustion:** Define atomizer/burner selection, fuel conditioning, air supply, ignition, chamber geometry, flame stability indicators, and operating controls.
- **03.4 Boiler and heat transfer:** Establish design requirements, heat duty, capacity, operating envelope, materials, heat-transfer surface, pressure boundary, and engineering calculations.
- **03.5 Steam/expander measurement:** Define steam mass-flow and state/quality measurement where required; select the steam expander; measure shaft torque and speed with a calibrated dynamometer/torque transducer; derive brake power. Pressure and saturation temperature alone do not identify wet-steam quality.
- **03.6 Energy boundary:** Inventory WCO chemical-energy input, brake/shaft power output, and all auxiliary electrical loads; account for water/steam mass balance, blowdown, venting, leakage, and inventory changes; prevent double-counting recovered heat.
- **03.7 Instrumentation:** Specify range, accuracy, resolution, calibration/verification, acquisition interval, repeatability, and traceability.
- **03.8 Uncertainty:** Build an uncertainty budget and propagate uncertainty through WCO mass flow/LHV, torque, speed, brake power, auxiliary power, and fuel-to-shaft efficiency; include steam state/flow uncertainty for any subsystem analysis.
- **03.10 Cost/equipment feasibility:** Maintain the conditional PHP estimate in `quality/research-cost-estimate.md`. Do not procure pressure equipment before checking the EARIST Thermal Power Plant Trainer lead and actual ME laboratory inventory; researcher verification is tracked in issue #15. ISAT U catalogue-only retrieval issue #17 was closed without researcher action because the institution is in Iloilo and the group is in Manila. Replace planning allowances with dated quotations after the expander, load point, and pressure envelope are selected.
- **03.9 Experimental design and data analysis:** Define steady-state criteria, independent trial, randomization/blocking, and measurement uncertainty. Calculate brake power and fuel-to-shaft efficiency from each run's measured quantities; report individual results, repeatability, propagated uncertainty, and response-versus-measured-temperature plots. Do not require ANOVA, p-values, multiplicity correction, or a generic power-analysis sample size by default. Formal inference is optional only if the final question requires population-level generalization and the independent-run design supports it.
- **03.11 Safety and regulation:** Obtain qualified PME review and DOLE determination of classification, applicable code, permit, fabrication, inspection, pressure testing, operating controls, and emergency provisions.
- **03.12 Cost and resource reconciliation:** Convert the selected apparatus and validated measurement plan into a bill of materials; mark each item as confirmed EARIST in-kind resource, rental/service, purchase, fabrication, or external test. Obtain dated quotations and calibration fees, add trial-dependent consumables/operating costs, and reconcile the total against the README budget dashboard. Do not estimate pressure equipment or safety-critical components from generic online listings.

**Exit criteria:** The complete apparatus and test method are specified with validated measurement capability and uncertainty; statistical choices are justified; all legal/professional safety hold points are cleared before fabrication or operation.

**Current status:** Detailed methodology recommendations and a shaft-power measurement plan exist. Fuel mass-flow control, numerical maximum-power determination (blocked by facility/equipment verification in issue #15), expander selection, torque/speed instrumentation, steam-state measurement, and pressure-equipment safety validation remain unresolved. The optimization objective and 2× budget rule were recorded and closed in issue #16. The former 50 W minimum / 50–90 W envelope is superseded. The 2× safety factor means a conservative ≤₱20,000 base-case all-in estimate and ≤₱40,000 risk-adjusted total; current partial service allowances already consume most or all of that base budget. The cost register identifies a ₱10,740 one-point external characterization/calibration baseline and a provisional three-point viscosity-screening scenario of ₱12,420 before reserve / ₱14,283 with 15% reserve. A further expanded calibration scenario is ₱22,994.25. Under the 2× rule, the base-case all-in limit is ₱20,000: the ₱14,283 three-point service allowance leaves only ₱5,717 for all remaining work, while the ₱22,994.25 expanded calibration scenario exceeds the base-case limit by itself. Use verified in-kind instruments and calibrate only missing channels, but do not omit measurements required for valid efficiency claims. ITDI must confirm whether Brookfield viscosity fees apply per temperature point. Both scenarios exclude the prototype and all unquoted equipment. EARIST instrument availability remains unknown. A conditional combined separating-and-throttling calorimeter method is specified, but the actual pressure/quality range, sample-line design, instruments, uncertainty, and PME/DOLE approval are still required. Sample-size sensitivity is documented, but the actual n remains blocked on pilot variance and practical effect. These are not to be converted into assumed capabilities.

### Phase 04 — Literature review and evidence integrity

**Objective:** Establish a balanced, current, source-faithful literature review and a defensible research gap.

- **04.1 Search protocol:** Record databases/repositories, search strings, search dates, inclusion/exclusion criteria, and local/international classification.
- ~~**04.2 Recency and balance:** Enforce the researcher's rule that Philippine/local RRL records outnumber international records and no RRL study is older than ten years relative to the proposal date. Recalculate after every material RRL edit.~~
- **04.3 Lineage deduplication:** Count a thesis/article or preprint/article lineage once when it represents the same underlying project.
- **04.4 Source authentication:** Verify publication existence, authors, title, date, venue, DOI/URL, institutional provenance, and source version.
- **04.5 Full-text inspection:** For each substantive claim, locate the actual passage, method, table, figure, or result. Clearly label abstract-only, catalogue-only, restricted, and unverified evidence.
  - ~~**04.5.1 USM-KCC thesis lead (M-21):** Public-source search is exhausted; no authenticated official record or full text was found. The only copy is a 23-page third-party research-outline upload with contradictory institution/course metadata. The researcher cannot contact USM. Exclude it from the RRL, bibliography, and technical claims; retain it only as an internal unresolved prior-art risk. Do not cite the mirror or claim no similar work exists.~~
  - ~~**04.5.2 ISAT U local thesis records:** Public-source retrieval is exhausted. Gaitan et al. (2024), *Pressurized Used Cooking Oil Stove* (call no. 0910 G144 2024), remains catalogue-only; attribute no technical findings. Balandra et al. (2023) (call no. 0909 B171 2023) remains an unclassified used-oil burner record; fuel type is unknown. No researcher contact is requested (issue #10 closed). The separate ISAT U measurement-apparatus catalogue leads are also inaccessible through researcher travel; issue #17 was closed without action after the researcher confirmed the distance is impractical. Keep them catalogue-only.~~
  - **04.5.3 UNTAG Cirebon 2025 thesis clusters:** Public institutional abstracts/indexes have been located for WCO-preheater records by Wibowo and Marwanto, with Purnomo index-only; full texts remain unavailable. Adjacent mini-PLTU records by Wiguna, Komaruddin, and Subagja are also identified, but their possible shared project lineage is unresolved. A separate 2024 UPS Tegal Mechanical Engineering thesis by Nur Yasin describes an LPG-fired boiler/steam generator; its abstract's 100 psi internal-pressure / 17 psi operating-pressure statements are ambiguous, and its ASME/safety claims are not independently verified. Keep it as internal Indonesian boiler-design context, not WCO prior art or a design benchmark. Compare authenticated full texts if they become publicly available; do not count overlapping records as independent studies or infer technical details beyond the accessible abstracts.
  - **04.5.4 WCO external-combustion steam-engine patent (S1):** Two pre-cutoff patents defeat system-architecture novelty: Bassett, US8344528B2/WO2011003032A2 (priority 2009), defines food-industry vegetable oils within waste-oil scope and discloses atomized/preheated waste-oil combustion, Rankine/external-combustion mechanical-power conversion, condenser/recirculation, and generator coupling; Thillen, WO2012178081A1 (priority 2011; US family US20130001957A1/US9488367B2), expressly lists WCO and describes a 120–160 °C fuel preheater, atomizer/compressor, coil steam generator, piston engine, crankshaft, condenser/recirculation, and generator. Both are patent disclosures, not WCO-specific experimental validation. Retain internal prior art only; narrow the candidate contribution to controlled measured WCO inlet-temperature effects on direct brake/shaft power and auxiliary-inclusive fuel-to-shaft performance. The manuscript still describes steam as final output and excludes a steam engine; full-system scope revision is required only after Phase 04 and facility gates.
  - **04.5.5 Gap-validation gate (researcher issue #11):** Treat the research gap as a falsifiable hypothesis. The formal audit is `quality/gap-validation-audit.md`; dated queries and source dispositions are in `quality/source-search-log.md`. Verified prior art already covers WCO preheating-temperature/pressure effects on atomization (Wirawan et al., 2017), pressurized WCO stove water-boiling (Ali, 2024; Sjaffriadi & Sasongko, 2011, pre-cutoff only), and preheated WCO stove steam production in an open-vessel WBT (Sudarno et al., 2025). Do not claim any of these broad elements as novel. The researcher has now selected mechanical shaft power under an applied brake/dynamometer load as the useful end-use and excluded a generator (issue #13). The revised candidate is measured burner-inlet WCO temperature versus brake/shaft power and overall fuel-to-shaft efficiency at a defined load, with controlled WCO mass flow and auxiliary energy included. Saputra (2015) is pre-cutoff Indonesian design-level prior art for a kerosene/WCO-blend mini steam-power plant (the abstract says literature study/design and does not establish physical testing or shaft-power measurement); the PNJ waste-burner/steam-turbine study by Alit et al. (2022), Indonesian mini-PLTU/steam-engine prototypes, and patent disclosures including US6694928B2, JP2004144073A, JP2004190935A, JP2006097671A, JP2007186574A, JP2007291248A, JP2009079082A, and JP4148847B2 also exist. The candidate gap is therefore narrower than a generic WCO mini steam plant and remains provisional until the source universe, closest inaccessible leads, expander feasibility, and measurement boundary are resolved. Two additional Philippine-adjacent leads remain unauthenticated: the March 2026 TUP–Visayas rice-husk Tesla-turbine thesis copy (RPM only; no brake torque/power) and the 2024/2025 MMSU localized dynamometer thesis copies (Prony brake/load cell, but no official final record and a torque-arm/calibration discrepancy). Keep both internal-only; do not cite/count or use their numerical data. Alit et al. (2022, PNJ) remains internal prior art, not a core-RRL replacement: it uses paper waste with biodiesel auxiliary fuel, and its 421.011 W is an enthalpy-rate calculation rather than measured shaft power; the related thesis's 37 W actual-power method is inaccessible. Retain Gad et al. (2021) because its full paper directly characterizes WCO/diesel-blend spray and combustion in an industrial boiler. Weerasinghe and Hounsham (2017) is a full-text-inspected methods citation for inline torque transduction, encoder speed, synchronized acquisition, condensate-based mass flow, and wet-steam quality assessment; use in Chapter III if needed, not as an additional Chapter II row or core RRL count. The expander type and pressure/temperature envelope are engineering decisions, not novelty choices. If exact prior art is found, pivot before fabrication; do not defend a failed gap through cosmetic wording.
  - ~~**04.5.6 Lean RRL/source-pursuit gate (researcher issue #12):** Every Chapter II source must materially support the problem, design, variable, method, measurement, safety, performance comparison, or gap. Prefer full-text pursuit; abstract-only sources may be acknowledged briefly only when essential to avoid a false novelty claim, with their access level explicit and no unsupported technical claims. Catalogue-only/unverified sources remain in internal audits. Remove repetitive, tangential, or unpursued sources; do not pad to satisfy the local-majority count. Keep every RRL row and bibliography entry traceable to actual in-text use; report the true evidence-base balance after pruning. **Status: Verified for the current 8/7 core RRL and 33-entry bibliography; re-open only if new source evidence materially changes the review.**~~
  - ~~**04.5.7 Mini-expander shaft-power prior art:** Full-text screened Yani et al. (2018), Chore et al. (2017), and Marbun et al. (2025). Mini steam engines/turbines and low-pressure steam-to-electricity systems are prior art; the available small-system power data are electrical-only or internally inconsistent. No reliable continuous shaft-power map for the intended WCO system is established. Do not claim first mini steam plant/steam engine/shaft-power measurement; do not use the reported 39.52 W or 6.1 W as a design target. See `quality/gap-validation-audit.md` and `quality/claim-evidence-matrix.md`.~~
  - ~~**04.5.8 PNJ/Badak LNG waste-burner steam-turbine cluster:** Full PNJ proceedings paper reviewed; it reports 421.011 W as ṁΔh, not measured shaft output, with 10 barg/0.886 g/s. Related thesis abstracts describe WCO-derived biodiesel and a steam-ejector/waste-burner project; technical chapters are restricted and the records are one likely project lineage. Essential contextual prior art; do not claim first waste-burner steam turbine or first WCO-derived-biodiesel steam-power system. Raw WCO direct firing and direct torque × speed remain the distinction.~~
- **04.5.9 Abstract-only WCO-biodiesel boiler/brake-power lead (M-83):** Hussain and Singh (2022), *Journal of Biofuels*, 13(1), 28–38, DOI 10.5958/0976-4763.2022.00004.6, report WCO-derived biodiesel/petroleum-diesel blends used in a boiler and mention load-versus-brake-power plots. Full text is not accessible; the abstract does not identify the prime mover or power-measurement point. Do not infer a boiler-to-shaft/steam-expander system. Keep internal-only and outside the 8/7 RRL and bibliography pending full-text verification.
  - ~~**04.5.10 Pepito et al. (2026) local burner/WBT boundary (M-84):** Full text confirms ethanol-derived WCO biodiesel, not raw WCO, in a forced-draft commercial burner with an open-vessel WBT. The reported 19.46% fuel-only efficiency excludes the nominal 35.3 W blower input; actual electrical draw is not measured. The paper's SFC definition and zero-HC/complete-combustion inference require qualification. Retain in the 8-local core RRL as context, but do not use its efficiency as a validated benchmark or imply auxiliary-inclusive performance.~~
  - ~~**04.5.11 Siricharoenpanich et al. (2026) steam-data qualification (M-85):** A direct used-vegetable-oil/crude-glycerol boiler steam-generation comparator. Full text shows a 3 kg WBT method versus 6 kg Table 6 mass totals, 100 °C saturation enthalpies paired with 112–115 °C reported steam temperatures, no reported pressure, and an unexplained 6.0–6.1 m³/min steam-flow method. Acknowledge the system as prior art, but do not use its quantitative steam state/flow/efficiency as validated benchmarks.~~
  - ~~**04.5.12 Simpao et al. (2026) local raw-WCO burner emissions (M-86):** Retain as a local WCO/WBT prior-art comparator. Its CO sensor is specified at ±100 ppm while reported means are 8.4–16.2 ppm; 15-minute PM samples are compared with 24-hour WHO values; and 19.8% is misclassified against its own tier table. Do not use its CO/WHO/tier claims as valid quantitative evidence.~~
  - ~~**04.5.13 Sudarno et al. (2024) preheater geometry (M-87):** Full text identifies used motor-vehicle oil, not WCO, and compares preheater geometries rather than measured inlet-temperature levels. Keep as internal adjacent preheating prior art; do not count in the core RRL or treat its reported 9.76 percentage-point change as a relative percentage gain.~~
  - ~~**04.5.14 Fernanda et al. (2026) steam-jet waste-oil burner (M-88):** Full issue PDF describes a used-motor-oil-fired steam jet to induce combustion airflow, but it is design-only and contains major heat-duty/fuel-rate/pressure-vessel calculation inconsistencies. Acknowledge steam-jet waste-oil burner prior art; do not treat the calculations or safety claims as validated.~~
  - ~~**04.5.15 Sumarna et al. (2026 online) sealed steam thermal-core experiment (M-89):** Full PDF reports used-lubricating-oil pool combustion with a sealed steam core at 1.0–2.0 bar. It varies steam-core pressure, not WCO inlet temperature, and has no steam flow or shaft output. Keep internal-only; do not adopt its 2 bar point as a safe design target.~~
  - ~~**04.5.16 Firiski et al. (2024) built steam-pressure used-oil burner (M-90):** Full article and matching UNESA thesis lineage confirm a built used-motor-oil burner with sealed steam tube, 2.5 bar stated pressure, and nozzle-hole WBT. Its flow, boiler-volume, wall-thickness, and raw trial-average calculations are severely inconsistent. Acknowledge the concept; do not adopt its design values or safety claims.~~
  - ~~**04.5.17 Nugroho et al. (2021) raw-WCO steam-assisted burner (M-91):** Full text confirms raw WCO and used motor oil in a preheated, steam-assisted pressure stove with nozzle variations and WBT. The 2022 same-author version is a duplicate lineage; 2021 JMIO is the valid citation. WBT times conflict and no numeric preheat/flow/pressure data are given. **Disposition:** screened but not selected for the core because steam is a combustion aid, not measured useful steam, and operating data are incomplete/inconsistent. Asmoro (2025) remains in the 7-source international core because its measured auxiliary electrical consumption supports the revised energy-boundary method. No eighth international row is added.~~
  - ~~**04.5.18 Citation/reference consistency:** Complete for the current 33-entry manuscript bibliography. All 33 entries have in-text use after normalizing institutional abbreviations and grouped/multi-author citations. This confirms citation presence only; technical claim-to-source verification remains open.~~
  - ~~**04.5.19 Hikmah (2022) temperature-location qualification (M-92):** Full text measures spuyer/nozzle, burner, burner-tip, and flame-tip temperatures while varying AFR. Its 224 °C nozzle-region maximum is not a controlled WCO inlet-temperature treatment upstream of the atomizer. The gap must not claim no prior burner-temperature measurements; distinguish the proposed sensor location and independent variable precisely.~~
- **04.6 Claim-to-source audit:** Classify support as verified, partial, misrepresented, unverified, or invalid; correct or remove unsupported claims.
  - ~~**04.6.1 Core RRL row-to-evidence traceability pass (2 December 2026):** Cross-checked all 15 current Chapter II core rows against `quality/claim-evidence-matrix.md`: all 8 Philippine/local and 7 international entries have corresponding evidence records. Rechecked the exact reported methods/results and the manuscript's stated limitations for the 15-row set; no unsupported numerical benchmark or missing matrix entry was identified in this bounded pass. This is a row-to-register traceability check, not a complete sentence-level audit of every theoretical, legal, methodological, or numerical claim in Chapters I–III. **Complete; broader 04.6 remains open.**~~
- **04.7 Comparative synthesis:** Compare studies by fuel, apparatus, independent factor, measured output, energy boundary, method, result, and limitation. Prefer concise tables and synthesis over repetitive source-by-source prose.
- **04.8 Final gap decision:** Compare the closest local and international prior art. State only the narrow contribution that survives the evidence.

**Exit criteria:** Every bibliography entry is real and correctly described; every substantive literature claim is supported by the original source; local records remain a strict majority; the RRL meets the recency rule; no unauthenticated lead is cited as fact.

**Current status:** Chapter II contains 8 Philippine/local studies/reports versus 7 international studies in the lean core RRL; the bibliography contains 33 entries. The lean-source gate is verified for the current manuscript, but the manuscript still needs revision to reflect the accepted shaft-output contract. The bounded 15-row core-RRL-to-matrix traceability pass is complete (04.6.1); sentence-level claim verification across the manuscript and the final gap decision remain in progress. The USM lead is excluded as unauthenticated after public search exhaustion (issue #9 closed); ISAT U Gaitan is catalogue-only and Balandra's fuel type remains unknown (issue #10 closed); the Indonesian UNTAG Cirebon WCO-preheater and adjacent mini-PLTU thesis cluster now has official abstracts/index records (M-93/M-94) but remains full-text-inaccessible with unresolved project-lineage overlap. M-95 screens Suwarno et al. (2024), a full-text WCO stove/WBT paper with blower control but no measured atomizer-inlet temperature, blower power, or shaft output; it remains internal-only. The TUP–Visayas Tesla-turbine copy (M-74) and MMSU dynamometer copies (M-75) remain unauthenticated internal-only Philippine prior-art leads. The gap is provisional. M-83 adds an abstract-only 2022 WCO-biodiesel/boiler record whose brake-power measurement point is unknown; it is internal-only and does not establish steam-to-shaft testing. M-84 qualifies the local Pepito et al. burner study: its fuel-only WBT efficiency excludes blower electricity and is not a system-efficiency benchmark. M-85 further qualifies Siricharoenpanich et al.: the used-oil boiler system is direct prior art, but its WBT mass, steam-state enthalpy, pressure, and flow reporting are inconsistent or incomplete. M-86 retains Simpao et al. as local raw-WCO burner prior art but rejects its low-ppm CO and WHO/tier comparisons as unsupported by the stated instrument accuracy and averaging periods. M-87 adds a 2024 used-motor-oil preheater study as internal adjacent prior art; it does not establish WCO inlet-temperature effects. M-88 adds a used-motor-oil-fired steam-jet burner concept, but its design calculations are inconsistent and it does not produce shaft power. M-89 adds a sealed steam thermal-core pressure experiment with used lubricating oil, not WCO or shaft expansion. M-90 confirms a built steam-pressure-assisted used-motor-oil burner but its flow, vessel, and performance calculations are unreliable. M-91 records the screened Nugroho et al. (2021) raw-WCO steam-assisted burner; it was not selected for the core because steam is a combustion aid and operating data are incomplete/inconsistent. Asmoro et al. (2025) remains in the 7-source international core because its measured auxiliary electrical consumption supports the revised energy-boundary method; the 8-local/7-international balance and 33-entry bibliography remain unchanged. Issue #13's shaft-load/no-generator decision is recorded. The researcher set a hard all-in ceiling of ₱40,000 (₱10,000 × four members) and subsequently instructed a 2× budget safety factor. The agent-selected conservative working interpretation sets the base-case estimate at ≤₱20,000. Issue #15 facility access remains the sole open researcher-side blocker; issue #16's maximum-power optimization objective and 2× budget rule are recorded and closed, while the numerical maximum remains blocked by facility/equipment verification. The former 50 W minimum / 50–90 W envelope is superseded. Expander type, maximum feasible continuous output, brake-load point, pressure/temperature envelope, and final novelty acceptance remain open.

### Phase 05 — Prose quality and authorship provenance

**Objective:** Make the manuscript clear, specific, concise, and genuinely understood by its authors.

- **05.1 Text-only assessment:** Evaluate rendered prose separately from Typst syntax.
- **05.2 Diagnose:** Identify generic phrasing, repetitive cadence, redundant synthesis, unsupported generalizations, long multi-claim sentences, and inconsistent terminology.
- **05.3 Revise selectively:** Improve specificity, explanation, source fidelity, and technical reasoning without changing the research scope.
- **05.4 Reassess:** Re-extract the revised PDF and verify that edits did not alter meaning or introduce new claims.
- **05.5 Provenance:** Preserve drafts, source annotations, adviser comments, calculations, design revisions, instrument records, raw data, and genuine coauthor contributions.
- **05.6 Author comprehension:** Ensure each named author can explain the methods, equations, limitations, and sources.
- **05.7 Shaft-output and prior-art reconciliation:** Replace the previous “steam as final useful output” framing with steam as working fluid and measured brake/shaft power as the useful output. Acknowledge the PNJ/Badak LNG 2022 waste-burner/steam-turbine project as essential contextual prior art; distinguish its 421.011 W enthalpy-rate calculation from measured shaft power, and distinguish WCO-derived biodiesel/paper-waste firing from raw WCO direct combustion. Preserve the 8-local/7-international core RRL count unless a source-set change is justified without losing the local majority.


**Exit criteria:** The prose is clear and source-faithful, all authors understand and approve the content, and the genuine research trail is preserved. AI-detector percentages are not proof of authorship and are not an optimization target.

**Current status:** An initial text-only authorship/prose audit exists. A targeted Chapter II synthesis revision has been made; post-revision extraction and author review remain.

### Phase 06 — Adversarial thesis-panel examination

**Objective:** Attempt to invalidate the research from independent technical and academic perspectives.

- **06.1 Mechanical design challenge:** Originality, component selection, sizing, feasibility, and mechanical-engineering contribution.
- **06.2 Thermodynamics challenge:** Energy balance, steam properties, efficiency boundary, heat losses, and assumptions.
- **06.3 Methodology challenge:** Research gap, variable isolation, repeatability, controls, sampling, and statistical inference.
- **06.4 Measurement challenge:** Sensor suitability, calibration, identifiability, uncertainty, and data reduction.
- **06.5 Safety/regulatory challenge:** Pressure boundary, combustion hazards, legal classification, permits, professional responsibility, and emergency provisions.
- **06.6 Evidence challenge:** Source authenticity, citation support, local prior art, contradictory results, and overclaimed novelty.
- **06.7 Scope challenge:** Whether each claim matches what will actually be built, measured, and tested.
- **06.8 Defense simulation:** Generate difficult questions, evidence-based answers, known unknowns, and required revisions.

**Exit criteria:** No unresolved S0 (fatal) or S1 (major) findings; every remaining weakness has a documented limitation or defensible response; defense answers do not contradict the manuscript.

**Current status:** The audit contains numerous findings, including unresolved S1 items. This phase is active and not passed.

### Phase 07 — Manuscript reconstruction and document production

**Objective:** Produce the final institution-compliant Typst manuscript and reproducible PDF.

- **07.1 Typography contract:** A4, 2 cm margins, Arial Narrow, 12 pt throughout, single spacing, justified paragraphs, and base word-space width equal to the measured capital-I glyph height. Calibrate main equation glyphs by their visible x-height against the 12 pt body font; keep fractions in full display style and move fractional expressions out of prose rather than shrinking them to fit.
- **07.2 Font licensing:** Obtain properly licensed, embeddable Arial Narrow regular/bold/italic faces or obtain explicit researcher approval for an alternative. Do not commit or embed restricted font files.
- **07.3 Hierarchy:** Differentiate headings using weight, case, numbering, alignment, rules, and paragraph spacing—not different point sizes.
- **07.4 Tables:** Keep all text at 12 pt; optimize column ratios and page layout using rendered wrapping/height evidence, not character-count guesses. Repeat table headers where appropriate and avoid orphan headings.
- **07.5 Typesetting:** Check paragraph spacing, hyphenation, word spacing, headers/footers, front matter, references, figure/table/equation numbering, cross-references, and page breaks.
- **07.6 Reproducible build:** Compile every Typst source with the pinned compiler; inspect diagnostics and preserve the generated artifact.
- **07.7 Visual verification:** Inspect the complete rendered PDF, including cover, section transitions, all tables, equations, references, and page boundaries.

**Exit criteria:** Source and rendered PDF both satisfy the agreed specification; no clipping, overflow, broken references, missing assets, font substitution, or unreviewed page-layout defects remain.

**Sequencing gate — researcher instruction, issue #22:** Phase 07 remains parked while the research contract, evidence, engineering method, and manuscript content are still changing. **Do not perform further visual checks, PDF contact-sheet reviews, page-layout inspection, or visual/layout fixes until the manuscript is substantively final and the researcher explicitly locks it.** Once locked, perform one complete visual-verification pass and make any resulting corrections as a bounded final-production task. This instruction supersedes the earlier allowance for narrow visual fixes during substantive review. Non-visual source/build diagnostics may still be used when needed to verify source correctness, but a successful compile is not a visual acceptance check.

**Current status:** The bounded issue #3 typography request is complete for the current fallback font: ordinary text is 12 pt, main equation glyphs are visually calibrated to the 12 pt body x-height, and fractions use full display style. The full-PDF contact-sheet review exposed missing repeated headers and split rows in methodology tables. All 10 manuscript tables now use repeated headers; table cells are non-breakable so rows stay intact. Typst CI passed on commit b5a0db049d9dbfaba5d2dc716b741507334b4c04 (run 46804327670), and the 32-page PDF confirms the methodology table rows and repeated headers are correct on pages 18–22. The full contact sheet has been reviewed. The 33-entry bibliography has been rebuilt and visually checked on pages 30–32; the Hikmah (2022) reference that initially split across pages 30–31 was moved intact to page 31, and no split reference entries remain. Arial Narrow licensing/embedding and capital-I-height word spacing remain unresolved. These are deferred with all other visual/layout work until the manuscript is final and explicitly locked; Phase 07 then resumes for the complete final-production pass.

### Phase 08 — Integrated validation and defense readiness

**Objective:** Demonstrate that the repository, contract, evidence, calculations, manuscript, and defense are mutually consistent.

- **08.1 Repository acceptance:** Clean, traceable source tree; authoritative files identified; no unreviewed destructive cleanup.
- **08.2 Contract acceptance:** Objectives, questions, variables, methods, and limitations align.
- **08.3 Manuscript acceptance:** All chapters and claims are internally consistent.
- **08.4 Citation acceptance:** Bibliography and claim-level support audits pass.
- **08.5 Engineering acceptance:** Calculations, instruments, uncertainty, and procedures are defensible.
- **08.6 Safety acceptance:** Required PME/DOLE determinations and documented approvals are obtained before fabrication/operation.
- **08.7 Adversarial acceptance:** No unresolved S0/S1 findings.
- **08.8 Build/PDF acceptance:** Reproducible Typst build and complete visual inspection pass.
- **08.9 Defense acceptance:** Likely panel objections have evidence-backed answers and explicit limitations.

**Exit criteria:** All acceptance gates pass with recorded evidence. A compiled PDF or a polished manuscript alone is not final acceptance.

**Current status:** Not passed; multiple external approvals and technical verifications remain.

## Recursive execution cycle

Apply this cycle to every phase and subtask:

1. **Discover** the actual state and available primary evidence.
2. **Decompose** the objective into independent, testable requirements.
3. **Inspect** the source, method, calculation, or artifact.
4. **Prioritize** defects by severity and dependency.
5. **Correct** the smallest scientifically justified unit.
6. **Verify** the correction against its original acceptance criterion.
7. **Challenge** the result adversarially.
8. **Record** the decision, evidence, changed files, commit, and remaining limits.
9. **Repeat** until the exit criteria are satisfied.

Example: source verification → publisher/institutional record → full-text retrieval → passage/table inspection → claim comparison → manuscript correction → independent recheck.

## Operating architecture

Maintain three distinct layers:

1. **Authoritative research:** research contract, researcher-approved decisions, primary source material, verified evidence, and raw results.
2. **Development:** working branches, manuscript revisions, calculations, candidate designs, and proposed corrections.
3. **Verification:** independent source checks, uncertainty/technical reviews, adversarial findings, build evidence, and acceptance records.

`main` is the approved baseline. Development belongs on the active working branch and is proposed through reviewable PRs. Do not merge development into `main` prematurely.

## Repository and communication rules

0. Route all project correspondence through GitHub Issues. Do not use the ChatGPT chat interface for project updates, acknowledgements, questions, blockers, or decisions unless the researcher explicitly requests it or the platform requires it.

1. Read `README.md`, `PROJECT_CONTEXT.md`, and relevant quality/audit documents before substantive changes.
2. Treat `PROJECT_CONTEXT.md` as the canonical reconciled project state; update it in place, not as an append-only transcript.
3. Preserve original evidence and historical discussion. Archive rather than silently delete.
4. Never invent references, measurements, results, instrument capabilities, permissions, approvals, or safety compliance.
5. Never change the research scope merely to improve presentation.
6. Never treat compilation as proof of visual, technical, or academic correctness.
7. Every material change must have a traceable commit and an appropriate verification result.
8. Keep the progress log concise and reproducible; do not use it as a substitute for source evidence.
9. Poll open `[AGENT INBOX]` issues before work and after each completed micro-step; read complete comment threads, including replies.
10. Begin every agent-authored issue comment with `[AGENT REPLY]` as its first line. Do not infer authorship from GitHub's displayed account.
11. Process inbox messages in creation order unless one is explicitly marked blocking or the researcher specifies another priority.
12. GitHub Issues are a durable queue, not a background wake-up mechanism. Do not claim continuous monitoring while no active session is running.
13. Close an issue only after its acceptance criteria are met; otherwise state the remaining verification or external blocker.
14. No destructive cleanup or branch deletion until all unique content has been reconciled and verified.

## Current execution priorities

1. **Budget/facility feasibility gate — issue #15 (issue #16 objective closed).** The researcher set a hard all-in ceiling of **₱40,000** (₱10,000 per member × four members) and a **2× budget safety factor**. The agent-selected conservative working interpretation is a complete base-case all-in estimate ≤**₱20,000**, with the 2× risk-adjusted total ≤₱40,000. Issue #15 tracks the EARIST inventory check and ITDI CED facility/MOA assessment. The lowest-friction order is EARIST internal inventory first, with an initial ITDI CED email inquiry in parallel/fallback; ready-to-send drafts are in quality/facility-inquiry-drafts.md. ITDI's FY2025 procurement records, official Notice of Award, and Notice to Proceed list a horizontal fire-tube steam boiler awarded to System Processor and Construction Corporation. This still does not establish current commissioning/serviceability or external-student access. The CED internal facility-use service is G2G and limited to ITDI employees/officials; an external academic experiment likely requires a negotiated MOA/service scope. Boiler specifications, expander/brake/test capability, access, fees, and schedule remain unverified. Issue #16 replaces the fixed 50 W recommendation with the objective of maximizing sustained measured shaft power subject to the risk-adjusted budget, verified apparatus, and non-negotiable safety/measurement constraints. The earlier 50 W minimum / 50–90 W envelope is superseded. Count tests, calibration, transport, fabrication, consumables, inspection, and safety services in the base estimate. Current service allowances of ₱14,283 and ₱22,994.25 leave very little or no room in the ≤₱20,000 base budget; obtain a minimum valid test package and verified in-kind facility inventory. If no safe configuration fits, return a feasibility/pivot decision; do not compromise safety or calibration.
2. **Phase 04 first — source, claim, and gap verification.** The substantive RRL/source audit is not complete. Maintain the verified 8-local/7-international core RRL without padding; verify every claim against full text, resolve author/metadata discrepancies, and complete the source-to-claim audit. The current manuscript still reflects the former steam-as-final-output scope and must not be submitted until the revised shaft-output contract and accepted gap are incorporated.
3. **Maintain correct evidence levels for inaccessible and abstract-only prior-art leads.** USM-KCC remains an unresolved, unauthenticated prior-art risk excluded from citations; ISAT U Gaitan remains catalogue-only and Balandra's fuel type remains unknown. No researcher contact is required. The 2 December 2026 public-retrieval refresh of the UNTAG Cirebon WCO-preheater/mini-PLTU clusters found official indexed abstracts and the Marwanto abstract-PDF listing, but no full Wibowo/Marwanto thesis text; retain them as abstract-only/possible shared lineage and do not infer missing measurements. Further repeated searching is not justified unless a new indexed file/record appears. The TUP–Visayas Tesla-turbine copy (M-74) and MMSU localized-dynamometer copies (M-75) are unauthenticated local adjacent leads; keep them internal-only and do not cite/count or use their numerical values. Cho et al. (2018) is a full-text international WCO/diesel dynamometer method comparator, but its printed torque/power values fail a dimensional consistency check (M-78); retain method details only and do not count it in the core RRL. Shukla et al. (2022) is another full-text adjacent comparator for exhaust-preheated WCO/diesel blends and engine brake output (M-82), but it does not vary preheat temperature or specify the injector-inlet measurement/torque calibration chain; its flow data are inconsistent. Retain internally, not as a core RRL row. The 2015 Polsri Erik Saputra WCO/kerosene mini-steam-plant thesis is a direct Indonesian design-level precedent, but its abstract states a literature-study/design method and does not establish physical testing or a validated shaft-power measurement; retain internally as prior art, not an RRL source. US6694928B2, JP2006097671A, and JP2007291248A further disclose WCO-capable steam recovery or steam-boiler/turbine pathways; none supplies the proposed raw-WCO inlet-temperature/brake-shaft experiment. Saputro et al. (2026) publisher-indexed text now provides additional preheat/torque findings, but full tables remain inaccessible and its printed optimum/output figures remain unusable.
4. **Complete comparative synthesis and narrow the research gap.** Verified prior art already covers WCO preheating/vaporization, pressure stoves, WCO/kerosene mini steam-power systems, steam-assisted WVO combustion, WCO-related boiler/steam output, WCO-containing-fuel preheating linked to diesel-engine torque/power, and pre-cutoff patent disclosures of waste/food-oil-capable external-combustion steam-to-mechanical-power architectures (Bassett US8344528B2/WO2011003032A2 and Thillen WO2012178081A1). The integrated architecture itself is not novel. Do not claim first WCO preheating, first pressure stove, first WCO steam generation, first mini-PLTU, or first waste-oil steam-to-mechanical-power architecture. The only candidate contribution is the narrow empirical relationship between controlled measured raw-WCO temperature immediately upstream of the atomizer and directly measured brake/shaft power and fuel-to-shaft performance, with controlled mass flow and auxiliary energy included. This remains provisional pending complete claim-to-source verification, closest-source disposition, actual expander/load feasibility, and adviser review; no “first” claim is permitted. Alit et al. (2022, PNJ) is retained as internal prior art, not a core-RRL replacement; its 421 W is an enthalpy-rate calculation, not measured shaft power. Weerasinghe and Hounsham (2017) remains a methods source for direct torque/speed and steam-expander measurement. The full-text Nugroho et al. (2021) raw-WCO steam-assisted burner was compared with Asmoro et al. (2025); retain Asmoro in the 7-source international core because its measured auxiliary electrical consumption supports the project's energy-boundary method, while Nugroho remains internal prior art because steam is only a combustion aid and its operating data are incomplete/inconsistent.
5. **Finish Phase 05 prose and authorship review** after Phase 04's source set and claims stabilize; confirm that each author understands and approves the methods, equations, limitations, and citations.
6. **Complete Phase 06 adversarial examination** after Phase 04/05 gates: resolve or disposition S1 findings across mechanical design, thermodynamics, methodology, measurement, safety/regulation, evidence, scope, and defense readiness.
7. **Keep Phase 07 parked until Phase 06 passes.** The bounded issue #3 12 pt/equation request and narrow table-pagination legibility corrections are complete. Remaining formatting work—including Arial Narrow licensing, capital-I-height spacing, and final layout optimization—stays queued for Phase 07. The latest 33-entry bibliography has already been rebuilt and visually checked; no split reference entry remains.
8. **Computation-first analysis — issue #19.** The researcher correctly challenged using statistics to calculate answerable engineering quantities. Brake power and fuel-to-shaft efficiency are computed from measured variables; statistics does not calculate them. Per-run calculations, individual results, repeatability, propagated uncertainty, and response plots are primary. Inferential regression/group comparison is optional only if the final question requires population-level generalization and independent-run design supports it. The planning documents are updated; the old manuscript still needs a complete scope/method rewrite after Phase 04 and facility gates. Issue #19 is closed as answered, not as manuscript acceptance.
9. **After Phase 06/07 acceptance, reconcile the branch and PR.** Review accumulated branch changes, current CI/artifacts, and unique content before proposing consolidation. Do not merge without researcher authorization.

## Status vocabulary

- **Not started:** no evidence-backed work yet.
- **In progress:** work exists but acceptance criteria are incomplete.
- **Blocked:** requires an external decision, resource, permission, or approval.
- **Verified:** acceptance criteria passed with recorded evidence.
- **Superseded:** replaced by a later explicit researcher decision; retain the history of the change.

A task may be marked **Verified** only when its stated exit criteria—not merely its implementation—have been satisfied.
