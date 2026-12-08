<!-- authored-by:assistant -->

# Equation inventory and lean-manuscript audit

**Candidate:** [Master Plan #129](https://github.com/Afthen/PS1-Research/issues/129)  
**Source:** `manuscript/revised_proposal.typ`, branch `defense/lean-manuscript-four-member`  
**Audited source blob:** `dbeb8ad54197a5c5f59bc172ea133c504a5dee82` (873 lines)  
**Research contract:** `research/research-contract.typ`, blob `10bfab722e6019435694386a8fcd65259f8b6cee`  
**Audit status:** complete first-pass inventory of the original baseline source; subsequent equation/prose edits and verifications are recorded in Sections 8–11.

## 1. Governing decision

The manuscript contains a sound engineering chain, but its mathematical presentation is denser than the approved experiment requires. The correct reduction is not “remove difficult equations.” It is to distinguish:

1. equations directly needed to calculate the primary/secondary outcomes or validate a required measurement;
2. conditional calculations needed only if a particular apparatus, instrument, or data-reporting basis is selected;
3. theory equations that explain mechanisms but are not measured or used;
4. repeated equations and explanations that should have one canonical home.

The manuscript should retain the direct shaft-power calculation, complete energy-input boundary, measured mass-flow basis, required steam measurements, and uncertainty treatment. It should not imply that unmeasured spray, combustion, or boiler quantities are calculated merely because their equations appear in Chapter II.

**No arbitrary page target is used.** First compress duplication and prose; retain substantive method in the main text unless the institution confirms appendices/supporting notes are permitted.

## 2. Equation and mathematical-expression inventory

Disposition labels:
- **CORE — retain:** directly supports an objective, required measurement, data reduction, or validity check.
- **CONDITIONAL — retain only with a stated trigger:** valid only for a selected measurement geometry, available input data, or a specific operating condition.
- **EXPLAIN — prose only:** useful physical background but not a calculation performed by this study.
- **CONSOLIDATE — one canonical location:** duplicated or repeated mathematical content.
- **REVIEW — technical/source check required before final wording:** do not silently preserve a questionable or unverified assumption.

| Source location | Relation / group | Role and required inputs | Preliminary disposition |
|---|---|---|---|
| 131 | \\(\\nu=\\mu/\\rho\\) | Converts dynamic to kinematic viscosity using same-temperature density. The actual protocol measures apparent dynamic viscosity versus shear rate and temperature; no kinematic-viscosity outcome is required. | **EXPLAIN / remove equation.** State the relationship in a short sentence only if it helps distinguish the properties. |
| 135 | \\(\\mu_{app}=\\tau/\\dot\\gamma\\) | Definition used to derive the measured apparent-viscosity flow curve from shear stress and shear rate. | **CORE — retain once.** Define stress and shear rate, and explain that the result is a curve, not one assumed constant. |
| 141 | Hagen–Poiseuille \\(Q=\\pi D^4\\Delta P/(128\\mu L)\\) | Newtonian, steady, fully developed, laminar flow in a straight circular tube; needs geometry, viscosity, and pressure drop. It is explicitly not a general WCO circuit model. | **CONDITIONAL / compress.** Keep only as a clearly labelled limiting case if needed to explain the tube calculation. Do not use it to size the unselected pump/filter/nozzle circuit. |
| 147; 553 | \\(\\dot\\gamma_{app}=8V/D=32Q/(\\pi D^3)\\); \\(Q=\\dot m/\\rho(T)\\) | Estimates nominal tube wall shear-rate coverage for choosing rheometer range; requires tube geometry, actual volumetric flow, and density at the actual temperature. Repeated in theory and method. | **CORE method, CONSOLIDATE.** Keep once in Chapter III; remove the duplicate theoretical-framework formula. State its laminar/fully-developed/straight-tube limits. |
| 151; 553 | Rabinowitsch–Mooney correction, \\(\\dot\\gamma_w=((3n'+1)/(4n'))\\dot\\gamma_{app}\\), with local log-slope \\(n'\\) | Conditional correction for time-independent non-Newtonian flow in steady, fully developed, laminar, axisymmetric tube flow; requires a valid measured flow curve and no material hysteresis between up/down sweeps. | **CONDITIONAL / CONSOLIDATE.** Keep one compact conditional method note only if the measured curve warrants it. Do not apply to pump clearances, filters, bends, or atomizer passages. |
| 160–162 | Reynolds, Weber, and Ohnesorge numbers | Explain competing inertial, surface-tension, and viscous effects in atomization. The study does not directly measure droplet size, surface tension, or the nozzle flow field. | **EXPLAIN / remove displayed equations.** Retain a concise qualitative explanation and explicit limitation; do not calculate or imply measured atomization performance. |
| 171 | Idealized complete-oxidation balance for \\(C_xH_yO_z\\) | Theoretical stoichiometry; requires a defensible elemental/empirical fuel composition. The proposal does not establish complete C/H/O analysis or a fuel-air optimization objective. | **EXPLAIN / remove displayed equation.** State that theoretical air depends on characterized elemental composition; no stoichiometric calculation or complete-combustion claim is part of the current test. |
| 181; 628 | \\(P_b=\\tau\\omega=\\tau(2\\pi N/60)\\) | Primary outcome: directly measured shaft torque and rotational speed, with unit conversion from rpm to rad/s. Duplicated between theory and data reduction. | **CORE — retain once in Chapter III; CONSOLIDATE.** In Chapter II use a verbal pointer, not a second display. |
| 185; 616 | Reaction-arm torque \\(\\tau=Fr_{perp}\\) | Conditional torque derivation from calibrated perpendicular force and measured lever arm. | **CONDITIONAL — retain only if this geometry is selected.** Keep alongside the alternative only as a selection-dependent branch; do not present both as simultaneously used. |
| 187; 620 | Rope-brake torque \\(\\tau=(F_1-F_2)r\\) | Alternative torque derivation from two calibrated rope-side forces and effective radius; cited method precedent is Louis (2017). | **CONDITIONAL — retain only if rope brake is selected.** Use a consistent effective-radius definition and force directions. |
| 195; 668 | \\(\\dot E_{fuel}=\\sum_j\\dot m_{f,j}LHV_j\\) | Includes every fuel stream continuing during the synchronized steady-state window; mass flow and as-fired LHV must refer to the same fuel condition and boundary. Duplicated. | **CORE — retain once in Chapter III; CONSOLIDATE.** |
| 196; 682 | \\(\\eta_{input-to-shaft}=P_b/(\\dot E_{fuel}+\\dot E_{aux}+\\dot Q_{ext})\\times100\\%\\) | Secondary outcome; includes all steady-state fuel, measured auxiliary real power, and external thermal input crossing the declared boundary. Duplicated. | **CORE — retain once in Chapter III; CONSOLIDATE.** Define every term and synchronized interval next to it. |
| 237 | Empirical maps \\(P_b=f(T_{in},L)\\), \\(\\eta_{sys}=g(T_{in},L)\\) | Describes observed shaft-power and efficiency maps against achieved inlet temperature and measured brake load. | **EXPLAIN / simplify notation.** A short sentence and labelled axes are sufficient; avoid suggesting a fitted response surface or inferential model. |
| 471 | External thermal input by stream enthalpy difference: \\(\\dot Q_{ext}=\\dot m_{fw}(h_{after}-h_{before})\\) or \\(\\dot m_u(h_{supply}-h_{return})\\) | Conditional measurement of external thermal energy crossing the boundary; only needed if such a utility is actually supplied. | **CONDITIONAL — retain one generic stream-energy relation.** Explain the applicable measurement planes; never infer heat from supply temperature or equipment rating. |
| 509; 704 | Absolute pressure conversion \\(p_{abs}=p_g+p_{atm}\\) | Needed only when the selected pressure instrument reports gauge pressure; steam properties require absolute pressure. Duplicated. | **CONDITIONAL / CONSOLIDATE.** State once in the instrumentation/data-reduction section. |
| 553–555 | Treatment-level separation rule \\(\\Delta T_{ij}>U_{\\Delta T,95}+(C_{95,i}+C_{95,j})/2\\) | Operational check that adjacent achieved temperature bands remain separated after accounting for uncertainty without double-counting within-level variation. | **CORE validity check — retain once.** Keep definitions of each term and the non-inferential interpretation; verify the band-width convention and uncertainty components before finalizing. |
| 640 | Gravimetric WCO rate \\(\\dot m_{WCO}=(m_{initial}-m_{final})/t\\) | Reservoir mass loss over a timed interval. It equals nozzle-delivered mass flow only after return, leakage, catch flow, evaporation/volatile loss, and measurement-plane reconciliation. | **CORE measurement model — retain with qualification.** Keep the reconciliation condition adjacent; do not equate reservoir loss automatically with atomizer-inlet flow. |
| 646 | \\(SFC_{WCO}=\\dot m_{WCO}/P_b\\) | Supporting specific WCO consumption, with units determined by the selected mass-flow and power units. | **CORE supporting outcome — retain.** State units and ensure power and fuel rate use the same accepted interval. |
| 654–660 | GCV, hydrogen, and NCV/LHV basis conversions (seven displayed alternatives) | Convert laboratory results among as-received, dry, and dry-ash-free bases; includes moisture-bound hydrogen correction and latent-heat term. Only the path matching the laboratory's exact reporting basis is valid. | **CONDITIONAL / consolidated in Section 9.** The original seven-branch display was replaced by one as-received relation; alternate laboratory bases remain conditional and must be converted using the applicable documented method. Preserve the 0.1119 moisture-hydrogen correction and unit/basis checks; never double-correct hydrogen or mix bases. |
| 668; 674; 682 | Fuel input sum, auxiliary real-power sum \\(\\dot E_{aux}=\\sum_iP_{aux,i}\\), and complete efficiency ratio | Core energy accounting; auxiliary devices must be measured by real power over the same interval. | **CORE — retain once as a compact linked calculation block.** Avoid restating the same denominator and device list in multiple sections. |
| 690 | Steam mass flow \\(\\dot m_s=m_s/t\\) | Mass collected over time, or an equivalent validated mass-flow measurement at/reconciled to the expander inlet. | **CORE supporting measurement — retain.** Make the selected measurement plane and mass-balance conditions explicit. |
| 696 | Steam-side enthalpy-rise indicator \\(\\dot E_{s,rel}=\\dot m_s(h_s-h_{fw})\\) | Supporting feedwater-to-expander-inlet enthalpy-rise rate; needs synchronized mass flow and state at the correct planes. Not shaft power or boiler-only heat transfer. | **CONDITIONAL — retain in compressed form only if the needed states and mass balance are measurable.** Label it as a supporting indicator. |
| 702 | Full boiler water/steam control-volume balance, including outlets and inventory accumulation | Conditional water-side boiler heat-duty estimate; needs boiler-outlet state, feedwater state, all material outlet streams, and inventory change. | **CONDITIONAL / compress substantially.** Keep the full balance only if the proposal truly commits to measuring all terms. Otherwise state the validity condition and omit the calculated duty. Do not let this replace shaft-power measurement. |
| 722 | General uncertainty model \\(u_c^2(y)=J\\Sigma_xJ^T\\) | General covariance-aware propagation for every reported measurand. | **CORE — retain.** Define sensitivity vector and covariance matrix once; avoid repeating the same principle in prose. |
| 726 | Reaction-arm torque variance | Explicit uncertainty propagation for the reaction-arm geometry, including covariance of force and perpendicular arm. | **CONDITIONAL — explicit display removed in Section 9.** Geometry-specific terms remain in prose; propagate through the general covariance model using only the selected torque measurement arrangement. |
| 730–732 | Synchronized instantaneous shaft power and time-average of the torque-speed product | Ensures power is calculated from matched torque and speed samples and averaged as a product, not as the product of separate averages. | **CORE — retain.** This is important to measurement validity; concise discrete-data form may be clearer than a continuous integral if sampling is digital. |
| 736 | Fuel-input uncertainty and total input \\(\\dot E_{in}=\\sum_j\\dot E_{f,j}+\\sum_kP_{aux,k}+\\dot Q_{ext}\\) | Uncertainty and boundary-complete energy sum; duplicates the definition already given with the efficiency equation. | **CORE / CONSOLIDATE.** Keep the total-input definition adjacent to the efficiency equation and describe covariance-aware propagation once. |
| 740 | Efficiency-ratio variance with covariance | First-order uncertainty for \\(\\eta=\\bar P_b/\\dot E_{in}\\), valid when the ratio model is sufficiently linear over the input uncertainty range. | **CORE — retain in concise form.** Keep the nonlinear/Monte Carlo trigger, but shorten the surrounding procedural exposition. |
| 742 | Expanded uncertainty \\(U=ku_c\\), with coverage-factor warning | Reporting convention; (k) depends on coverage probability and effective degrees of freedom/distribution. | **CORE method note — retain as prose plus compact relation.** Do not hard-code (k=2) as universally 95%. |
| 744 | Difference uncertainty for two treatment results | Compares measured response differences while accounting for shared calibration covariance. | **CORE — retain.** Apply consistently to shaft power and efficiency; avoid presenting it as an inferential significance test. |

### Other mathematical notation that is not a separate calculation

- (T_1,T_2,T_3): labels for the three empirically selected achieved temperature levels; keep.
- (lambda): excess-air ratio terminology; no calculation is specified. Keep only if the term is explained and actually measured/used; otherwise remove the symbol.
- (p_{abs}): absolute pressure conversion is conditional as above.
- (dot Q_{ext}=0): boundary condition when no external thermal input is supplied; keep as prose, not a separate displayed equation.
- The (3.92s_i) expression in the temperature-band discussion is a normal-distribution illustration for a 95% full-width band, not a universal factor. Keep only with its distribution assumption.
- Unit conversions (MJ/h to kW; MJ/s to kW; kg/h enthalpy-rate conversion) are calculation instructions, not independent governing equations. Consolidate into one unit-consistency note/table and use one consistent internal power unit.

## 3. Recommended canonical equation set

The final main-text calculation sequence should be organized around the experiment, not around a textbook survey:

1. **Feedstock/rheology:** \\(\\mu_{app}=\\tau/\\dot\\gamma\\); one tube shear-rate estimate and its conditional correction only where valid.
2. **Fuel delivery:** \\(Q=\\dot m/\\rho(T)\\) and gravimetric \\(\\dot m_{WCO}\\), with explicit measurement-plane reconciliation.
3. **Mechanical output:** selected torque model, then \\(P_b(t)=\\tau(t)2\\pi N(t)/60\\), followed by the synchronized time average.
4. **Energy input:** fuel-energy sum, measured auxiliary real-power sum, and any measured external thermal input.
5. **Primary/secondary outcomes:** maximum sustained shaft power and the complete input-to-shaft efficiency ratio.
6. **Supporting quantities:** specific WCO consumption, steam mass flow, and—only where measurable—steam/boiler energy balance.
7. **Uncertainty and comparison:** general covariance model, relevant torque/power/input/efficiency propagation, treatment-difference uncertainty, and the temperature-band validity check.

All theory-only groups should become explanatory prose. Geometry-specific and laboratory-basis-specific equations should be conditional, not presented as if every branch will be used.

## 4. Section-by-section lean-manuscript pass

This is a source-level edit map. It does not authorize changes to research scope or claims.

| Manuscript section | Keep in main text | Compression / consolidation target | Do not remove |
|---|---|---|---|
| Front matter and preliminary pages | Required institutional cover, acknowledgment, contents | Avoid duplicating document metadata or long acknowledgments. | Required author/title details and current page-numbering scheme. |
| Chapter I — Introduction | WCO problem, why fuel properties matter, complete WCO-to-shaft chain, bounded gap, exact independent variable/outcomes, limitations | State the system chain once. Reduce repeated restatement of one-batch scope, three temperature levels, load sweep, shaft power, and efficiency where the same information is repeated in introduction, objectives, and scope. Keep each section's distinct function. | Research question, objective alignment, one-batch boundary, atomizer-inlet temperature location, measured shaft output, complete energy boundary, no-generator and no unsupported novelty/performance claims. |
| Chapter I — Theoretical Framework | Short causal explanation linking temperature/viscosity/fuel delivery, atomization, combustion, steam generation, and shaft output | Remove displayed Re/We/Oh and stoichiometric equations if they are neither measured nor calculated. Compress textbook-style definitions. Remove duplicate shaft-power and efficiency equations here; refer to the calculation section. | The physical rationale for why temperature may affect fuel delivery and why the effect must be measured rather than assumed. |
| Chapter I — Conceptual Framework | Independent variable, controlled conditions, measured responses, and causal sequence | Avoid re-narrating the full system and method in prose if a clear original diagram and variable table carry the same information. | Distinction between controlled conditions and measured steam-flow response; one independent variable; primary and secondary outcomes. |
| Chapter I — Research Questions/Objectives/Scope | Each question and objective should be distinct and measurable | Remove duplicate sentences across RQs, objectives, significance, and scope. Use parallel, concise wording; do not turn objectives into procedural paragraphs. | All approved outcomes and the limits of the one-feedstock, three-temperature, common-load experiment. |
| Chapter I — Significance | Specific value to engineering education/research and relevant users | Shorten generic claims and avoid repeating the introduction. | No claims of commercial readiness, community deployment, environmental benefit, or proven performance. |
| Chapter II — RRL | Source-specific findings, comparator limitations, synthesis, and bounded gap | Shorten article-by-article narration where it repeats the same method/result/limitation; use a compact comparison table for fuel, system, method, measured outcome, and limitation, then synthesize across sources. Avoid repeating each paper's complete bibliography details in prose. | Exact source-supported values/conditions where used; distinctions among experimental studies, patents, inaccessible sources, and method precedents; the narrow researcher-established gap. |
| Chapter II — Theoretical/conceptual support | Only theory that directly explains the selected system and variables | Avoid duplicating Chapter I theoretical explanations. Keep one canonical explanation per concept and cross-reference it. | Any theory needed to understand the design logic and why the proposed measurement method is valid. |
| Chapter III — Research design and variables | Single-factor design, one WCO batch, T1–T3, load sweep as operating sequence, primary/secondary outcomes | Convert repeated prose into one concise variable/measurement table. State the common load sweep once. | Brake-load sweep is not a second independent variable; actual steam flow is measured, not assumed constant. |
| Chapter III — Apparatus/system and instrumentation | Six functional stages, measurement planes, instruments and synchronized channels, safety/approval hold points | Use one original editable system schematic plus one compact instrument/measurement table. Remove repeated component descriptions that the schematic and table already show. | Every measurement required for torque, speed, fuel input, auxiliary power, steam state/flow, uncertainty, and safety. Preserve unselected equipment as candidate/conditional. |
| Chapter III — Feedstock characterization | Source/batch traceability, standardized preparation, density at actual temperatures, rheology flow curves, moisture/solids/acid value/GCV/H/LHV/flash point | Put properties, method, temperature/basis, and purpose in one table. Replace long repeated instructions with a numbered sequence. Compress the LHV basis branches into a decision table. | Actual pump-inlet density; rheology validity and no extrapolation; laboratory reporting basis; mass-flow control and independent gravimetric verification. |
| Chapter III — Procedure | Hold points and sequence from preparation through independent runs | Remove duplicated safety/feasibility statements only where the same gate is already explicit in a dedicated section/table. Use concise phases and numbered steps. | Qualified review, facility access, permits, inspection, calibration, approved commissioning, stable-run criteria, independent startup–steady-state–shutdown cycles, and invalid-run handling. |
| Chapter III — Data reduction | One canonical calculation chain for torque → power → fuel/auxiliary inputs → efficiency → supporting outputs | Eliminate repeated equations and definitions from theory. Consolidate units and symbols. Keep alternative torque and calorific-value conversions conditional. | Same synchronized measurement window, all boundary inputs counted once, consistent units, actual delivered mass flow, direct shaft power, steam measurement-plane reconciliation. |
| Chapter III — Uncertainty | General covariance framework and only the propagation models needed for actual measured quantities | Remove duplicate derivations for unselected torque geometry. Reduce repeated explanations of covariance and expanded uncertainty. | Calibration, resolution, repeatability, drift, covariance where material, uncertainty in power and efficiency, treatment-difference uncertainty, and treatment-band separation. |
| Performance-map/statistical treatment | Trial-level results, maps, means/spread where replicate count permits, uncertainty, bounded interpretation | Avoid repeating the same comparison instructions in both data reduction and statistics. Use one concise sequence. | No population-level p-values or unsupported significance claims; no treating time samples within one run as independent replicates; no extrapolation beyond measured domain. |
| Reliability/validity/quality control | Shared conditions, synchronization, calibration, stable-state acceptance, raw-data retention | Consolidate repeated instrument lists and safety reminders into one hold-point table while preserving their applicability. | All material controls, actual sensor location, common time base, raw observations, exclusion reasons, brake heat rejection, and safe envelope. |
| References | Complete cited-source traceability | Remove only genuinely unused entries after verifying all in-text citations and claim dependencies. | Do not drop a source that supports a retained method, limitation, or comparator. |

## 5. High-priority technical checks before source edits

1. **Choose the actual torque measurement model only after the apparatus/facility is verified.** The manuscript may present a direct torque transducer as a candidate and reaction-arm/rope-brake equations as alternatives; it must not imply all alternatives are installed.
2. **Resolve the LHV reporting pathway.** The current text allows a laboratory-reported validated as-fired NCV/LHV or a basis conversion from measured values. Confirm which exact laboratory outputs and reporting bases are available before retaining a particular conversion branch. Do not silently assume elemental C/O or a generic WCO hydrogen value.
3. **Check the external thermal-input path.** If no external thermal energy is supplied, the term is zero. If it is supplied, define a real measurement plane and calculate its energy rate; do not infer it from heater nameplate or supply temperature.
4. **Keep the boiler water-side balance conditional.** The full balance requires every material outlet stream and inventory term. If those cannot be measured, omit the derived boiler heat rate rather than reporting an incomplete balance.
5. **Keep steam state planes distinct.** Boiler outlet and expander inlet enthalpy/quality are not interchangeable when pressure drop, heat loss, drains, or sampling branches intervene.
6. **Verify the temperature-separation equation's interval convention.** Confirm that (C_{95,i}) is a full band width, that (U_{ΔT,95}) excludes within-band repeatability already counted, and that the uncertainty construction is consistent across all three treatment levels.
7. **Do not make the explanatory dimensionless groups look like measured results.** No droplet-size or atomization-efficiency inference is justified from Re/We/Oh alone without the relevant properties, geometry, and flow-field measurements.
8. **Retain the direct shaft measurement plane and net useful output.** If shaft-driven auxiliaries are present, measure net shaft output after their takeoff or account for their mechanical demand; do not count consumed shaft power as useful output.

## 6. Defense comprehension map

| Member | Must be able to explain | Core equations/ideas |
|---|---|---|
| Iman — Member 1 | Why the problem matters, exact questions/objectives, scope and limits | One-feedstock boundary; sole independent variable; primary and secondary outcomes. |
| Neil — Member 2 | What prior studies/patents actually established, what they did not establish, and the bounded gap | Comparator conditions and limitations; why the proposed question is narrow rather than a first-ever claim. |
| Ernest — Member 3 | How the proposed machine converts WCO to steam and shaft output; why the main mechanical/thermal relations apply | Torque model; (P_b=\\tau\\omega); fuel/energy boundary; steam-side support; design assumptions and candidate status. |
| Malgapo — Member 4 | How the study will control, measure, synchronize, calculate, and compare the three temperature treatments | \\(\\dot m_{WCO}\\); (P_b); \\(\\eta_{input-to-shaft}\\); uncertainty; independent runs; validity limits. |

Every member must still understand the whole proposal and be prepared outside their first-response domain.

## 7. Audit completion boundary

This first pass inventories every displayed equation and every material inline mathematical relation found in the 873-line source. The next source-edit pass must:
- verify each formula's cited method/source and dimensional consistency;
- confirm exact measurement dependencies and whether the proposal commits to collecting each input;
- make the conditional branches visibly conditional;
- consolidate duplicate displays and prose;
- preserve an auditable before/after rationale for each substantive deletion or compression.

This audit is not a claim that the formulas have been independently re-derived against every cited standard or source. It is a complete disposition map for the current manuscript source and the approved research contract. No experimental result, equipment selection, facility access, safety approval, or institutional appendix permission is inferred.


## 8. Executed first-pass source reduction

**Commit:** `e7d648b23c5adfaaf201e1d8d0836a389dcb8c5c`  
**Changed source:** `manuscript/revised_proposal.typ` from blob `dbeb8ad54197a5c5f59bc172ea133c504a5dee82` to `22b3c7d337604746c058358e5954a3c9037cec8f`.  
**Diff:** 11 additions / 56 deletions in the manuscript; 873 source lines became 828. This is a consequence of removing duplication, not a page-count target.

The entire Chapter I theoretical-framework block was rewritten as a concise physical explanation. It now:
- explains temperature-dependent apparent viscosity and fuel delivery without displaying the kinematic-viscosity equation;
- describes Hagen–Poiseuille only as a Newtonian straight-tube limiting model, not a general WCO circuit model;
- explains atomization forces qualitatively without displaying Re/We/Oh equations or implying droplet-size measurement;
- explains combustion as oxidation of a variable mixture without an idealized stoichiometric balance unsupported by the planned fuel characterization;
- describes steam expansion and direct shaft measurement without duplicating the torque/shaft-power equations;
- explains the full input-to-shaft energy boundary without duplicating the calculation equation.

The corresponding measurement and calculation relations remain in Chapter III. The rewrite did **not** remove the rheology measurement, treatment-level separation check, direct torque/speed measurement, fuel and auxiliary energy accounting, steam-flow/state support, or covariance-aware uncertainty requirements. No research question, independent variable, outcome, feedstock scope, apparatus selection, numerical setpoint, or safety gate was changed.

**Verification:** pinned Typst 0.15.1 workflow [run #47842169909](https://github.com/Afthen/PS1-Research/actions/runs/47842169909) passed at the exact source commit. The run compiled all standalone Typst sources and generated the manuscript, presentation, and seven grouped coursework PDFs; preview publication was correctly skipped for this non-main branch. Artifact [#16069593805](https://github.com/Afthen/PS1-Research/actions/runs/47842169909/artifacts/16069593805), ZIP digest `sha256:dbb7a1ffbd2ee4ad20c320696fc2ef31401b77e0cb4f885a4b566c9bbe50a51b`. The generated manuscript is 46 A4 pages; PDF SHA-256 `904daec46e122043302de77fdef9d9390fb1034272b7780614dc29596cc24af9`.

All 46 pages were reviewed in four contact sheets; the changed theoretical-framework pages (5–6) were additionally inspected at page scale. No clipping, overflow, missing content, or broken page boundaries were observed. A PDF metadata utility emitted a non-fatal `Suspects object is wrong type (boolean)` diagnostic; Typst compilation, artifact generation, page rendering, and text extraction succeeded. This is recorded as a parser warning, not a Typst build failure.

**Remaining:** the Chapter III equation block still contains conditional and duplicated method detail identified in Sections 2–5 above. The next edit must simplify the LHV basis-conversion presentation and condense the long conditional steam/boiler balance without removing measurement validity or uncertainty requirements.


## 9. Executed Chapter III simplification pass

**Current manuscript source:** `manuscript/revised_proposal.typ`, blob `b4d321c5b1f8f1e6271f8069f6226fcbef94c564` (826 lines; 159,337 characters).

Changes since the first theory rewrite:

- **Calorific-value basis:** replaced seven displayed basis-conversion alternatives and their repeated conditional explanation with one as-received NCV relation using as-received GCV, combustible hydrogen, and moisture. The text now explicitly requires the laboratory's exact basis, subtracts moisture-bound hydrogen only when it is included in the reported hydrogen, and requires any dry/air-dried/daf conversion to be documented using the applicable cited method. The conversion remains conditional; it is not represented as a WCO-specific standard. This is an algebraic consolidation of the prior dry-basis relations, not a new measured value or assumed hydrogen content.
- **Steam/boiler balance:** retained expander-inlet steam mass flow, the feedwater-to-expander enthalpy-rise indicator, and the complete boiler control-volume balance as distinct conditional calculations. Condensed the surrounding prose while preserving mass-balance reconciliation, all material outlets/inventory, state-plane distinctions, steam-quality requirements, and the rule to omit a derived duty when required inputs cannot be measured.
- **Pressure basis:** retained the gauge-to-absolute conversion once in the steam calculation section; the instrumentation table now states the measurement requirement without repeating the equation.
- **Uncertainty:** removed the explicit reaction-arm variance display because the final torque arrangement is not selected. The general covariance model remains, with geometry-specific uncertainty contributions described conditionally for reaction arm, rope brake, or torque transducer. Removed repeated fuel-input and instantaneous-power equations from the uncertainty prose; the calculation is referenced to the canonical equations above.
- **Performance maps/statistics:** consolidated repeated instructions into one sequence covering trial-level data, independent runs, means/spread, uncertainty, full maps, matched-load comparisons, maximum-power identification, and the no-inference/no-extrapolation boundary.

The changes preserve the one-feedstock, one-independent-variable research contract, direct shaft-power primary outcome, full input-to-shaft secondary outcome, and the requirement to report steam-side quantities only as supporting measures. No physical apparatus, torque geometry, laboratory reporting basis, or external thermal-input arrangement has been selected.

**Technical basis check:** the as-received GCV/NCV relationships and constants were checked against the current official CHPQA Guidance Note 29 Version 3, GN29.11–GN29.12 (Department for Energy Security and Net Zero, 2026). Its stated conversions cover dry/as-received/daf bases and the latent-heat/hydrogen terms. Applicability to the selected liquid WCO still requires confirmation; the manuscript therefore treats it as a candidate conversion reference, not a WCO-specific testing standard.

**Build status:** the exact source commit above is awaiting its own pinned Typst 0.15.1 CI result. Do not treat the earlier successful run #47842169909 as verification of this later source revision.


## 10. Integrated candidate verification — 7 December 2026

**Current candidate source:** `defense/lean-manuscript-four-member`; manuscript source commit `7c9acd9b3dcf851db060245375936c953698d2d8`; manuscript blob `c71410fed12b75b4835d7e0f9abfda2d1ac5f076` (834 lines, 157,994 characters). The current branch head is later because it contains documentation-only updates; no Typst source changed after the build commit.

**Final content state:**
- Theoretical framework is now explanatory prose; calculation equations live in the method section.
- The as-received LHV equation and moisture-bound hydrogen convention are consolidated; the exact lab reporting basis and method suitability remain unconfirmed.
- The conditional steam/boiler balance, complete energy boundary, uncertainty propagation, and engineering performance-map treatment are concise but preserve the required measurement-plane, mass-balance, covariance, and omission rules.
- The original editable SVG is `manuscript/figures/proposed-system-schematic.svg` (blob `fca2245b8e640c3f392f2f35143eeac659f978ad`). Its figure audit and source-to-feature map are `quality/system-schematic-source-map.md` (blob `6e93ecb371549c33bab9608782a8dcefb9e23fca`).
- The deck source `presentation/defense.typ` (blob `b4aa5defd8011e9f8b2d7505892a98887c99c28b`) labels all four speakers; presenter notes `quality/defense-presentation-notes.md` (blob `061204a9fa38fb8b2d37b4b1fb96453182a399ee`) contain the 4:55 timing and explicit handoffs.
- The role charter, study guide, and quick reference have been synchronized with the four-member speaking plan and the consolidated LHV equation.
- The SVG uses a project-root-anchored Typst asset path; the generated Chapter III PDF contains the same SVG without any coursework-generator or workflow change.

**Exact build:** pinned Typst 0.15.1 [workflow run #47845961008](https://github.com/Afthen/PS1-Research/actions/runs/47845961008) passed on the exact manuscript source commit. Artifact [#16072035803](https://github.com/Afthen/PS1-Research/actions/runs/47845961008/artifacts/16072035803), SHA-256 `e918cbf8fb6f36773fa781712187be85c32dd04583d072999268fa1f4a77b924`. It contains the 46-page A4 manuscript (PDF SHA-256 `7172bd07957522f3ec5d3477f0ffdd4d5471ba2cab42af1c30242d671c3f6ca0`), seven-slide widescreen deck (PDF SHA-256 `c40b3ae29a44444cfd75599f02cf9aba4bc5acd668b4d298670eca812f40e7ec`), and all seven grouped coursework PDFs.

**Visual review:** authorized by owner record #94, which supersedes historical issue #22. All 46 manuscript pages were inspected in contact sheets; pages 5–6, 21–22, and the Chapter III coursework extract's schematic page were additionally inspected at page scale. All seven defense slides were inspected; slides 5 and 7 were additionally inspected at page scale. No clipping, overflow, missing SVG asset, or broken page boundary was observed. The PDF metadata utility still emits a non-fatal `Suspects object is wrong type (boolean)` diagnostic; Typst compilation, artifact generation, PDF rendering, and text extraction succeed. No institutional-format compliance is inferred.

**Remaining gates:** each member's personal comprehension, role confirmation, and rehearsal; institutional template/rubric; laboratory suitability and exact hydrogen reporting basis; actual facility/equipment, calibration, cost, and safety/permit decisions. The documentary adversarial re-challenge is complete in M-193, but Phase 06 remains not passed. No physical apparatus or experimental result is established.


## 11. Research-question and objective linkage index

The manuscript's five research questions and seven specific objectives are the authoritative linkage labels. This index closes the first-pass audit's objective/RQ traceability requirement; it does not introduce new outcomes.

| Equation / relation group | Research-question linkage | Objective linkage | Why the relation is needed |
|---|---|---|---|
| Density, apparent dynamic viscosity, shear-rate range, and conditional Rabinowitsch correction | **RQ1** | **Objective 1**; informs **Objective 3** temperature selection | Characterizes the actual WCO batch and determines whether the selected rheometer range covers the relevant fuel-circuit shear regime. |
| Hagen–Poiseuille limiting model | Indirectly supports **RQ1** only as a stated ideal-flow limitation | **Objective 1** method context | Not a project calculation or a general WCO circuit prediction; it is retained only as a boundary explanation for a Newtonian straight tube. |
| Reynolds, Weber, Ohnesorge, and idealized stoichiometric relations | No direct RQ or objective | None | Theory-only concepts not measured or calculated; their physical meaning remains in prose, without implied droplet-size, atomization-efficiency, or complete-combustion results. |
| Nominal tube shear-rate relation and density conversion | **RQ1** | **Objectives 1 and 3** | Selects rheometer coverage from actual temperature-dependent density and the proposed fuel-circuit geometry; it is not a pump/nozzle performance result. |
| Selected torque measurement model and (P_b=\tau\omega) | **RQ2 and RQ5** | **Objectives 4 and 7** | Converts calibrated force/torque and synchronized rotational speed into the primary measured shaft-power response and identifies the maximum sustained point. |
| Gravimetric WCO mass flow and (SFC_{WCO}) | **RQ4** | **Objective 5** | Reports fuel consumption and WCO-specific consumption; the delivery-plane reconciliation prevents reservoir loss from being mistaken for atomizer flow. |
| Fuel-energy input and as-received NCV/LHV | **RQ1, RQ3, and RQ5** | **Objectives 1, 6, and 7** | Characterizes the feedstock's energy basis and calculates the chemical-energy input required for complete system-input-to-shaft efficiency. |
| Auxiliary real-power sum and optional external thermal input | **RQ3 and RQ4**; efficiency at the selected maximum-power point in **RQ5** | **Objectives 5, 6, and 7** | Completes the energy denominator and records auxiliary power as a supporting performance indicator. |
| System-input-to-shaft efficiency ratio | **RQ3 and RQ5** | **Objectives 6 and 7** | Calculates the secondary outcome across load and at each treatment's maximum-power point using all boundary inputs once. |
| Steam mass flow, state, enthalpy-rise indicator, and conditional boiler water-side balance | **RQ4** | **Objective 5** | Provides supporting steam-system characterization and conditional energy-balance checks; none replaces direct shaft output. |
| Absolute-pressure conversion | **RQ4** | **Objective 5** | Ensures steam properties are evaluated at absolute pressure when the selected instrument reports gauge pressure. |
| Temperature-band separation and uncertainty propagation for torque, power, fuel input, efficiency, and treatment differences | **RQ2, RQ3, and RQ5** | **Objectives 4, 6, and 7** | Determines whether treatment levels and practical response differences are resolvable and reports uncertainty without unsupported population inference. |
| Empirical power/load and efficiency/load maps | **RQ2, RQ3, and RQ5** | **Objectives 4, 6, and 7** | Organizes the measured response and identifies the highest valid sustained shaft-power point and corresponding efficiency. |

**No direct objective/RQ linkage:** theory-only Re/We/Oh and stoichiometric equations were removed as displayed calculations because the current research questions do not ask for droplet size, surface-tension effects, complete elemental combustion balance, or combustion optimization. Their qualitative explanatory role remains in the theoretical framework. The symbol $\\lambda$ is not a separate outcome; retain it only if the final method defines and actually measures/uses excess-air ratio.



## 12. Owner-directed simplification and optical-layout follow-up — 7 December 2026

**Current implementation source:** `manuscript/revised_proposal.typ`, branch `typography/optical-spacing-table-measure`, source commit `3aae2d21d3ec032cd44a9038f56f33e6ef5013ff`, manuscript blob `62912780f4aaf83c0a386426d31e05b7a4f31e3a`; the candidate branch is synchronized with current `main` base `5b6cccfb12fa47a0761e7895725c79e4b82e454f` at branch head `9692d7759562489874426114115ec693b478e087` (documentation-only follow-up after the verified merge commit `8a13f6458c1d8a98e15bdfb1f57bea6356de7e82`). The generated-coursework helper is carried in script blob `c61dd6e7f5ddeaa842b3b340668465a5c37176c1`. The initial implementation and subsequent compiler/layout corrections are preserved in the branch commit history. This section supersedes the corresponding preliminary dispositions above where explicitly stated; earlier baseline inventory remains historical provenance.

- **Optical spacing:** body word spacing is the measured lowercase-`o` advance width. Body paragraph leading is the measured lowercase-`o` glyph-bounds height (x-height); paragraph separation is the measured uppercase-`O` glyph-bounds height (cap height). The TOC measures those same glyph metrics independently at its actual 10 pt size. The named Typst x-height/cap-height edge metrics yielded indistinguishable frames in this embedded-font context, so the source measures the actual `o` and `O` glyph bounds instead. Because the embedded Arial Narrow bold face produced different line metrics that compressed wrapped bold table headings, the source also measures the regular face's ascender and descender and applies those common line-box edges across text weights. Typst `leading` is treated as extra inter-line gap, not total baseline distance. Positive metric assertions fail the build if the required measurements are unavailable or invalid.
- **Table sizing:** all seven manuscript tables with fractional columns now use a Typst-native `measure()` search over complete table height. The feasible search grid uses 2-percentage-point increments, requires each column to occupy at least 10% of usable width, and includes the prior ratio and equal-width baseline. The helper re-establishes the complete measured optical metrics before both candidate measurement and final rendering, including when the generator copies it into coursework extracts. Wrapped cell/header lines and tallest-cell row heights therefore contribute to the objective. The selected result is the minimum over this finite candidate set, not a continuous optimum. Equal line count is not the objective. The conceptual-framework table headings were shortened to concise labels so they remain on one line at the optimizer-selected widths.
**Optimizer-selected fractions (percent of usable table width):** the measured minimum retained each legacy ratio; the equal-width candidate was evaluated but not selected. Values are normalized from the source ratios and confirmed against the rendered column starts, rounded to 0.1%.

| Table | Selected fractions |
|---|---:|
| Controlled conditions / responses | 35.3 / 20.6 / 44.1 |
| Operational definitions | 21.1 / 78.9 |
| Feedstock properties | 22.5 / 32.5 / 45.0 |
| Process stages | 21.8 / 29.5 / 48.7 |
| Variables and operational measurements | 17.5 / 22.5 / 60.0 |
| Research instruments | 25.0 / 27.5 / 47.5 |
| Implementation schedule | 12.5 / 34.7 / 52.8 |

- **Rheology derivative:** the conditional Rabinowitsch–Mooney local logarithmic-slope correction has been removed. The nominal apparent tube-wall shear-rate expression remains only as a screening estimate for the stated straight, circular, steady, fully developed laminar tube assumptions. Measured rheometer flow curves and mandatory direct pressure–flow/gravimetric validation of the complete circuit remain the governing evidence; no extrapolation or geometry transfer is permitted.
- **Shaft-power integral:** the continuous-time integral has been replaced with the arithmetic mean of synchronized torque-times-speed samples. This reduction is valid for equally spaced samples; irregular timestamps or missing samples require a documented time-weighted method or rejection of the affected window. Torque and speed remain paired at each sample.
- **Uncertainty calculus:** the Jacobian/covariance-matrix display and expanded first-order efficiency-ratio variance display have been replaced by a numerical finite-change sensitivity procedure. It perturbs each input by its standard uncertainty in both directions, preserves shared-input covariance, combines independent contributions by root-sum-square, and requires documented Monte Carlo propagation when the output model is materially nonlinear. Treatment-difference uncertainty still accounts for shared calibration/reference covariance. This is a method-expression simplification, not permission to omit uncertainty sources or assume independence.
- **Current expression locations:** apparent tube shear-rate screening near line 615; discrete shaft-power mean near line 793; numerical uncertainty method begins near line 787.
- **Verification:** pinned Typst 0.15.1 compilation passed at code head `9692d7759562489874426114115ec693b478e087` in exact-head PR run [47865575767](https://github.com/Afthen/PS1-Research/actions/runs/47865575767). Artifact [16080996836](https://github.com/Afthen/PS1-Research/actions/runs/47865575767/artifacts/16080996836), archive SHA-256 `a097fa32768d06f1c7cdc17bcea4abb8328d0af3413c809afa117536b95829e3`, contains all ten compiled PDFs. The manuscript PDF is 56 A4 pages (SHA-256 `3081302d9757d07bdd2ecb0795d27dd6b8c60a91b7693731b70d544e5cd7cfde`). The final artifact's 56 rendered pages are pixel-identical to the visually reviewed synchronized-main build; dense table pages 14–18, 24, 27–34, 41–44, 47–48 were reviewed at page scale, and generated Chapter III repeated instrument-table headers on pages 11–13 were inspected at page scale. No overlapping wrapped lines, clipping, overflow, or broken page boundaries were observed. The seven generated coursework and manuscript-related Typst sources compile. This verifies document layout only, not institutional formatting acceptance or physical research feasibility.


## Current Figure 1 implementation — native Typst (8 December 2026)

The earlier SVG inventory above is historical provenance and is superseded by the current native Typst implementation. The authoritative editable source is `manuscript/figures/proposed-system-schematic.typ`; Figure 1 in the manuscript imports this component directly. The generated Chapter III extract invokes the same component's compact layout through `scripts/generate-coursework.py`. No SVG is used by either rendered document.

The native figure retains the six-stage process sequence, WCO conditioning and preheat/fuel delivery, atomizer/burner and combustion air, boiler/feedwater/steam and flue gas, expander, brake/dynamometer and shaft; the fuel, steam, and shaft measurement planes; synchronized data channels; exhaust temperature; auxiliary real electrical power; and the complete system-input-to-shaft boundary. The boundary inputs are WCO chemical-energy rate, auxiliary real electrical power, and optional measured external thermal input. The output is directly measured net shaft power. The shaft-power relationship is authored as Typst math, (P_b = 	au omega). The caption, citation semantics, caveats, and unresolved equipment choices are retained.

Pinned Typst 0.15.1 run [#48013969570](https://github.com/Afthen/PS1-Research/actions/runs/48013969570) passed at exact candidate head `51708c1d1c43366bc51344831c6ded7f7dfe6b5c`; artifact [#16146258063](https://github.com/Afthen/PS1-Research/actions/runs/48013969570/artifacts/16146258063). The 55-page A4 manuscript PDF SHA-256 is `b01e87d1478209cf50b742b208c11441d0b2486873221203cdcd53bc6587b010`; the 32-page Chapter III PDF SHA-256 is `b364c589cc9c0116bed4c6624eb320d9ec5ddbb41043c4e32cdf397898ff4334`. Rendered geometry checks and page-scale inspection passed for the cover, manuscript Figure 1, Chapter III Figure 1, and a representative dense body-text page. Earlier SVG-specific references in the audit are retained only as historical implementation records.
