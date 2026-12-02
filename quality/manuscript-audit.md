# Initial manuscript and adversarial audit

**Audit date:** 2026-12-02  
**Source:** `manuscript/revised_proposal.typ`  
**Rendered artifact inspected:** Typst CI run [46710831032](https://github.com/Afthen/PS1-Research/actions/runs/46710831032), 24-page A4 PDF, Typst 0.15.1.

This is an initial audit, not final acceptance. No experiment has been conducted and no result is inferred.

## A. Text-only writing assessment

The prose was reviewed independently of Typst commands, layout declarations, and mathematical source syntax.

**Assessment:** The manuscript is generally specific to the proposed system and uses cautious, technically qualified language. It identifies one experimental factor, measurable outputs, and limits claims to one feedstock and apparatus. It distinguishes prior studies that use waste engine oil, waste vegetable oil, sludge palm oil, or other waste oils from restaurant-derived WCO.

Repeated future-tense procedural phrasing such as “the researchers will” and recurring transitions that restate scope limitations remain, especially in Chapter III and the researcher-verification notes. Edit these for clarity and concision where repetition does not serve a methodological purpose.

**AI-detector limitation:** No validated AI-text detector was available in this workflow. Therefore no numerical detector score, “0% AI,” or “100% human” result is claimed. Detector scores cannot establish authorship. Revisions should address specificity, accuracy, source support, and the researchers' own documented decisions—not attempt to evade detection. The Typst syntax was excluded from this qualitative prose review.

## B. Formatting and rendered-PDF inspection

**Verified:** The latest CI run successfully compiled the Typst source using Typst 0.15.1. The output is a 24-page A4 PDF. Sampled pages show no obvious clipping or missing text.

**Historical non-compliance at the initial audit source commit:**

- Global text was set to Libertinus Serif, 11 pt, rather than the requested Arial Narrow, 12 pt.
- References were explicitly reduced to 9 pt.
- Running header and footer used 8 pt and 9 pt.
- Word spacing was set to 200%, creating visibly excessive spacing on the cover and some justified lines.
- The cover's author list was compressed into one long line.
- The requested capital-I-height base word spacing had not been measured or implemented.
- The available font archive was not suitable for repository/CI use because it contained only a Bold face and had restricted embedding metadata.

These findings describe the initial audited source, not the current branch head. The font-family and word-spacing blockers remain open; the uniform 12 pt and equation-height follow-up is recorded in Section G below.

## C. Adversarial findings

Severity: **S0** fatal; **S1** major; **S2** significant; **S3** minor; **S4** editorial.

| ID | Severity | Finding / panelist challenge | Required action |
|---|---|---|---|
| M-01 | S1 | **Fuel-flow control remains unvalidated.** A balance/load cell measures mass loss; it does not by itself hold WCO mass-flow rate constant across temperature treatments. | The methodology register now specifies a candidate variable-speed positive-displacement pump with a gravimetric weigh tank, isolated frame/thermal standoff/flexible hose connections, filtered mass-slope feedback, no unaccounted return flow, independent timed gravimetric verification at or near the burner inlet, a predeclared tolerance, and compatibility/pressure-relief checks. Still open until an actual pump/controller is selected, calibrated, and shown to hold the target within that tolerance under hot-WCO and downstream-pressure conditions. |
| M-02 | S1 | **Steam quality may be unidentifiable.** In the two-phase region, pressure and temperature alone do not determine steam quality. A condensate mass measurement determines mass, not enthalpy or dryness. | The manuscript specifies a representative separator-plus-throttling sample path. It now states that the throttled sample must be demonstrably superheated, identifies Rozzia et al.'s at-least-5 °C downstream-superheat value as a confidence reference only, requires the project's acceptance margin to be set from sensor uncertainty and operating range, and clarifies that 5 °C is a calorimeter-outlet criterion rather than a boiler/expander setpoint. Still unresolved: actual boiler pressure/quality range, representative sample extraction, pressure-rated components, mass/temperature/pressure instrument ranges, uncertainty, and PME/DOLE approval. Do not claim the method is validated until these are confirmed. |
| M-03 | S1 | **Pressure equipment is not yet designed or approved.** The manuscript lists safety devices but has no design pressure, capacity, vessel design, materials, calculations, fabrication procedure, inspection plan, or confirmed applicable code. | Obtain a qualified engineer's code determination and documented design review before fabrication or operation. A generic checklist does not establish compliance. |
| M-04 | S1 | **Independent-run count and analysis plan remain to be justified by the final experiment.** | Earlier wording prescribed a priori power analysis, Bonferroni/Holm correction, and a generic sample-size sensitivity table before pilot data and a verified apparatus existed. This statistical prescription is superseded by M-81: calculate the engineering outcomes from measured quantities; report individual runs, repeatability, and propagated uncertainty; make formal inference optional only if the final question and independent-run design justify it. The manuscript still requires a coherent rewrite after the scope/facility gates. |
| M-05 | S2 | **Detailed engineering design is not yet presented.** The proposal describes subsystem functions but does not establish burner type, atomizer/nozzle, chamber geometry, heat-transfer surface, boiler capacity, rated operating envelope, material selection, or design calculations. | Add design requirements, selection rationale, sizing calculations, drawings, and component specifications. Distinguish calculations from assumptions and supplier ratings. |
| M-06 | S2 | **Fuel characterization methods are not yet finalized.** Candidate method families are documented, but the actual laboratory standards, equipment, sample conditioning, and uncertainty remain unconfirmed. | The manuscript now adds acid value and separates measured HHV from derived LHV. Confirm each method with the laboratory, document sample compatibility and method scope, and complete the instrument-specific uncertainty budget before testing. |
| M-07 | S2 | **The energy-balance boundary needs a complete inventory.** The secondary research response and primary system-efficiency metric is steady-state system fuel-to-shaft efficiency; its denominator must include every fuel chemical-energy rate and every active external auxiliary electrical load during the same synchronized window. Startup-only fuel/electricity must be recorded separately; a start-to-stop metric requires complete-cycle inputs. Boiler inventory changes, blowdown, and transient heat storage also need treatment. | Draw a system-boundary diagram; list every fuel and auxiliary stream; define the synchronized steady-state window; account for mass/energy accumulation and blowdown where material; label the result WCO-to-shaft only if WCO is the sole steady-state fuel. |
| M-08 | S2 | **Measurement uncertainty is not yet quantified.** Calibration is mentioned, but no instrument-specific uncertainty budget or propagation result can be completed until instruments and ranges are selected. | The methodology adopts JCGM 100:2008 and its 2026 nonlinearity amendment, and M-106 now requires assessing first-order adequacy; when nonlinearity is significant, use Monte Carlo propagation or higher-order Taylor terms. Complete the instrument-specific budget and propagation through every fuel mass-flow/heating-value term, torque, speed, brake power, auxiliary electrical power, and steady-state system fuel-to-shaft efficiency after equipment selection; include moisture/hydrogen and ash uncertainty where required by the chosen LHV basis, plus steam state/flow uncertainty for any subsystem analysis. |
| M-09 | S2 | **The conceptual framework was initially a table captioned as a figure.** | Corrected in the current source: the three-column object is now captioned “Table 1.” Confirm numbering and references after final layout. |
| M-10 | S2 | **Research locale and feedstock supplier remain unconfirmed.** Equipment layout, fuel quantity, utilities, ventilation, and safe operating conditions depend on the actual facility and oil source. | Confirm site access, WCO supply, collection traceability, utilities, waste handling, and supervision before final design. |
| M-11 | S2 | **The independent-variable manipulation needs a validated operating window.** Treatment levels are intentionally unset, but no preliminary protocol or criteria define feasible, safe, and sufficiently separated temperature levels. | Define viscosity-temperature characterization, preliminary test sequence, sensor location, stability criteria, upper temperature limits, and stop conditions before assigning T1–T3. |
| M-12 | S1 | **The proposed closed steam generator appears likely to meet the broad Rule 1160 definition of a steam boiler.** Rule 1162 requires a permit before installation/operation and design documents for locally fabricated boilers; Rule 1162.01 adopts current editions of ASME BPVC, ASME piping, API, ISO, and PSME codes. | Rule 1160 and the 2005 amendment to inspection/testing requirements have been added to the manuscript and bibliography. The researchers must obtain DOLE Regional Office confirmation of classification, permit, inspection/testing route, and applicable current code editions before design/fabrication. |
| M-13 | S3 | **The literature gap remains provisional.** The manuscript correctly limits its claim, but the Philippine search is explicitly incomplete and some adjacent studies are not restaurant-WCO studies. | Expand the search across Philippine repositories, theses, conference proceedings, and international databases; document search terms, dates, and inclusion criteria. |
| M-14 | S3 | **The working PDF contains researcher-verification notes.** They are explicitly marked not for submission but occupy the final page. | Keep them in the working copy while unresolved; move them to a separate internal checklist before producing a submission copy. |
| M-15 | S3 | **Repeated future-tense constructions reduce readability.** | Consolidate repeated procedural wording without removing operational detail or changing the researchers' intended methods. |
| M-16 | S1 | **The original problem statement used a tautological gap:** it described the absence of data for the proposed apparatus and selected feedstock, which is true of any newly proposed apparatus and does not establish a literature gap. | Revised the statement to identify the specific combination not established in the studies reviewed to date, with explicit provisional language and a requirement for a broader search. Reassess this claim after the expanded literature review. |
| M-17 | S1 | **Mechanical design responsibility is a statutory gate.** RA 8495 Sections 33(a) and 35 restrict responsible charge of mechanical designs/plans and require designs, plans, layouts, and specifications to be prepared by or under the responsible charge of and duly signed and sealed by a Professional Mechanical Engineer. | RA 8495 has been added to the manuscript and references. Engage a licensed PME to take the required responsible charge and confirm the exact scope of professional review/signature/seal before any fabrication. |
| M-18 | S1 | **The initial literature review missed several directly comparable studies.** Wirawan et al. (2017) varied WCO preheating temperature and pressure; Sudarno et al. (2025) measured steam production and efficiency using a preheated WCO stove; Irawan et al. (2026) tested a WCO-fueled steam-pressurized burner; and Fernanda et al. (2026) integrated a waste-oil boiler. The novelty claim was too broad until these were considered. | Four studies were added and the former steam-output gap was narrowed at that stage. This disposition is superseded by M-61: the researcher later selected mechanical shaft power as the useful output. Continue the source audit against brake/shaft power and fuel-to-shaft efficiency; do not retain the former steam-as-final-output gap. |
| M-19 | S1 | **Fernanda et al. (2026) and its 2025 UMSIDA preprint contain material energy-balance and pressure-boundary design defects.** The preprint is a calculation/CFD design, not a physical performance test. Its abstract reports 0.0170 kg/s steam, 38.382 kW heat input, and 1.2 kg/h fuel consumption. However, its displayed fuel equation using 50,445 kJ/kg and 60% efficiency gives about 4.56 kg/h; its preceding 38 MJ/kg assumption gives about 6.06 kg/h. The steam calculation uses 100 °C/1-atm latent heat despite a planned 2-bar boiler. It applies a cylindrical thin-wall equation with a 20 cm radius to a 40 cm cubic vessel, which does not establish flat-panel integrity. CFD predicts up to 531 m/s through a 4 mm nozzle without physical validation. | Expanded the audit to inspect the full 2025 preprint. Treat the article/preprint as one project lineage and cite only as a design precedent for steam-assisted waste-oil combustion. Do not repeat the reported fuel/steam performance, CFD output, 2.14 mm thickness, or safety claim as validated results. The proposed project must independently establish the pressure-vessel design and energy balance under the applicable code and PME/DOLE review. |
| M-20 | S2 | **Wirawan et al. (2017) reports preheater setpoints of 350–390 °C while citing a WCO flash point of 309 °C.** The flash-point value is cited from an earlier source rather than measured in that study. | Do not transfer these setpoints to the present apparatus. Determine treatment levels from the actual feedstock's measured properties and a licensed PME's safety review. |
| M-21 | S1 | **A potentially overlapping Philippine thesis was found only through an unauthenticated third-party mirror.** The document excerpt is titled “Design and Development of Used Oil-Powered Stove with Built In Off-Grid Micro Steam Generator” and attributes itself to a BS Electrical Engineering thesis at the University of Southern Mindanao–Kidapawan City Campus. The mirror metadata inconsistently lists a different school/course. | Public-source retrieval was exhausted without an authenticated institutional record or full text; the researcher cannot contact USM. Exclude the third-party mirror from the RRL, bibliography, and technical claims. Retain only as an unresolved internal prior-art risk; do not claim no similar Philippine work exists. Issue #9 is closed with no researcher action required. |
| M-22 | S2 | **Asmoro et al. (2025) is a close WCO-stove comparator.** It reports 54.4% WBT thermal efficiency and 430.1 W electrical consumption, but reports electricity separately from the fuel-only thermal-efficiency denominator. Its fuel feed uses timed solenoid pulses rather than a demonstrated constant mass-flow controller. | Added to the manuscript and evidence matrix. Explicitly distinguish net system efficiency and continuous mass-flow control from this stove's reported thermal efficiency and pulsed fuel delivery. |
| M-23 | S2 | **Simpao et al. (2026) is a recent Philippine WCO-stove study.** It evaluates WCO, WEO, and a 50:50 blend using a TOYA burner, with thermal efficiency and emissions outcomes. | Added to the Philippine related-studies section. It does not test pressurized steam generation or burner-inlet preheating temperature; the full conference paper should be inspected before detailed numerical comparison. |
| M-24 | S1 | **The LHV measurement description risked conflating gross calorific value with lower heating value.** An oxygen-bomb calorimeter ordinarily reports gross/higher heating value; LHV requires a water-vapor correction based on hydrogen content and moisture or another validated method. | The manuscript now separates HHV measurement from LHV derivation and requires the hydrogen/moisture basis, equation, and uncertainty to be documented. Laboratory capability and the final method remain to be confirmed. |
| M-25 | S2 | **Trial independence is asserted but not operationally defined.** Repeated runs on one apparatus can be correlated by thermal carryover, startup state, day, or feedstock batch. | The manuscript now defines an independent run as a full startup–steady-state–shutdown cycle after return to specified starting conditions and requires randomized order and blocking where material. Validate the reset and account for day/batch effects in the final analysis. |
| M-26 | S2 | **Steam/condensate mass collection lacks an explicit water mass-balance closure.** Blowdown, venting, relief discharge, leaks, retained boiler inventory, and incomplete condensation can bias steam rate and efficiency. | The manuscript now requires recording these streams and checking a water mass balance for each trial. Define capture efficiency and flag trials with unquantified losses. |
| M-27 | S2 | **Simpao et al. (2026) contains internal interpretation issues that must not be repeated.** It describes 19.8% efficiency as within a Tier 3 threshold of ≥20%, although 19.8% is below that threshold; it also compares short-duration pollutant samples with longer-period WHO averages and appears to mix CO units (ppm versus g/MJ) in its tier discussion. | The manuscript cites only the reported WCO/WEO stove comparison and does not repeat the paper's safety/tier conclusions. Treat its efficiency and emissions values as the authors' reported results, not as proof of standards compliance or indoor safety. |
| M-28 | S1 | **Namoco et al. (2017) is a direct Philippine pressurized-WCO-stove precedent.** It modifies a pressurized kerosene stove for restaurant WCO, with a fuel vaporizer and nozzle changes. The stated 30 psi is fuel-tank pressure, not steam pressure, and the copper coil vaporizes fuel rather than generating water steam. | Added to the Philippine literature review and references. The study does not test a water-steam boiler, burner-inlet temperature as a factor, or net system efficiency. Preserve this distinction in the gap statement. |
| M-29 | S1 | **ISAT U's 2024 library catalogue records a BSME thesis titled “Pressurized Used Cooking Oil Stove.”** Its full text is not exposed in the catalogue, so the actual apparatus and results are unknown. | Added as a verified catalogue record, not as a verified technical result. Obtain the full thesis from ISAT U and compare its fuel system, pressure arrangement, steam subsystem (if any), test variables, and performance data before accepting the Philippine novelty claim. |
| M-30 | S1 | **Wibowo et al. (2023) is a direct waste-oil/steam-assisted burner comparator.** It integrates a water-steam tank into a used-lubricating-oil incinerator and reports 0.2–2.5 bar pressure readings, but steam is used to intensify combustion, not as useful output. The PDF lists seven authors while the publisher HTML citation metadata lists only Hadi Wibowo. | Added using the PDF title-page author list, with the metadata conflict recorded. Do not claim steam-assisted waste-oil combustion is new; distinguish the fuel type, steam purpose, controlled factor, and full system boundary. |
| M-31 | S1 | **Nur Ichsan (2023) is a close WCO/steam-assisted jet-stove thesis.** It tests WCO, used lubricating oil, and blends with added water vapor; steam enhances the flame rather than serving as final useful output. Chapters IV–V are restricted. Its abstract reports a used-oil thermal-efficiency value of 1.01, physically implausible if interpreted as a fraction. | Added as an official thesis record. Use only the accessible abstract/Chapters I–III for scope; do not use its efficiency result as a benchmark until the restricted calculation and results chapters are obtained and audited. |
| M-32 | S2 | **Hernady et al. (2019) demonstrated a preheated WCO burner.** It uses direct and burner-heat preheating modes to reduce viscosity, but does not measure or control burner-inlet temperature. Its reported 'calorific value' is in J/s and its emissions check is limited to SO₂ with two absorbance readings. | Added to the WCO-burner literature review. Do not treat its heating-value numbers as valid fuel properties or its SO₂-only result as comprehensive emissions/safety evidence. |
| M-33 | S2 | **Pratama et al. (2025) is a WCO burner-geometry comparator with measurement inconsistencies.** It varies burner air-hole count, uses a thermogun for surface temperature, and has an abstract/table mismatch about the WCO maximum temperature. | Added to the literature review with limitations. Do not treat its reported surface temperature as flame-gas temperature or use it as a preheating setpoint. |
| M-34 | S1 | **Irawan et al. (2025) is a close WCO/steam-assisted incinerator comparator.** It reports 0.75 kg/h water-steam flow and 35% thermal efficiency for WCO, but steam is used as combustion assistance and not final useful output. Full text has since been inspected; M-47 documents the 0.75/75 kg/h steam-flow discrepancy and dimensionally unresolved efficiency denominator. | Superseded by M-47. Retain the paper as a configuration precedent only; do not use its efficiency or steam-flow values quantitatively. |
| M-35 | S1 | **Chamidy et al. (2025) is a steam-pressurized WCO/used-oil stove comparator.** It reports steam formation after about 25 minutes, with steam pressure used to push the fuel-air mixture; fuel composition, not preheat temperature, was varied. The publisher HTML lists one author while the PDF lists six. | Added using the PDF title page author list and full text. Distinguish combustion-assist steam from useful steam output and retain the metadata discrepancy in the citation audit. |
| M-36 | S1 | **Wibowo (2025) reports a CAD-designed/fabricated WCO stove with preheating; its abstract reports about six minutes to a stated 315–330 °C “flash-point” range and about 450 °C average combustion temperature.** The meaning of the “flash-point” label, sensor location, actual WCO inlet temperature, and safe operating basis are unresolved. | Added as an official UNTAG Cirebon thesis record. Do not adopt the stated flash-point range as a setpoint; obtain the full thesis and verify sensor location, actual oil temperature, fuel flow, safety analysis, and experimental method. |
| M-37 | S1 | **Marwanto (2025) reports a preheated WCO stove and a 2 L water-heating test.** The abstract reports about 450 °C chamber temperature after nine minutes and 21 minutes to heat 2 L from 34 °C to 100 °C, but no measured burner-inlet temperature, fuel mass flow, steam pressure/quality, or useful pressurized-steam delivery. | Added as an official UNTAG Cirebon thesis record. Obtain the full thesis and determine whether it is the same prototype as Wibowo (2025) or a separate project before treating the records as independent studies. |
| M-38 | S1 | **Yulianto (2022) and Wibowo et al. (2023) are one used-oil/water-steam burner project lineage, not independent replications.** The official UPS repository identifies Yulianto as the thesis author; the 2023 publisher PDF includes Aries Yulianto as a coauthor and repeats the 1/2/3 mm nozzle design and pressure/time results. Steam is used to intensify the flame, not as final useful output. The 2023 article's abstract and thesis abstract report T1=103.5 °C for the 1 mm nozzle, but the article's three table readings (109.7, 109.0, 109.8 °C) average to 109.5 °C, matching its table mean. | Full-text comparison confirms the project lineage. Updated the synthesis to avoid treating the thesis and article as independent studies. Retain the source's internal T1 discrepancy and distinguish used lubricating oil/combustion-assist steam from the proposed WCO useful-steam boiler. |
| M-97 | S2 | **Two Chapter I WCO-property background claims lack direct in-text citations:** WCO property variability under repeated frying/storage and the temperature dependence of vegetable-oil/WCO viscosity. | Supporting sources have been verified and entered in the internal evidence matrix/source log: Awogbemi and Von Kallon (2024) for property variability; Khalighi et al. (2025) for measured raw-WCO viscosity-temperature behavior. Add citations and bibliography entries during the substantive rewrite after Phase 03 feasibility and Phase 04 gap/source gates. Keep them as background/methods support, not additional core RRL rows; no manuscript edit is authorized in this pass. |
| M-106 | S2 | **First-order uncertainty propagation may be inadequate for nonlinear measurement models.** The fuel-to-shaft efficiency ratio and heating-value basis conversions are nonlinear. | The manuscript now requires assessing first-order adequacy and using Monte Carlo propagation or higher-order Taylor terms when nonlinearity is significant, per JCGM 100:2008/Amd.1:2026. Instrument-specific input distributions, covariance, and numerical model adequacy remain pending instrument selection and pilot data. |
| M-107 | S2 | **The manuscript did not explicitly define how synchronized torque/speed samples become a sustained brake-power value.** Multiplying separately averaged torque and speed can bias the result when both fluctuate. | The brake-power section now requires calculating instantaneous power from matched torque/speed samples and averaging those products over the predeclared steady-state interval. If channels cannot be synchronized, the approximation and its uncertainty impact must be documented. Actual acquisition-system capability and time-base validation remain pending equipment selection. |
| M-108 | S2 | **Boiler-operating personnel requirements are not yet resolved.** Rule 1162(7) refers minimum boiler-operating personnel to RA 8495, but the rated capacity/classification is unknown and the official 2001 Rule text and OSHC-hosted 2020 consolidated PDF disagree on the referenced section number. | The manuscript now requires DOLE confirmation of any applicable operator/personnel requirement after the prototype's rated capacity and classification are established. The 2001 Supreme Court E-Library Rule text points to RA 8495 Section 34; the OSHC 2020 PDF prints Section 36. RA 8495 itself identifies Section 34 as Personnel Required in Mechanical Plant and Section 36 as Practice Not Allowed for Firms and Corporations. Treat the 2020 cross-reference as an unresolved source discrepancy; do not infer a staffing requirement or exemption. Obtain written DOLE clarification before operation. |
| M-109 | S2 | **The manuscript's explicit auxiliary-load examples omit the condenser/cooling-water auxiliaries identified in the engineering plan.** If the selected expander requires a powered cooling-water pump or condenser fan, omitting it would understate steady-state external electrical input and overstate fuel-to-shaft efficiency. | The system-boundary and instrument descriptions now explicitly include any cooling-water pump or condenser fan used by the selected arrangement, while retaining the rule that only equipment inside the declared boundary is counted. The actual condenser arrangement and auxiliary inventory remain facility/expander-dependent; identify each included device before testing and measure its real power over the synchronized steady-state window. |
| M-110 | S2 | **The local measurement-standard accuracy claim is misattributed, and instrument accuracy is conflated with measurement uncertainty.** PNS/BAFS 397:2024 contains no torque/speed accuracy figures; the 0.5% speed value previously attributed to it is unsupported. PNS/BAFS PABES 302:2020 lists 1% minimum scale of accuracy for torque and rotational speed, but this is an adjacent tractor-test benchmark, not a steam-expander requirement or a combined uncertainty budget. | Rechecked both official standard texts. Corrected the methods/engineering/source registers and manuscript: use 1% of measured value or better as a provisional project instrument-performance target informed only by PNS/BAFS PABES 302:2020; describe PNS/BAFS 397:2024 only as a calibrated/stabilized dynamometer test-method precedent. Explicitly calculate the complete measurement-chain uncertainty separately. Both standards are outside the steam-expander scope and do not establish compliance. |
| M-111 | S2 | **Rotating-machinery hazards are underrepresented in the manuscript's safety section.** The engineering plan requires shaft/coupling/brake guarding, overspeed protection, secure mounting, possible rotor/flywheel containment, and brake heat management, but the manuscript's safety paragraph focuses on pressure/fire/electrical hazards. | Added explicit rotating-part guarding, independent overspeed protection, secure mounting, conditional containment for a flywheel/high-energy rotating mass, brake thermal capacity/heat rejection, and stop/trip criteria for overspeed, abnormal vibration, guard failure, loss of required cooling, or uncontrolled load/shaft behavior. Final device-specific design and PME review remain mandatory; no apparatus configuration is assumed. |
| M-112 | S2 | **The manuscript safety section omits independent preheater overtemperature protection.** The engineering plan requires a separate high-temperature cutout and fail-safe fuel shutoff because the normal controller/setpoint alone is not a sufficient protection against sensor/controller failure or loss of fuel flow while heating. | Added an independent preheater overtemperature cutout separate from the normal controller and a fail-safe fuel shutoff to the manuscript safety requirements. Stop/trip criteria now include sensor failure and loss of fuel flow during heating. Device selection, setpoint, reset logic, and PME/process-safety review remain open. |
| M-114 | S2 | **The manuscript's combustion-safety provisions say only 'ventilation' and do not define source capture or workplace-exposure verification.** Combustion products could accumulate or permeate occupied work areas if the selected burner is tested indoors or near people. | The manuscript now requires source capture and safe exhaust discharge, an OSH-approved general/local ventilation and workplace-monitoring plan for indoor/near-occupied testing, and calibrated ambient CO/other contaminant measurement where warranted. DOLE OSH Standards Rules 1076.02–1076.03 and 1077.03 support air supply, point-of-origin contaminant removal, and workplace measurement. No numeric exposure threshold or continuous-monitoring requirement is invented; qualified OSH personnel must set the plan and stop/evacuation criteria against applicable limits. |
| M-113 | S2 | **The energy-boundary wording covers external electrical auxiliaries but does not define the treatment of any mechanically shaft-driven process auxiliary.** If such a load is taken off upstream of the brake measurement plane, gross shaft output could be reported as useful output even though part of it is consumed internally. | Added a measurement-plane rule: either measure net shaft power downstream of the mechanical auxiliary takeoff or separately measure and subtract that auxiliary's shaft-power demand from gross shaft power. The actual drivetrain/auxiliary configuration remains unselected; do not assume a shaft-driven load exists. |

## D. Priority order

1. Resolve M-01 through M-03 before claiming that the experiment is adequately specified; M-04's former mandatory power-analysis prescription is superseded by M-81.
2. Resolve M-05 through M-08 before freezing equipment design and measurement procedures.
3. Resolve M-10 through M-12 before fabrication.
4. M-09 has been corrected by relabeling the three-column object as Table 1. M-16 has been corrected provisionally with a bounded literature-based gap statement. M-18 adds four close comparators; M-22 and M-23 add WCO-stove electrical-consumption and Philippine stove comparators; M-28 and M-29 add important Philippine pressurized-WCO-stove precedents; M-30 and M-31 add integrated waste-oil/steam-assisted combustion precedents; M-32 and M-33 add WCO preheating and burner-geometry studies with important measurement limitations; M-34 and M-35 add further steam-assisted WCO/waste-oil combustion precedents; M-38 traces the related 2022–2023 used-oil/steam-assisted burner lineage. M-36 and M-37 add a recent UNTAG Cirebon WCO-preheater thesis cluster requiring full-text review. M-19, M-20, and M-27 document comparator limitations and prevent unverified literature values or conclusions from becoming design targets. M-24 separates HHV measurement from LHV derivation; confirm laboratory capability and the calculation basis. M-25 and M-26 now require independent-run definitions and water/steam mass-balance closure. Resolve M-13 through M-15 during manuscript revision.
5. Authenticate M-21 through the University of Southern Mindanao before accepting the local novelty claim; resolve M-22 and M-23 comparisons in the final literature synthesis.
6. Resolve M-01 by selecting, calibrating, and validating the continuous fuel-flow controller; resolve M-02 by selecting the steam-state measurement method; apply M-81's pilot-informed engineering uncertainty/precision approach, with formal inferential statistics only if justified by the final independent-run design; and complete the instrument-specific M-08 uncertainty budget.
7. Complete typography only after a licensed font route is established.

## E. Initial acceptance snapshot (historical; see README and master execution plan for live status)

- Typst compilation on `research-hardening` commit `8fc4c8b7b21484e927a72cb7280fccd0767a4f86`: **PASS** (run 46719505636).
- PDF generation: **PASS**, 28-page A4 output.
- Sampled visual inspection: **PASS with formatting defects**; reviewed fuel-property/instrument tables, experimental procedure, and references. No clipping observed in sampled pages.
- Requested typography: **FAIL / pending licensed Arial Narrow 12 pt font**; current source still uses a substitute face and smaller body/reference sizes.
- Citation existence and metadata: **28-reference register completed; one author attribution corrected; new close comparators added**.
- Citation-to-claim support: **partially audited** with a claim-evidence matrix; not every cited source has received a full-text claim-by-claim check.
- Experimental design and measurement defensibility: **not yet accepted; S1 findings remain open**.
- Pressure-equipment compliance: **not established**.
- AI-detector percentage: **not available and not asserted**.

This snapshot predates later source and manuscript-audit updates. The current manuscript bibliography has **33 entries**, and the lean Chapter II core remains **8 Philippine/local + 7 international**. The initial visual inspection recorded above is historical only. Per researcher issue #22, no further visual checks, PDF contact-sheet reviews, page-layout inspections, or visual/layout fixes may occur until the substantive manuscript is final and explicitly locked; Phase 07 is then a single final-production pass.


## F. Preview pipeline and typography finding — 2026-12-02

### M-39 — S2: the current word-spacing declaration does not implement the requested capital-I-height spacing

The manuscript currently declares `#set text(..., spacing: 200%, ...)`. In Typst, `text.spacing` controls the amount of space **between words**, and a relative value of 200% doubles the font's normal space-character width. It does not set the gap equal to the height of a capital “I”. This explains the excessive cover and justified-line gaps already observed. The exact requirement must be implemented as a measured absolute word-space length using the selected, licensed font and final body size. Do not guess the measurement while the required Arial Narrow face is unavailable.

Reference: [Typst text reference — spacing](https://typst.app/docs/reference/text/text/).

**Disposition:** Open. Retain as a formatting blocker until the licensed font files and their embedding terms are confirmed. Then measure the capital-I glyph height at the actual body size, set the global word spacing to that length, and visually inspect the cover, justified paragraphs, tables, and references.

### Preview workflow verification

- Added an automated PDF publication step to `.github/workflows/typst.yml`.
- A successful push-triggered Typst build on `research-hardening` now commits only the latest `manuscript/revised_proposal.pdf` and a source-commit pointer to the orphan `typst-preview` branch.
- Verified successful build and publication: [run 46784227041](https://github.com/Afthen/PS1-Research/actions/runs/46784227041), source commit `de3d069bc52f2636eb9b40e9d4848ff320bc9772`.
- Verified preview branch metadata points to that source commit.
- Preview: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf
- The preview branch is generated output only; never edit it manually or merge it into `main`.


### M-40 — S2: refine the closest-comparator record and resolve a byline metadata conflict

A fresh full-text inspection of Sudarno et al. (2025), *Optimizing Used Oil Stove Performance with Various Fuel Types and Preheating Systems* (TURBO 14(1), 180–189; DOI 10.24127/trb.v14i1.4106), confirms that the study reports 1.697 g/s steam production, 0.213 g/s fuel consumption, and 54.51% WBT thermal efficiency for its used-cooking-oil condition. The WCO was obtained from household waste, not the proposed single traceable commercial-establishment batch. The independent factor was fuel type (WCO, used motor oil, and new oil) with a ring-plus-spiral preheater; it did not vary measured WCO inlet temperature. The WBT used an open vessel and measured water heating/evaporation, not pressurized steam delivered from a boiler. Its efficiency equation uses fuel energy as the denominator and does not show external blower electricity there.

A bibliographic conflict was resolved using the official University of Muhammadiyah Ponorogo repository record and thesis front matter: the student's name is Arya Eka Rahmatulloh. The publisher HTML/Crossref metadata spells it “Ramatulloh,” while the article PDF byline and the official thesis record use “Rahmatulloh.” The manuscript bibliography has been corrected to the primary byline/official thesis spelling. The 2024 thesis and 2025 article are the same underlying research lineage and must not be counted as independent experiments.

**Disposition:** The author spelling is corrected; retain the metadata discrepancy in the audit. The existing gap paragraph is directionally accurate. This comparator prevents any claim that preheated WCO stoves have not produced steam. It does not by itself resolve whether the proposed exact pressurized-steam/temperature/energy-boundary combination is novel.


### M-41 — S1: the proposed pressurized steam vessel is presumptively within the Philippine boiler definition; regulatory clearance is a fabrication/operation gate

DOLE Rule 1160 (2001), Rule 1161(1), defines a steam boiler as a closed vessel in which steam or other vapor is or is intended to be generated above atmospheric pressure by fire, products of combustion, electricity, or another heat source. Rule 1162(1) states that no boiler shall be installed or operated in the Philippines without the required permit. Rule 1162(3) requires an application to locally fabricate a boiler with design drawings, computations, and specifications. Rule 1162.01 adopts the latest revisions of listed standards, including the ASME Boiler and Pressure Vessel Code, for fabrication and inspection. The proposed concept—combustion-heated generation of pressurized steam in a closed vessel—appears to fall within this definition on its face. Rule 1162.02 was amended by DOLE Department Order No. 74-05; the applicable inspection/testing provisions must be read with that amendment, not from the unamended 2001 text alone.

**Disposition:** Treat regulatory applicability and the permit route as a hard pre-fabrication/pre-operation gate, not a paperwork item to settle after the prototype is built. Obtain written classification and procedural guidance from the DOLE Regional Office with the relevant technical safety inspector/available PME, and have a licensed PME determine the applicable design code, category, fabrication/inspection/test route, and required professional responsibility. Do not assume that student-scale, low-capacity, low-pressure, or research-only use is automatically exempt. No vessel construction, pressure test, or firing trial should proceed on the basis of an informal interpretation. This audit records the apparent rule text; it does not substitute for a regulatory determination or professional design approval.

Primary legal texts: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/39869 and https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/11/52457.


### M-42 — S3: reference list was not alphabetized

The manuscript uses APA-style author-date citations, but the 39-entry reference list was not alphabetized by first author/organization. The entries were reordered alphabetically, with same-author works ordered chronologically, while preserving the 39 source records.

**Disposition:** Corrected in manuscript commit 63a7ba4f2e7e12e25785f701a3bdff4cb1e9c103. Verify the generated PDF after Typst CI completes. This correction does not close the separate source-to-claim audit or the M-40 author-name metadata conflict.


### M-43 — S1: Fernanda et al. (2026) is a publication from a calculation/CFD design lineage with unresolved internal inconsistencies

The publisher's 2026 article page is linked to a 2025 UMSIDA preprint by Fernanda and Mulyadi. The preprint explicitly describes thermodynamic design calculations and CFD, and recommends future physical testing; it is not evidence of a tested boiler or burner. Its abstract reports 0.0170 kg/s steam, 38.382 kW heat input, and 1.2 kg/h used-oil consumption. However, the displayed fuel equation using 50,445 kJ/kg and 60% efficiency gives approximately 4.56 kg/h, not 1.2 kg/h. The preceding text instead states 38 MJ/kg, which gives approximately 6.06 kg/h. The steam rate is calculated using 2257 kJ/kg latent heat at 100 °C/1 atm even though the design specifies 2 bar and does not clearly identify gauge versus absolute pressure. The 40 × 40 × 40 cm cubic vessel is checked with a cylindrical thin-wall equation using a 20 cm radius; this does not establish the integrity of the flat vessel panels. The reported 0.0170 kg/s flow and up to 531 m/s nozzle velocity are CFD outputs and have not been independently validated by a physical test.

**Disposition:** M-19 is expanded and severity raised to S1. Do not use the reported fuel consumption, steam rate, CFD velocities, 2.14 mm wall thickness, or safety assertions as design benchmarks. Treat the 2025 preprint and 2026 journal article as one research lineage. The study remains a useful configuration precedent for a waste-oil-fired steam boiler that supplies combustion-assist steam, but it does not establish restaurant-WCO use or steam as final useful output.

Primary sources: https://archive.umsida.ac.id/index.php/archive/preprint/view/8151 and https://ijins.umsida.ac.id/index.php/ijins/article/view/2128.


### M-44 — S2: Yulianto thesis/Wibowo article lineage confirmed; article contains an internal temperature discrepancy

The official UPS repository record identifies Aries Yulianto as the author of the 2022 thesis *Rancang Bangun Tungku Pembakar Sampah dengan Bahan Bakar Oli Bekas*. The 2023 Wibowo et al. publisher PDF lists Aries Yulianto as a coauthor and repeats the same 1, 2, and 3 mm nozzle configurations and pressure/time results. Treat the thesis and article as one research lineage, not independent studies. The 2023 article's abstract and the thesis abstract state T1=103.5 °C for the 1 mm nozzle, but its results table lists 109.7, 109.0, and 109.8 °C, whose arithmetic mean is 109.5 °C (also the table's stated mean). The 103.5 °C value is therefore inconsistent with the table and likely a transcription error; do not use it without qualification.

The article's method reports one litre of water and one litre of used oil per test and notes that a little gasoline was mixed with the oil to facilitate ignition. Temperature was measured with an infrared thermometer; pressure was read from a gauge; no measured fuel mass-flow rate or complete system-efficiency balance is reported. Steam is used to propel/intensify the flame. This is a pressurized water/steam-assisted waste-lubricating-oil incinerator precedent, not a WCO boiler delivering steam as the final useful product.

**Disposition:** M-38 lineage status is resolved. The temperature discrepancy is recorded as S2. Do not count the thesis and article twice in the literature synthesis. Source records: https://repository.upstegal.ac.id/5890/ and https://engineering.upstegal.ac.id/index.php/Jureng/article/view/39.


### M-45 — S2: Asmoro et al. (2025) fuel-consumption table conflicts with its reported FCR and timed valve delivery

The full publisher PDF reports initial and final fuel volumes of 1.0 L and 0.7 L in all three WBT trials, with boiling times of 2.18, 1.95, and 2.32 minutes. Taken literally, those volume changes imply FCR values of approximately 8.26, 9.23, and 7.76 L/h (mean 8.42 L/h), not the reported 0.45, 0.47, and 0.40 L/h (mean 0.44 L/h). Elsewhere, the paper states that a timer opens the solenoid for 4 seconds every 60 seconds and each opening delivers 6.5 mL, implying 0.39 L/h. The timed-delivery description is broadly consistent with the reported FCR, but the Table 1 fuel-volume entries are not. The paper also calculates 54.4% WBT thermal efficiency without including the separately reported 430.1 W electrical consumption in that denominator.

**Disposition:** Treat 54.4% as the paper's reported WBT thermal efficiency, not an overall system efficiency. Do not reuse its FCR or fuel-volume data without resolving the table inconsistency. The separate electrical-load measurement remains a useful precedent for the proposed complete energy boundary. This is a source-data limitation, not evidence that the proposed experiment should use the same values.


### M-46 — S1: Irawan et al. (2026) contains major fuel-volume and efficiency-reporting inconsistencies

The full publisher PDF for *Evaluation of diaper waste combustion efficiency in a steam-pressed oil waste stove-based incinerator with two air intakes* was inspected. The method/design table specifies a 300 mL fuel charge for each test (p. 347), but Table 6 reports fuel consumption values of 0.9–2.0 L (p. 350), exceeding the stated charge. The abstract reports 70% thermal efficiency for used cooking oil (p. 346), while the detailed graph and conclusion report 42% for used cooking oil and 70% for used motor oil (pp. 351–352). The printed thermal-efficiency equation includes an undefined time factor in the denominator and does not demonstrate a dimensionless energy ratio. The paper's system uses steam to assist the incinerator burn; it does not measure steam as the final useful output. It varies air velocity, not WCO inlet temperature, and does not report a complete steam-system energy balance.

**Disposition:** Treat this as a configuration precedent for a steam-pressurized WCO/used-oil incinerator, not as validated numerical evidence. Do not use the reported 70% WCO efficiency or 0.9–2.0 L fuel-consumption values as benchmarks. Retain only the verified qualitative point that WCO has been used in a steam-assisted incinerator. Reassess the literature gap based on this prior art, but do not overstate its relevance to a boiler delivering steam as the useful product.

Primary source: https://e-journal.pnl.ac.id/polimesin/article/download/8631/5953.


### M-47 — S1: Irawan et al. (2025) steam-flow and thermal-efficiency definitions are internally unresolved

The full publisher PDF for *Performance evaluation of a steam-assisted incinerator using used oil fuels for diaper waste treatment under natural convection* reports a water-vapor flow rate of 0.75 kg/h in the abstract (p. 258), but the methods section states 75 kg/h (p. 259), a 100-fold discrepancy. Its printed thermal-efficiency equation is η = (m_diapers Cp ΔT)/(V_fuel HHV_fuel t). The nomenclature defines V_fuel as volume of fuel (m³), not volumetric flow rate, and no density conversion is included. As printed, the denominator does not establish a dimensionally valid fuel-energy input; if V_fuel was intended as a flow rate, the nomenclature and units are wrong and require correction. The reported 87% (used motor oil) and 35% (WCO) therefore cannot be treated as validated energy efficiencies. The system uses steam to assist incinerator combustion; it does not deliver steam as the final useful output or report a complete boiler/steam-system energy balance.

**Disposition:** Treat the paper as a WCO/steam-assisted incinerator precedent only. Do not use its reported efficiency values or steam-flow rate quantitatively until the source authors or a corrected full text resolve the contradictions. This 2025 study and the 2026 two-air-intake study are related work from the same author group/platform, though their convection configurations differ.

Primary source: https://e-jurnal.pnl.ac.id/polimesin/article/download/P6932-25/4978.


### M-48 — S1: RRL must meet the researcher's local/international balance and ten-year recency rule

The researcher specified on 2026-12-02 that Chapter II must include both Philippine/local and international literature, with the local count strictly greater, and no RRL source older than ten years. The proposal date is 2 December 2026; the exact cutoff is 2 December 2016. For year-only bibliographic records, include 2017 onward. Foundational textbooks, standards, legal authorities, and measurement guidance may remain where needed outside the RRL, but must not be counted as RRL studies. Local classification is based on Philippine research setting/institution/context, not author names. Count distinct works/lineages, not repeated publications.

**Disposition:** Chapter II was reorganized into Philippine and international literature sections and now declares 15 Philippine/local literature records (including one funded R&D project listing) versus 11 international research studies after the later addition of Nur Ichsan (2023) as a close international comparator. The 2005 Pugazhvadivu and Jeyachandran study was removed from the RRL and bibliography. Six recent Philippine sources were added in the first balancing pass; subsequent passes added Catao, Durante, the DOST-PCIEERD project record, and the MSEUF engineering project. This count is provisional pending full-text review of the Magnaye et al. (2024) paper and retrieval of the Gaitan et al. (2024) thesis; the latter is only a catalogue record and no technical finding is attributed to it. Re-run the balance count whenever the RRL changes. Maintain at least a one-study local majority after lineage deduplication.


### M-49 — S2: additional Philippine burner and feedstock projects strengthen the local RRL base

The wider Philippine search located (1) Catao et al. (2023), a University of Mindanao Chemical Engineering thesis on WCO biodiesel synthesis using a durian-peel biochar catalyst (repository abstract only; full text restricted); (2) Durante et al. (2023), a Quezon National Agricultural School Diploma in Agricultural Technology report comparing WCO and LPG in a modified household stove (one-page abstract only; no numerical test data); and (3) a DOST-PCIEERD-funded Xavier University–Ateneo de Cagayan project (1 February 2023–31 January 2025) to design, fabricate, and test a waste-oil-fired porous-media burner for food-industry use. The official project list describes objectives and beneficiaries but not final technical results.

**Disposition:** Added the two research records and the funded R&D project listing to Chapter II with explicit evidence-tier limits. The revised count after subsequent additions is 15 Philippine/local records (14 studies/reports plus one funded R&D project listing) versus 11 international studies. Do not attribute technical findings to the restricted thesis or claim numerical performance from the QNAS abstract or DOST project listing. Obtain the full reports before final submission and novelty approval.


### M-50 — S3: MSEUF completed WCO biodiesel conversion-machine project added as local engineering context

The MSEUF institutional research catalogue identifies a completed 2024 project by Mark Edgar Javier, Jay Prince Quito, and Deo Angelo Tan titled *Modification Design of Used Cooking Oil Biodiesel Conversion Machine*. Its abstract describes a prototype with a stated maximum capacity of 30 L, conversion of used coconut cooking oil to biodiesel, and a combustibility test in a diesel engine. The full report is available only by request, so the abstract does not support detailed design or emissions claims.

**Disposition:** Added as a local WCO-processing equipment study, not a raw-WCO burner or steam-generation comparator. The Chapter II balance is now 15 Philippine/local literature records (14 study/report records plus one DOST-funded project listing) to 11 international studies.


### M-51 — S1: Nur Ichsan (2023) is a close WCO/steam-assisted jet-stove comparator with an efficiency anomaly

The official UPS Tegal repository identifies Deny Aditya Nur Ichsan's 2023 Mechanical Engineering thesis, *Analisis Alat Pembakar Sampah Berbahan Bakar Oli Bekas Minyak Jelantah dan Uap Air*. The accessible abstract and Chapters I–III describe an experimental jet stove using used lubricating oil, WCO, and a blend, with water boiled in a vessel and vapor routed through a nozzle into the flame to intensify combustion. The abstract reports, for WCO, 1 L water evaporation in 8.75 minutes, fuel consumption of 0.17 mL/s, stove power of 248.23 W, and thermal efficiency of 0.36. It reports 1.01 efficiency for used oil, which exceeds 100% and indicates a calculation or energy-boundary problem. Chapters IV–V containing detailed results and calculations are restricted, so the reported values cannot be independently reproduced from the accessible material. The study does not vary WCO preheat temperature or deliver steam as the final useful product.

**Disposition:** Added to the international RRL as a close configuration precedent. Do not adopt its efficiency values as quantitative benchmarks. The source further confirms that WCO/steam-assisted burner systems exist; the proposal's gap must remain bounded to measured inlet-temperature effects on pressurized useful-steam production with a complete auxiliary-energy boundary.

Primary source: https://repository.upstegal.ac.id/7487/.


### M-52 — S1: pressure and temperature alone cannot determine wet-steam quality

The draft listed pressure-temperature instrumentation as part of steam-state measurement and mentioned a calorimeter only as a possible addition. That wording could be misread as allowing dryness fraction to be inferred from saturated pressure and temperature. In the two-phase region, saturation pressure and saturation temperature are dependent; neither identifies the quality $x$. A suitable throttling/separating calorimeter or another validated mass/energy method is required when wet steam is possible.

**Disposition:** Corrected the instrument specification and steam-enthalpy calculation text. The protocol now requires an explicit quality measurement method or a documented alternative energy-balance method; it prohibits assuming $x=1$. This remains an implementation gate until the facility and actual steam measurement equipment are selected.

### M-53 — S1: LHV calculation requires measured hydrogen content, which was not explicit in the feedstock property list

The methodology proposed deriving LHV from HHV using hydrogen content and moisture, but the feedstock-characterization table did not list elemental hydrogen analysis. Without that measurement, the proposed calculation could not be reproduced or assigned a defensible uncertainty.

**Disposition:** Added elemental hydrogen content (preferably CHNS/O analysis) to the required feedstock characterization table, with a validated laboratory method and reporting basis. This remains open until the lab confirms the analytical method and availability.


### M-54 — S2: flash point must not be treated as the safe maximum WCO preheat temperature

The feedstock-property table described flash point as supporting the permissible preheating range. That phrasing could be interpreted as treating flash point as the maximum safe operating temperature. Flash point is a test-specific flammability indicator, not a standalone safe operating limit for a heated, pressurized fuel-delivery system.

**Disposition:** Reworded the table and temperature-selection procedure. The final preheat envelope must be established through qualified PME/process-safety review considering vapor generation, hot surfaces, oxygen ingress, ignition sources, pressure, and material compatibility. The flash-point test informs this assessment but does not set the safe maximum by itself.


### M-55 — S3: Magnaye et al. (2024) preheating condition must not be transferred to raw-WCO burner setpoints

The full PDF for Magnaye et al. (2024) confirms a 55–60 °C WCO preheating step, but this is part of feedstock preparation for aeration-assisted transesterification. The study varies catalyst concentration and reaction time, not burner-inlet temperature, and its product is biodiesel. It is a local pretreatment/process-design comparator, not evidence that 55–60 °C is an appropriate or safe burner preheat setpoint.

**Disposition:** Corrected the RRL paragraph and marked the full text inspected. Do not transfer the reported biodiesel-process temperature to the proposed burner; select the burner temperature range from the project's own WCO characterization and safety review.


### M-56 — S3: Chapter II presentation revised from prose blocks to comparative evidence tables

The researcher requested that the RRL avoid long prose blocks and support at-a-glance reading through tables, figures, and bullets where appropriate. Chapter II has been restructured into compact evidence tables grouped by Philippine/local feedstock and conversion context, Philippine stove/burner and industrial R&D, international burner/atomization research, and international WCO steam/steam-assistance studies. Each row gives the study/setting, its actual method or reported evidence, and its relevance/limitation. A short synthesis compares the four main evidence functions and states the provisional research gap. No figures were added because no original, verified comparative dataset or diagram was needed to improve this literature comparison; decorative or copied figures would not add evidence.

**Disposition:** Implemented and visually checked in manuscript commit `1f76139007e0dc5a7e772afc15776605a1cfd7de`. Typst CI run `46798715624` completed successfully and published the corresponding preview. Pages 11–15 of the 31-page PDF were inspected at full page resolution: the four comparative tables remain legible at 12 pt, repeat their headers across page breaks, and no data row is split or clipped. The long Sudarno row is kept intact; the Philippine/international transition now flows without a forced page break. A reproducible PDF-based grid-search utility was added at `scripts/optimize-rrl-columns.py` (PyMuPDF dependency pinned in `scripts/requirements-layout.txt`). It detects the rendered table grids, derives row line-height and cell padding, calibrates word spacing against the current PDF with zero line-wrap mismatches, and searches column allocations within documented width bounds. The first search moved the common ratio from `(1.35fr, 2.35fr, 2.3fr)` toward `(1.22fr, 2.565fr, 2.215fr)`, predicting a further 0.66% reduction in aggregate row height; a fresh compile and visual inspection of this refined ratio are pending. The full 31-page PDF contact sheet and representative pages have now been inspected; one internal-notes section was moved out of the submission artifact, and a stray brace in the references heading was removed. The final post-cleanup build/visual check is pending.


### M-57 — S3: Submission PDF contained internal notes and a stray reference-section brace

Full-document inspection found two presentation defects. First, the manuscript appended a page titled “RESEARCHER VERIFICATION NOTES — NOT PART OF THE SUBMISSION COPY” to the main PDF and listed it in the table of contents. The 13 unresolved researcher/adviser checks have been preserved in `quality/researcher-verification-notes.md`, and the section has been removed from the submission manuscript so the generated PDF contains only submission material. Second, a standalone closing brace appeared immediately before the references because a previous table-scope transformation had unintentionally inserted a brace after the references heading. The source correction is in commit `c60531d02484c0e741e08d7d29dcc58c3c5e4711`.

**Disposition:** Internal notes preserved separately in commit `f813c39b8e78928410eee8ec13017e3fa86379ce`; removed from the manuscript in commit `6ed665f7912bcafce07383f14952863973748a84`. The stray brace was removed in `c60531d02484c0e741e08d7d29dcc58c3c5e4711`. Final Typst build and PDF inspection are pending.


### M-58 — S2: Additional ISAT U used-oil burner thesis identified; fuel identity unknown

The official ISAT U Library undergraduate-thesis catalogue lists *Used oil Burner with automatic ignition* by Mar Anthony C. Balandra, Mary Glaiza T. Calabit, and Cheryl G. Fernandez (2023), BSEE, call number 0909 B171 2023. The title establishes a local burner/automatic-ignition project but does not establish whether the fuel is waste cooking oil, used lubricating oil, or another oil. No abstract or full text is exposed in the catalogue.

**Disposition:** Added to `quality/unverified-literature-leads.md` as an official catalogue record with fuel type explicitly unknown. It is not added to Chapter II and is not included in the local WCO count until the full thesis is obtained and its fuel is authenticated. Source: https://library.isatu.edu.ph/undergraduate-theses/.


### M-59 — S1: Steam-quality measurement method made conditional and testable

The manuscript previously said only “a suitable calorimetric method,” without specifying a workable measurement path. A candidate combined separating-and-throttling calorimeter is now described. The separator removes and weighs entrained liquid; the remaining sample is throttled; downstream absolute pressure and temperature determine its enthalpy only if it is measurably superheated; the quality of the original sample is reconstructed from the separated-liquid and condensed-vapor masses. The ENEA/CIRTEN report NNFISS-LP3-032 (Rozzia et al., 2011, pp. 89–93) describes separating, throttling, and combined calorimeters and recommends at least 5 °C downstream superheat for confidence.

**Disposition:** Method principle and conditional equations are now specified in the manuscript. This does not validate the apparatus. Operating pressure, expected quality, sampling representativeness, pressure-rated sample line/components, sensor ranges, uncertainty, and qualified PME/DOLE review remain blocking inputs. The 5 °C value is a reference guideline, not a substitute for the project's uncertainty-based acceptance margin.


## G. Uniform 12 pt and full-height equation typography — 2026-12-02

**Status:** Uniform ordinary-text sizing and equation visual-height matching implemented; full institutional typography remains blocked by the unlicensed Arial Narrow route and incorrect base word spacing.

- Body, headings, tables, captions, references, headers, and footers are all declared at 12 pt. Headings are differentiated by bold/italic weight and paragraph hierarchy, not larger type.
- The bundled New Computer Modern Math face is explicitly set to 12.056 pt. The measured lowercase x glyph bounds are 433/1000 em for Libertinus Serif Regular and 431/1000 em for New Computer Modern Math; 12 × 433/431 = 12.0557 pt. The rendered PDF uses NewCMMath-Book for regular math glyphs, whose x-height is also 431/1000 em. This matches visible lowercase equation height to the 12 pt body text rather than matching nominal em-square sizes.
- All fractions are forced to display style. The two calorimeter quality fractions were moved from inline prose into centered display equations so full-height numerators and denominators do not create irregular paragraph line boxes.
- PDF text extraction reports 12.0 pt for ordinary text and 12.056 pt for main math glyphs. The 8.439 pt and 6.028 pt spans are ordinary subscript/nested-subscript math styles, not reduced body text.
- Commit 66ef0fe303b21ba60d04a39b161a00a4c85bfbcb; Typst CI run 46803350850 passed. The 32-page A4 PDF was visually inspected on pages 5–7 and 24–25; displayed fractions are full-height and no clipping was observed on those pages.
- **Still open:** Arial Narrow regular/bold/italic licensing and embedding; replacing spacing: 200% with the required measured capital-I-height base word spacing; full-PDF visual inspection. Do not claim complete institutional-format compliance.

## H. Full-PDF visual review and methodology-table pagination — 2026-12-02

- Reviewed the complete 32-page PDF as a contact sheet and inspected representative full-resolution pages covering front matter, theoretical equations, RRL tables, methodology tables, data-reduction equations, safety considerations, and references.
- The initial pass found that methodology tables on pages 18–22 lacked repeated headers at page breaks; one instrument row was also split across pages, leaving continuation text in otherwise blank cells.
- Added repeated table headers to all 10 manuscript tables and set table cells to non-breakable so rows remain intact. The RRL tables retain their existing repeated headers and row-integrity behavior.
- Typst CI passed on commit b5a0db049d9dbfaba5d2dc716b741507334b4c04 (run 46804327670). The 32-page PDF was recompiled; pages 18–22 confirm repeated headers and intact rows.
- A bibliography entry for Durante et al. (2023) still splits across pages 30–31, leaving a URL continuation at the top of page 31. This is a known Phase 07 pagination item, not a substantive research blocker.
- In response to researcher issue #8, broad Phase 07 formatting is parked until Phase 06 passes. The substantive paper is not finished; Phase 06 remains active with unresolved S1 findings and source/engineering validation tasks.
## I. Direct international pressurized-WCO burner comparator — Hikmah (2022)

- Verified the official EduMatSains article page, DOI 10.33541/edumatsains.v7i1.3869, volume 7 issue 1 (2022), pages 65–76, and full publisher PDF.
- The paper tests WCO combustion in a pressurized stove. A compressor receiver is charged to 5 atm and supplies air for fuel-tank pressurization/atomization; kerosene heats a coil and stabilization chamber; rotameter/flowmeter settings vary primary air–fuel ratio; thermocouples record burner/flame temperatures and a gas analyzer measures exhaust species.
- It is a direct international precedent for pressurized WCO combustion and kerosene-assisted burner preheating. The manuscript must not claim that pressurized WCO combustion or preheating is unprecedented.
- The paper does not isolate measured WCO inlet temperature as an independent factor, report a water-boiling/steam output, close a system energy balance, or state measurement uncertainty/replicate count. Fuel-tank operating pressure is not separately reported; 5 atm refers to the compressor receiver. Its environmental-safety conclusion is not adopted because the gas-analysis basis and units are incomplete.
- The journal describes itself as peer-reviewed, but its SINTA 3 accreditation starts at Vol. 7 No. 2 (2023); this Vol. 7 No. 1 (2022) article is not labelled SINTA 3 accredited.
- Author identity requires final verification: the PDF byline says “Nurhikmah Wahab,” while OJS metadata and the publisher's recommended citation use “Nurhikmah Hikmah” / “Hikmah, N.” The manuscript provisionally follows the publisher-recommended citation; the discrepancy is recorded in the citation audit.
- Chapter II international count increases from 11 to 12; the local majority remains 15 to 12. The bounded gap is narrowed to a controlled, measured WCO inlet-temperature factor and useful pressurized steam output, pending authentication of the USM and ISAT U thesis leads.


## J. Adjacent UNTAG Cirebon steam-prototype thesis records — 2026-12-02

Official UNTAG Cirebon repository records identify three 2025 S1 Mechanical Engineering theses with steam-generation prototypes: Wiguna (2025), *Rancang Bangun Prototype Pembangkit Listrik Tenaga Uap Dengan Memanfaatkan Gravitasi Air*; Komaruddin (2025), *Analisa Kinerja Pada Alat Prototype Pembangkit Listrik Tenaga Uap*; and Subagja (2025), *Pembuatan Prototipe Pembangkit Listrik Tenaga Uap Dengan Memanfaatkan Gravitasi Air*. Their abstracts describe gravity-assisted boiler/circulation arrangements, a turbine/alternator, and prototype performance measurement. The Komaruddin abstract, Chapter I, and bibliography are accessible, but its complete report is restricted; Wiguna and Subagja full reports were not located in the public search.

The records may represent related student work or different prototypes in the same institutional laboratory. The accessible metadata does not establish shared hardware, sequential project stages, or independence. Do not count all three as independent experimental studies or merge them into one lineage without full-text comparison. They are not WCO-fired; steam is used for electrical power generation rather than being delivered as useful process steam. They are adjacent local engineering context, not direct evidence against the proposed WCO burner-inlet-temperature experiment.

Official records: https://eprints.untagcirebon.ac.id/id/eprint/157/ ; https://eprints.untagcirebon.ac.id/id/eprint/232/ ; https://eprints.untagcirebon.ac.id/id/eprint/281/.

**Disposition:** Retain in the internal source register. Do not add to the Chapter II count or submission bibliography until relevance and lineage treatment are explicitly settled. The related WCO-preheater thesis records by Wibowo and Marwanto (with Purnomo index-only) remain a separate possible project cluster; their abstracts do not establish controlled burner-inlet temperature or useful pressurized steam output.


## K. Catalogue-only local thesis and defensible RRL count — 2026-12-02

The Gaitan, Pardilla, and Porras (2024) ISAT U catalogue record was previously grouped in a Chapter I sentence with Namoco et al. (2017) as evidence of WCO use in pressurized stoves. The official catalogue confirms only the thesis title, authors, year, program, and call number; its abstract and full text are unavailable. That is evidence of a local thesis record, not verification of its apparatus, tests, or findings.

**Disposition:** Chapter I wording now distinguishes Namoco et al. (2017), whose pressurized-stove experiment is documented, from the catalogue-only ISAT U thesis record. Chapter II retains the Gaitan row with an explicit no-findings-attributed limitation. The local RRL count is now reported conservatively as 13 studies/reports versus 12 international studies. The DOST-PCIEERD funded project listing and Gaitan catalogue-only thesis are displayed as two additional local context records, not counted as completed studies. The local substantive-study majority remains one.

The USM micro-steam-generator lead remains unauthenticated after public-source search exhaustion and is excluded from the RRL, bibliography, and technical claims. Do not claim that no similar Philippine work exists.


## L. Direct international WCO pressure-stove thesis — Ali (2024)

- Verified the official Universitas Lampung Digital Library record and institutional PDF for Ali Imrhan Febriansyah's 2024 S1 Mechanical Engineering thesis, *Pengaruh Penggunaan Filter Zeolit pada Minyak Jelantah terhadap Hasil Pembakaran*.
- The accessible institutional PDF contains abstract/front matter, Chapters I–III, conclusion, and references, but omits Chapter IV results/discussion. The inspected method uses 200 g activated zeolite to filter 1,000 g WCO, a 5 L fuel tank, 500 mL kerosene for startup/preheating, 1,000 mL WCO, manual fuel-tank pressure variation at 3/4/5 bar, and a 2 kg open-pot WBT. The abstract/conclusion report a 10-minute boil and 34.2% WBT efficiency at 5 bar.
- The 3–5 bar factor is fuel-tank pressure, not boiler pressure. The study does not deliver pressurized useful steam, control burner-inlet WCO temperature, report controlled fuel mass flow, or include auxiliary electrical input in its efficiency calculation. The 34.2% result is an open-vessel stove WBT result and is not a boiler/system-efficiency benchmark.
- Replaced the less-direct Lapirattanakun and Charoensuk (2017) waste-vegetable-oil porous-media burner row in Chapter II with Ali (2024). This keeps the international RRL count at 12 while improving the direct WCO/pressurized-stove comparison; the substantive balance remains 13 Philippine/local studies/reports to 12 international studies, with two local context records shown separately.
- Added Ali (2024) to the manuscript bibliography, bringing the cited-entry count to 38. Updated the claim-evidence matrix, citation audit, RRL balance audit, unverified-lead register, master execution plan, README dashboard, and PROJECT_CONTEXT.
- Sources: https://digilib.unila.ac.id/83292/ ; PDF: https://digilib.unila.ac.id/83292/3/digilib%20ali%20imrhan%20tanpa%20pembahasan%20-%20Ali%20Imrhan.pdf.

**Disposition:** Use this thesis as direct prior art for a pressurized WCO stove and open-vessel water-boiling performance. Do not claim first pressurized WCO combustion or first WCO water-boiling test. Under the revised contract, the candidate gap is controlled burner-inlet WCO temperature versus direct brake/shaft power and steady-state system fuel-to-shaft efficiency, with controlled mass flow, a defined brake load, and every fuel/active auxiliary-energy input included in the synchronized measurement window. Label it WCO-to-shaft only if WCO is the sole steady-state fuel.


## M. Research-gap challenge and preheating prior art — 2026-12-02

- The researcher asked how to handle the possibility that the proposed research gap is not genuine. Issue #11 was answered: treat the gap as a falsifiable hypothesis, document a source universe and search protocol, and pivot if exact/near-exact prior art is found. The formal decision rules are in `quality/gap-validation-audit.md`.
- Full-text review of Wirawan et al. (2017) confirms direct WCO preheater-setpoint variation (350–390 °C) and fuel-pressure variation (3–5 bar), with spray-droplet-size measurement. This defeats any claim that WCO preheating-temperature/pressure effects on atomization are unexplored. It does not report a WBT, useful steam, or a system energy balance.
- The 2011 Sjaffriadi and Sasongko APTECS paper describes a BPPT pressurized WCO stove with kerosene-assisted startup/preheating, WCO tank pressure above 2 bar, and 2 kg water-boiling tests over 30 minutes; it reports 55–60% combustion efficiency and 0.8–3.54 kW output. It is pre-cutoff and is not added to the RRL or bibliography, but it is retained as internal prior art. No broad first-WCO-pressure-stove/WBT claim is permitted.
- Chapter II now uses Wirawan et al. (2017) in place of Anufriev et al. (2022), preserving 12 international works and the 13-to-12 substantive local majority. The reference list remains 38 entries after replacing the removed source.
- The former candidate was measured burner-inlet WCO temperature / pressurized useful-steam output / controlled fuel mass-flow / auxiliary-energy-inclusive system boundary. It is superseded by the researcher's approved shaft-output end-use in M-61. The current candidate is measured burner-inlet WCO temperature versus brake/shaft power and steady-state system fuel-to-shaft efficiency at a defined load, with controlled mass flow and all fuel/active auxiliary energy included in the synchronized window. Label it WCO-to-shaft only if WCO is the sole steady-state fuel. It remains provisional against Saputra (2015), the local mini-PLTU records, and the expanded patent landscape.

**Disposition:** Do not treat the gap as established. The researcher has authorized mechanical shaft power as the useful output and retained WCO burner-inlet temperature as the sole candidate independent variable. The manuscript must not be revised until the updated source and feasibility gates pass and the adviser approves the revised contract.


## N. Direct used-vegetable-oil boiler and pressurized-boiler design prior art — 2025–2026

- **Siricharoenpanich, Juntarakod, and Naphon (2026)**, *Eng*, DOI 10.3390/eng7020056, is a peer-reviewed experimental burner/furnace and 100 L boiler/steaming-oven study using 100% used vegetable oil and glycerol/oil blends. It reports a 3 kg WBT, steam-outlet temperatures of 112–115 °C, 6.0–6.1 m³/min steam flow, and 72.2–73.1% boiler thermal efficiency. It does not report measured boiler pressure or WCO inlet temperature. The WBT method specifies 3 kg water, while Table 6's remaining plus evaporated water totals 6 kg; reported steam-flow units are questionable. Blower electricity is included in economic cost, not in the thermal-efficiency denominator.
- **Feri et al. (2025)**, *JIM: Jurnal Inovasi Mesin*, DOI 10.15294/jim.v7i1.12472, designs a horizontal saturated-steam boiler with 2 bar operating and 4 bar design pressure. Its design section lists firewood and used cooking oil as possible fuels, and describes the chamber for either; however, the abstract and conclusion specify firewood. No WCO-fired prototype or performance test is reported. It is design prior art, not experimental validation.
- **PT Kilang Pertamina International Unit VI Balongan (2025)** patent application S00202508665, official DGIP Patent Bulletin No. 2025/S/02887, discloses electric preheating of filtered WCO above 200 °C, vaporization, blower-supplied air, and a burner producing a reported 600–800 °C flame. Inventor Andromedo Cahyo Purnomo also appears in the UNTAG Cirebon 2025 WCO-preheater thesis cluster. This establishes recent prior art for electric WCO preheating/vaporization, but no boiler or useful steam output. Only the official abstract/bulletin entry has been inspected; full specification and legal status remain unverified.
- Replaced Irawan et al. (2025, 2026) in Chapter II with Siricharoenpanich et al. (2026) and Feri et al. (2025), preserving 12 international RRL studies and 38 bibliography entries. The manuscript now explicitly distinguishes experimental used-oil boiler steam generation from a theoretical 2 bar boiler design that lists WCO but tests firewood.

**Historical gap consequence (superseded by M-61 / issue #13):** WCO/used-vegetable-oil steam generation and a WCO-capable pressurized-boiler design are not novel system concepts. The earlier candidate focused on useful steam output. The researcher later selected direct mechanical shaft power under a brake/dynamometer load and excluded a generator. The current candidate is therefore the controlled external-combustion WCO → boiler → steam-expander pathway, testing measured burner-inlet WCO temperature against direct brake/shaft power and steady-state system fuel-to-shaft efficiency, with controlled WCO mass flow and all fuel/active auxiliary electricity included in the synchronized window. Label it WCO-to-shaft only if WCO is the sole steady-state fuel. See M-61 and the current gap-validation audit; the candidate remains provisional.


## O. Lean RRL/source-pursuit pruning — 2026-12-02

- Applied researcher issue #12: the core RRL now includes only sources whose full text or sufficiently detailed technical content was pursued and which materially support the feedstock context, design, variables, methods, measurements, performance comparison, or gap.
- Removed Bitang et al. (2021) (restricted BSEd thesis), Catao et al. (2023) (restricted full text), Javier et al. (2024) (abstract-only project record), Durante et al. (2023) (abstract-only grey literature), Sabeniano et al. (2018) (adjacent multi-fuel design), Nur Ichsan (2023) (restricted detailed results), and Fernanda et al. (2026) (adjacent design with unresolved fuel/geometry calculations) from the manuscript and bibliography.
- Demoted Ali (2024), Kaushik and Muthukumar (2020), Feri et al. (2025), Gaitan et al. (2024), and the DOST-PCIEERD project listing to a short transparency note; no technical claims are inferred beyond accessible records.
- The resulting core RRL contains 8 Philippine/local studies/reports and 7 international studies. The manuscript bibliography contains 31 entries. The local-majority balance is maintained by pursued, materially relevant studies—not by catalogue-only records or abstract-only sources.
- Reconciled the source set in quality/rrl-balance-audit.md, updated the citation-audit scope, master execution plan, README dashboard, and PROJECT_CONTEXT.

**Disposition:** The core RRL is now lean and evidence-led. Continue full claim-to-source verification and the formal gap-validation gate; do not reintroduce demoted sources as full comparative rows unless their full texts are obtained and they materially change the research argument.


## P. Lean RRL visual and bibliography review — 2026-12-02

- Reviewed the compiled 31-page PDF after the 8-local/7-international RRL pruning.
- Chapter II pages 12–14 were visually inspected: local supply/feedstock table, local stove/burner table, international fuel-conditioning table, and WCO steam-output/boiler table render without clipping or overflow. Comparative synthesis begins directly below the final table after removing an unnecessary page break.
- Page 15 was inspected: provisional gap and transparency note fit without clipping. The literature-balance statement is legible and reports 8/7.
- References pages 29–31 were visually inspected. The 31-entry bibliography is alphabetized, wraps within page margins, and has no visible clipping or overlap.
- Typst CI for the bibliography/synthesis layout commit passed; the later DOST corporate-author citation and PROJECT_CONTEXT-only updates still require the next CI check.

**Disposition:** RRL and bibliography visual review passes for the inspected pages. Full-document contact-sheet/typography review remains open.


### M-60 — S2: Indonesian boiler-design thesis identified; abstract pressure basis is ambiguous

The official Universitas Pancasakti Tegal repository identifies Nur Yasin (2024), *Perancangan Tabung Boiler Untuk Pembuatan Mesin Uap*, a Mechanical Engineering thesis. The abstract describes an LPG-fired wet-steam generator and reports 17 psi operating pressure alongside a separate 100 psi “internal pressure,” a 5 mm alloy-steel shell, an 85% joint coefficient, and SolidWorks static-analysis results including a safety factor of 22. Chapters I–III and references/appendices are listed publicly; Chapters IV–V are restricted.

**Challenge:** The abstract does not explain whether 100 psi is a design, test, or other internal pressure, nor reconcile it with the 17 psi operating value. It does not expose the applicable ASME code section/edition, design calculation basis, material certification, weld examination, relief-device sizing, inspection, or regulatory approval. The abstract's safety-factor claim is not proof of code compliance.

**Disposition:** Added to the internal prior-art register and claim-evidence matrix as Indonesian boiler-design context only. It is LPG-fired, not WCO-fired, and does not test the proposed fuel-temperature factor; do not add it to the WCO RRL or bibliography and do not use its dimensions/pressure/thickness/safety factor as design benchmarks. Full technical review would require the accessible document and independent qualified code review. Source: https://repository.upstegal.ac.id/9642/.

### Issue #13 — mechanical end-use and WCO pre-processing decisions recorded

The researcher confirmed mechanical shaft load as the useful end-use and excluded a generator. The agent explained that atmospheric steam is not a suitable pressure-driven working fluid for a steam expander and that the actual pressure must follow the selected engine's operating envelope and qualified safety design. The researcher also confirmed the need for WCO pre-processing. The fixed candidate preparation train is settling/gravity separation, decanting, coarse/fine filtration, controlled dehydration, homogenization, and sealed storage; full oil distillation/refining is not a default step for direct combustion. Issue #13 is closed after recording both decisions; see M-61 and M-62.


### M-61 — S1: research contract revised to mechanical shaft output

The researcher confirmed that the prototype should deliver useful mechanical shaft power under an applied load and that a generator is unnecessary. The former contract treated steam as the final useful output and explicitly excluded an engine/turbine. The revised candidate system is WCO conditioning → metered atomization → combustion → pressure-rated boiler → steam expander → measured brake/dynamometer shaft load.

**Required manuscript alignment:** Replace steam-generation rate as the primary useful output with maximum sustained brake/shaft power; make steady-state system fuel-to-shaft efficiency the secondary response at the corresponding maximum-power point. Retain steam flow/state/pressure/temperature as supporting measurements. Measure torque and rotational speed directly; calculate brake power using P_b = 2πNT/60. Include every fuel and active external auxiliary electrical input in the same synchronized energy boundary. Label WCO-to-shaft only if WCO is the sole steady-state fuel; otherwise include and disclose co-fuel energy. No generator is included.

**Open engineering decisions:** Expander type (reciprocating engine or impulse turbine), brake/dynamometer architecture, load-setting/control rule, torque/speed instrumentation, operating pressure/temperature, and condensate/exhaust arrangement. Do not revise the manuscript until the prior-art and feasibility gate is complete. See engineering/shaft-power-measurement-plan.md.

**Prior-art consequence:** Saputra (2015), Polsri, reports an Indonesian mini steam-power plant fired with kerosene/WCO blends; Afriyani (2014) and Lia Ningsih (2014) report Indonesian WCO/kerosene pressurized-stove studies. All are pre-cutoff and internal prior art only. The revised gap cannot be generic WCO steam-power integration or a generic mini PLTU.

### M-62 — S2: WCO pre-processing must be standardized and documented

The researcher asked whether WCO pre-processing (e.g. filtration and distillation) is considered. The existing contract already included settling, filtration, and dehydration; the sequence is now made explicit in PROJECT_CONTEXT.md, quality/methodology-recommendations.md, and engineering/shaft-power-measurement-plan.md.

**Candidate fixed sequence:** quiescent settling/gravity separation → decanting → coarse filtration → fine filtration selected from pump/nozzle requirements → controlled dehydration with safe vapor handling → homogenization and sealed storage. Record mass at each stage, raw/conditioned moisture and insoluble solids, and final fuel yield. Apply the same preparation to the whole batch before splitting it among temperature treatments.

**Distillation decision:** Full oil distillation/refining is not a default requirement for direct combustion. Controlled water removal (including possible vacuum dehydration) is distinct from fractionating/distilling the oil itself. Add more intensive treatment only if a measured contaminant or pilot failure justifies it; do not add biodiesel-refining operations by habit. The preparation protocol is a controlled condition, not another independent variable.


### M-63 — S1: additional WCO power-generation and fuel-conditioning patent prior art

The patent search identified three additional disclosures that must be included in the internal prior-art analysis:

- **US6694928B2 (2004), *Combustion of fats and oils*:** describes filtered WCO combustion in an oxygen-enriched compression-ignition engine, with engine shaft power to a generator and hot exhaust raising steam for a steam turbine/generator. The patent reports a WCO trial at 10.5 kWe with relative fuel/emissions/exhaust data. It is not a WCO-fired external-combustion boiler; steam is recovered from the engine exhaust.
- **JP2007291248A (2007):** describes sieving WCO, holding near 40 °C, heating to about 90 °C and separating reformed-oil fractions, then blending with separately treated waste lubricating oil for internal/external engines including steam boilers. It is not single-source raw WCO.
- **JP2009079082A (2009):** describes high-pressure pump/jet-nozzle cavitation dispersion of a fuel-oil/WCO blend, with a thermometer and controller limiting blend-tank temperature to 50 °C (preferably 40 °C). The power-generation embodiment uses a diesel engine/generator; tank blend temperature is not burner-inlet preheat temperature.

**Disposition:** These are pre-cutoff patent disclosures and internal prior art, not RRL sources or proof of experimental performance. They defeat broad claims about WCO power generation, steam recovery, WCO fuel conditioning, and temperature-controlled blend processing. They do not establish the specific proposed relationship between measured single-source WCO burner-inlet temperature and brake/shaft output from a WCO-fired boiler/steam expander. The bounded gap remains provisional and must not be expressed as a first-ever claim.


### M-63 — S1: expanded WCO power-generation and fuel-conditioning patent prior art

- **US6694928B2 (2004), *Combustion of fats and oils*:** Full patent text inspected. It reports filtered mixed-origin WCO combustion in an oxygen-enriched compression-ignition engine, with a WCO trial at 10.5 kWe and 5% oxygen enrichment. The engine shaft drives a generator; hot exhaust raises steam in a boiler and the steam drives a turbine/generator (description and claims 15–16). A ~50 °C fuel-storage tank is described, but no controlled burner-inlet WCO-temperature experiment or direct steam-turbine shaft-load data are reported. The patent's stated combined-cycle efficiency is a disclosure claim, not an independently validated measurement.
- **JP2006097671A (2006), *Power generation method using waste cooking oil and waste lubricating oil as fuel*:** Full publication inspected. It blends WCO and waste lubricating oil, then pyrolyzes/gasifies and catalytically reforms the mixture before using the reformed fuel in diesel engines, gas turbines, steam boilers, or steam turbines. Inventor Takamine Tsukamoto.
- **JP2007291248A (2007), *Reformed fuel oil for internal/external combustion engines from waste edible oil and waste lubricant oil*:** Full publication inspected. It sieves WCO, holds it near 40 °C, separates reformed-oil fractions after heating near 90 °C, separately treats waste lubricant, then blends the streams (example 85:15). The resulting fuel is proposed for external engines including steam boilers and steam-turbine power generation. It is a separate application by the same inventor as JP2006097671A, not a demonstrated experimental continuation.
- **JP2009079082A (2009):** Describes temperature-limited cavitation dispersion of a fuel-oil/WCO blend for an engine/generator system; the tank-temperature limit is a reforming condition, not burner-inlet temperature.

These are pre-cutoff patent disclosures, not experimental performance evidence. They defeat broad claims about WCO power generation, steam recovery, and WCO-derived fuels for external steam systems. They do not directly establish raw-WCO external combustion with a controlled burner-inlet temperature and measured brake/shaft power. The current gap remains provisional and must not be described as first-ever.


### M-64 — S1: Indonesian PNJ waste-burner steam-turbine system is a close mechanical comparator

Alit, Rahman, and Ibrahim (2022), *Pengaruh Nilai Bukaan Valve Terhadap Daya Yang Dihasilkan Oleh Turbin Uap Dalam Waste to Heat Energy System*, Prosiding Seminar Nasional Teknik Mesin, 12(1), 1223–1232, is a full-text-inspected Indonesian Mechanical Engineering/energy-conversion comparator. The associated PNJ thesis record is https://repository.pnj.ac.id/id/eprint/9228/; the thesis abstract is public but its main chapter PDF is restricted to PNJ academics.

The system uses a paper-waste incinerator/waste burner, a 15 barg-design steam generator/superheater, and a turbocharger used as a steam turbine. The paper varies turbine feed-valve opening, measures steam pressure/temperature before and after the turbine and steam flow, then calculates turbine power using m_dot(h_in−h_out). It reports a peak calculated value of 421.011 W at 10 barg, 0.886 g/s, and 481 °C. The thesis abstract separately reports 37 W actual power and boiler/incinerator efficiency values. The accessible proceedings paper does not explain direct torque/speed or brake measurement, so 421 W (steam-side calculated power) and 37 W (abstract-reported actual power) must not be conflated.

**Relevance:** This is a strong international (Indonesian) mechanical-engineering precedent for waste-burner → boiler/superheater → steam-turbine shaft-power conversion, and is a candidate for the revised Chapter II if the local-majority balance can be preserved. It is not WCO-fired (paper waste plus biodiesel auxiliary fuel), and valve opening—not WCO temperature—is varied. Count the proceedings article and thesis as one project lineage. Do not adopt its pressure or output values as design targets. The proposed study should directly measure torque and speed rather than treating steam enthalpy drop as actual shaft power.


### M-65 — S1: international steam-expander dynamometer study supports direct shaft measurement

Weerasinghe and Hounsham (2017), *Small Engines as Bottoming Cycle Steam Expanders for Internal Combustion Engines*, Journal of Combustion, Article ID 1742138 (https://doi.org/10.1155/2017/1742138), is a full-text-inspected international study. It tests small reciprocating and Wankel engines as steam expanders using a custom table-top dynamometer. The setup uses an inline torque transducer, optical pulse encoder for speed/crank angle, steam inlet/outlet/cylinder pressure and temperature sensors, and condensate mass/time. The authors use a reheater-based steam-quality analyzer because exhaust steam is wet and pressure/temperature alone do not determine quality. The tests use industrial steam at 10–15 bar; those pressures are not design targets here. The paper identifies reciprocating expanders as relatively simple/high-torque but notes small-engine endurance concerns.

**Disposition:** Recommend as an international RRL addition for the revised shaft-output scope. It is not WCO-fired and does not test fuel preheating. Its key contribution is a validated measurement approach: actual shaft power from direct torque and speed, separate from steam-side enthalpy estimates. It is staged in the RRL balance audit and not yet counted in the current manuscript bibliography.


### M-66 — S1: 2026 preheated WCO–diesel engine study further narrows the temperature-to-shaft-performance claim

Saputro, Khoirina, Aji Nugroho, Richard, Wang, and Surjosatyo (2026), *Fuel* 416, 138536, DOI 10.1016/j.fuel.2026.138536, is a peer-reviewed four-stroke diesel-engine study using D100/B25/B50 and 50–80 °C preheating levels. It applies response-surface methodology to torque, power, and brake-specific fuel consumption. The publisher and institutional metadata establish the bibliographic record. A refreshed ScienceDirect publisher-indexed retrieval now exposes the full abstract and introduction, explicitly framing combined preheat-temperature, blend-ratio, and engine-speed optimization of torque, power, and BSFC as the study's contribution. Search-indexed publisher-page excerpts additionally show torque evaluated at seven speeds (1600–4000 rpm) and error bars based on three repeated measurements (standard error 0.01–1.3 N·m). The highlights state that B25 at 50 °C matched diesel torque/power and that preheating above 80 °C reduced performance due to early ignition. The complete article PDF, figures, and tables remain inaccessible.

**Challenge:** The abstract states an RSM optimum of 1.07 °C with D100 (pure diesel), despite listing 50–80 °C treatments; that optimum is not a WCO-containing-blend optimum. It also reports 4489.51 kW and 1612 Nm, which appear implausible as printed for the described four-stroke engine. These figures may reflect decimal/formatting errors; do not reproduce them or adopt the optimum until the full text/tables are checked. The work uses diesel/WCO blends in an internal-combustion engine, not raw WCO in an external burner/boiler/steam-expander system.

**Disposition:** Add to the internal prior-art and claim-evidence records. It defeats broad claims that the effect of preheating WCO-containing fuel on torque/power has not been studied. It does not by itself defeat the narrower external-combustion WCO-to-steam-expander configuration, but that distinction must be demonstrated rather than assumed. The abstract's 1.07 °C optimum conflicts with the stated 50–80 °C treatment range; its 4,489.51 kW and 1,612 N·m at 2,779.57 rpm remain unreconciled and must not be used as performance data. Full methods, tables, and figures remain inaccessible. The expanded publisher excerpt does not establish the proposed external-combustion system or auxiliary-inclusive fuel-to-shaft boundary. Full-text retrieval and a direct comparison of the experimental factor, fuel form, conversion pathway, measured shaft output, and energy boundary are required before accepting the candidate gap.


### M-67 — S2: pre-cutoff UTeM thesis confirms preheated-WCO diesel-engine brake-output precedent

The official UTeM institutional PDF preview identifies Fatin Afiqah Binti Johari (2015), *Prestasi dan Emisi Enjin Diesel Menggunakan Minyak Masak Terpakai Pra-Pemanasan Sebagai Bahan Api*, BME (Thermal-Fluid), Universiti Teknikal Malaysia Melaka. Its abstract reports a single-cylinder diesel engine tested with preheated WCO at 176 °C and torque/brake-power trends under varying load. The accessible file is only a 24-page preview; the complete thesis and results tables were not retrieved. The abstract indicates a fixed WCO preheat temperature rather than a controlled temperature factor, and the pathway is internal combustion rather than a WCO-fired boiler/steam expander.

**Disposition:** Retain as pre-cutoff internal prior art only; exclude from the current RRL and bibliography. It reinforces that preheated WCO can be used in an engine experiment with measured brake output, but it does not establish the proposed external-combustion system or defeat the narrower temperature-to-steam-expander question by itself. Do not infer details beyond the accessible abstract/preview.


### M-68 — S2: recent Polsri used-oil forging burner is adjacent mechanical-engineering prior art, not verified WCO research

Official Politeknik Negeri Sriwijaya repository abstracts identify a related 2026 design/fabrication/testing/thermal-performance project lineage for a forced-draft, gravity-fed used-oil burner used to forge AISI 1018/ST41 steel. The test record reports 3 L per 30-minute run with 2-minute infrared temperature readings and approximately 896 °C maximum; the blend-performance record compares 100% used oil with 70% used oil/30% biosolar and reports a 909.3 °C maximum for the blend. The exact used-oil grade/source is not identified as food-derived WCO. The four records appear to be stages of one project, not four independent studies.

**Disposition:** Record as adjacent Indonesian mechanical-engineering burner prior art. It may inform forced-draft/gravity-feed burner design and high-temperature forging applications, but it is not a WCO/steam-expander study, is not Philippine-local, and is not added to the current core RRL/bibliography. Full-text retrieval is required before making detailed design claims.


### M-69 — S2: full-text used-lubricant burner study is a close pressure-burner comparator but not WCO/steam prior art

Pratama et al. (2020), *Mekanika* 19(2), 95–103, DOI 10.20961/mekanika.v19i2.42378, describes a pressurized used-lubricating-oil burner with compressor air, pressure gauge, K-type thermocouple, brass nozzle/jet, and 2.8 L body/tank. The paper reports a 3.5 bar maximum and 1127 °C peak flame temperature, but also reports noise and unstable flame at that pressure; the comparison with LPG was performed at 1.5 bar and used 22 kg aluminium melting rather than a water-boiling test. The paper states 8 L oil consumption over 57 min despite a 2.8 L tank capacity, and contains conflicting pressure/temperature descriptions.

**Disposition:** The fuel is used lubricating oil, not food-derived WCO. It establishes adjacent pressure-burner architecture and highlights instability, start-up, incomplete-combustion, and measurement/reporting concerns; it does not establish WCO boiler/steam-expander performance. Ramadhan & Basyirun (2020) and Hidayat & Basyirun (2020) are likely companion publications with overlapping authors/experimental context and must not be treated as independent datasets without checking. Keep outside the core RRL.


### M-70 — S1: JP2004190935A expressly discloses WCO-capable boiler and steam-turbine generation, but only as an alternative embodiment

Full publication text for JP2004190935A (published 8 July 2004) was inspected. Its claims cover heavy-oil and vegetable-oil supply, mixed-fuel switching, exhaust oxidation catalyst/filter, and exhaust-temperature/differential-pressure control for a diesel engine or boiler. The detailed embodiment is a diesel engine/generator; description paragraph [0054] expressly states that a generator may alternatively be driven by a steam turbine using steam from a boiler. Waste edible oil is explicitly identified as a vegetable-oil option.

**Disposition:** This pre-cutoff patent publication defeats any broad claim that WCO-capable boiler combustion or WCO boiler/steam-turbine power generation is unprecedented. It uses blended heavy oil/WCO and fuel switching, and reports no controlled burner-inlet WCO-temperature experiment, direct shaft-brake measurement, or measured performance/efficiency. Treat the steam-turbine passage as a disclosed alternative, not as a demonstrated or tested embodiment. Legal status is not independently determined from Google Patents. The current candidate must be narrower and experimental; no first-ever claim is permitted.


### M-71 — S1: Polsri 2015 thesis lineage directly establishes a kerosene/WCO mini steam plant

Official Politeknik Negeri Sriwijaya repository abstracts identify a 2015 mini steam-power-plant project lineage. Erik Saputra's record is classified by the repository under Chemical Engineering, not Mechanical Engineering. Its abstract describes the method as literature study and design, then varies kerosene/WCO blend scenarios (60:40, 70:30, 80:20) and reports an 80:20 optimum, 40.55% efficiency, and 7.692 J/s power. It also ambiguously states a fixed 5 L diesel-fuel volume despite describing kerosene/WCO blend ratios. The abstract therefore does not establish that the values came from a physical experimental campaign, and it does not identify the power measurement point or method. Companion theses by Mulyati, Putri Mutiara, Daneswari, Yudda, and Maulia examine boiler air/fuel pressure, condenser cooling-water flow, plant/turbine configuration, control-valve opening, and flame temperature on the same prototype plant. Yudda's abstract reports generated power of 1.321/1.031/0.767 kW at 90/60/30% valve opening, but the output measurement point (shaft vs generator/electrical) is unclear. The official repository page lists Chapters I, II, and V as downloadable but Chapters III (methodology) and IV (results/discussion) as restricted; the listed PDFs could not be retrieved in this session, so only the abstract was inspected.

**Disposition:** This is a single pre-cutoff Indonesian project lineage, not six independent plants. It defeats broad claims that WCO-containing fuel has never been proposed for a mini steam power plant or that boiler–turbine–generator integration is novel. Saputra's abstract supports design/calculation-level prior art for a kerosene/WCO blend, not verified physical testing or validated shaft-power results. It uses a blend, not demonstrated raw WCO; it does not establish controlled burner-inlet WCO temperature, direct brake/shaft measurement, or complete auxiliary-energy accounting. Do not adopt its efficiency/output figures as benchmarks without the full thesis and measurement chain.
\n\n### M-72 — S1: JP2006097671A discloses reformed WCO/lubricant fuel for steam-boiler/steam-turbine power generation

Full publication JP2006097671A (published 13 April 2006; inventor Takamine Tsukamoto) describes temperature-controlled blending of WCO and waste lubricating oil, pyrolysis/gasification, catalytic reforming, cooling/condensation, and impurity removal to produce a reformed fuel. It expressly identifies steam boilers and steam turbines among possible power-generation prime movers, alongside diesel engines and gas turbines.

**Disposition:** This pre-cutoff patent publication further defeats broad claims of novelty for WCO-derived fuel being used in a steam-boiler/steam-turbine power-generation pathway. The disclosed fuel is a thermally reformed WCO/lubricant mixture, not raw WCO, and the publication does not report an experimental burner-inlet temperature study, direct brake/shaft measurements, or measured fuel-to-shaft efficiency. Treat it as conceptual patent prior art, not demonstrated experimental performance. Legal status is not independently determined from Google Patents.
\n\n### M-73 — S2: Di Fraia et al. (2020) establishes straight-WVO engine/CHP prior art, not steam-expander combustion\n\nDi Fraia et al. (2020), *Energy Conversion and Management* 211, 112763, DOI 10.1016/j.enconman.2020.112763, proposes straight waste vegetable oil after mechanical pretreatment as fuel for an internal-combustion engine CHP unit serving a wastewater treatment plant. The experimental engine campaign is used to assess a real CHP case; publisher snippets report higher specific fuel consumption than diesel and comparable exhaust temperature at equal load. The institutional repository record confirms the paper but marks the full PDF restricted.

**Disposition:** This is adjacent prior art for straight-WVO internal-combustion engine performance and CHP integration. It is not a WCO-fired boiler/steam-expander system, does not investigate burner-inlet WCO temperature, and its detailed engine setup/results were not independently inspected. Keep outside the core RRL until full text becomes available; do not infer specific torque/power values from the abstract.

 
### M-74 — S2: Unauthenticated TUP–Visayas Tesla-turbine copy narrows generic local steam-prototype claims

A third-party Scribd copy dated March 2026 is titled *Development of a Steam Driven Tesla Turbine for Mechanical Engineering Laboratory* and states that it was prepared at TUP–Visayas. It describes a rice-husk rocket stove, copper-coil flash boiler, accumulators, and a Tesla turbine; it reports pressure, temperature, and RPM across three runs. However, no official institutional record/full text was located, the copy's approval/request pages identify BSE Electrical Engineering students despite the Mechanical Engineering laboratory title, and one author's surname spelling varies. It reports no shaft torque, brake/dynamometer load, measured mechanical power, steam mass flow/quality, or fuel-to-shaft efficiency. Its fuel is rice husk, not WCO.

**Disposition:** Retain only as an unverified internal Philippine prior-art lead. Do not cite or count it in the RRL/bibliography. It defeats broad statements that no recent local student prototype has coupled biomass combustion, flash steam generation, and a small steam turbine, but does not establish the proposed WCO burner/boiler/expander experiment. Do not use its transient 60 psi report as a pressure-design benchmark.

 
### M-75 — S2: MMSU localized dynamometer thesis is an unauthenticated lead, not a validated calibration benchmark

Third-party 2024/2025 copies identify a Mariano Marcos State University BSME thesis lineage by Bacunot, Bregana, Dela Cruz, and Galicia on a roller/Prony-brake dynamometer using a load cell/HX711, RPM sensor, Arduino, and spreadsheet logging. The available 2025 copy includes reviewer comments and an unsigned/date-blank approval sheet; the calculation/design material has a 0.20 m versus 1.0 m torque-arm discrepancy and an unverified load-cell calibration factor. No official MMSU repository record or authenticated final PDF was located.

**Disposition:** Retain as an internal Philippine-local measurement-method lead only. Do not cite/count it in the RRL, use its reported torque/power values, or adopt its ₱24,355 appendix as a budget benchmark until an official final record and measurement chain are authenticated. It concerns an internal-combustion motorcycle roller dynamometer, not a steam expander.


## 2026-12-02 — New S1 prior-art and manuscript-scope finding

### M-76 — Integrated WCO-capable steam-engine architecture is pre-cutoff patent prior art

<badge> S1 </badge>

**Evidence:** Thillen / Phoenix Power Group, WO2012178081A1 (priority 2011-06-22; publication 2012-12-27), *External combustion steam engine electrical generator*. The patent specification expressly lists waste vegetable/cooking oil as a potential fuel and describes a fuel pump/filter/preheater (120–160 °C), atomizer/compressor, combustion chamber, coiled steam generator, multi-piston steam engine, crankshaft, condenser/working-fluid recirculation, and shaft-coupled generator/tachometer. The patent claims the integrated combustion/steam-engine/condenser/shaft/generator arrangement. This is architectural disclosure, not experimental validation.

**Manuscript impact:** The proposal must not present the integrated WCO-fired external-combustion steam-engine architecture, preheating/atomization, steam piston engine, condenser/recirculation, or shaft-coupled generator as novel. The only defensible candidate contribution is empirical: controlled measured WCO inlet temperature versus directly measured brake/shaft power and fuel-to-shaft performance at a defined load, constant WCO mass flow, and explicit auxiliary-energy boundary. The patent reports no WCO-specific controlled trials, torque transducer/dynamometer, measured shaft-power curve, or auxiliary-inclusive energy balance.

**Additional S1 scope conflict:** The current manuscript still states that steam is the final useful output and explicitly excludes a steam turbine/engine/mechanical-power stage (revised_proposal.typ, lines 77 and 160). This conflicts with the current researcher-approved shaft-power objective. Do not patch isolated paragraphs; revise the complete system boundary, title/aims/objectives, conceptual framework, variables, apparatus, equations, instrumentation, statistical plan, and safety review together after Phase 04 and facility feasibility gates.

**Required disposition:** Narrow all novelty language; remove any “first system” implication; retain WO2012178081A1 as internal prior art and cite it directly only if the final literature discussion needs it. The 2015 review's cited EP2159212A1 is a glycerol-purification patent and is a miscitation, not supporting evidence. Do not revise the manuscript until the scope and facility gate are passed.


### M-77 — Earlier waste-oil Rankine/steam mechanical-power patent disclosure

<badge> S1 </badge>

**Evidence:** Bassett, *Waste oil electrical generation systems*, US8344528B2 (priority 2009-07-01; PCT family WO2011003032A2). The specification defines “environmentally hazardous waste oils” to include vegetable oils and similar oils used in the food industry. It discloses waste-oil atomization and preheating, a vaporizer, external-combustion/Rankine heat engine, mechanical-work output, condenser and condensate recirculation; dependent claims include steam turbine and piston/crankshaft embodiments with generator coupling.

**Impact:** This is earlier architectural prior art than WO2012178081A1 and independently prevents any claim that the waste-oil/food-oil → steam/Rankine → mechanical-power → generator system architecture is novel. It is a patent disclosure, not experimental validation; no WCO-specific test, controlled fuel-inlet-temperature series, torque/dynamometer data, or auxiliary-inclusive energy balance is provided.

**Required disposition:** Consider this patent alongside WO2012178081A1 in the gap statement. The only candidate contribution remains the narrow empirical relationship between controlled measured WCO inlet temperature and directly measured brake/shaft power and fuel-to-shaft performance, with constant fuel mass flow and auxiliary energy included. Do not claim first system or first conversion architecture.


### M-78 — S2: Cho et al. (2018) is a WCO-blend dynamometer precedent, but its printed torque and brake-power values do not reconcile

Cho, Fukushima, Kim, Wang, and Sato (2018), *Engine drive and environmental characteristics when fuel mixed with waste cooking oil is used for a small diesel engine*, *Environmental Systems Research*, 7, Article 1, DOI 10.1186/s40068-017-0104-7, is a full-text-inspected open-access paper. It tests diesel with 15% waste rapeseed cooking oil plus additive on a Yanmar L40ASS engine coupled to a Toyodenki MB302/5-BD dynamometer. Speed is maintained near 3600 rpm; load is manually controlled; torque is measured with the dynamometer; speed with a revolution indicator; and one-minute samples are collected during 90-minute runs. Brake power is calculated from torque × speed.

**Challenge:** The paper reports 48.5 N·m and 31.8 N·m mean torque alongside 0.93 kW and 0.61 kW brake power. At 3600 rpm, the printed torque values imply approximately 18.28 kW and 11.99 kW, respectively. The reported brake-power values are lower by a factor of approximately 19.65. The torque unit, measurement scaling, or reporting basis is unresolved. Do not reproduce these numerical torque/power results or use them as a performance benchmark.

**Disposition:** Retain as an internal qualitative method comparator for dynamometer loading, direct torque/speed measurement, and sustained-run logging. It uses diesel/WCO blend in an internal-combustion engine, not raw WCO in an external burner/boiler/steam-expander system; it does not test WCO preheating temperature. Do not count it in the 8-local/7-international core RRL. It does not close the narrowed steam-to-shaft gap.


### M-81 — S1: engineering outputs are computed; formal hypotheses and optional inference still require alignment

Both response variables are computed from measured quantities: maximum sustained brake power from synchronized torque and speed across the prescribed load sweep, and steady-state system fuel-to-shaft efficiency at the corresponding maximum-power point from measured brake power, every fuel chemical-energy rate, and active auxiliary electrical input over the same synchronized window. Instrument uncertainty must be propagated through those calculations; independent-run variation describes repeatability. Neither quantity is calculated by ANOVA.

Inferential statistics has a narrower optional role: assessing whether treatment differences exceed run-to-run variation when the research question explicitly seeks population-level generalization and the experiment has enough genuinely independent runs. The former methodology prescribed one-way ANOVA, Bonferroni/Holm correction, and a generic power-analysis table before a verified apparatus or pilot variance existed. Its illustrative table implied 8–63 runs per treatment under assumed effect sizes, which was not a justified default under the present budget/facility constraints.

The M-102 manuscript synchronization replaced the obsolete steam-generation/overall-efficiency hypotheses with formal null/alternative hypotheses for maximum sustained brake/shaft power and fuel-to-shaft efficiency. A residual alignment issue remains: Chapter I now states H0/H1, but Chapter III makes inferential testing conditional and permits an exploratory descriptive analysis if the final design cannot support population-level inference. Formal H0/H1 ordinarily imply a planned inferential test, so the manuscript should not leave their status ambiguous.

**Disposition:** Per-run engineering calculations, individual results, descriptive repeatability, propagated measurement uncertainty, and response plots against actual measured WCO inlet temperature remain primary. No default ANOVA, p-value, multiplicity correction, or generic sample-size target is required. Regression/group comparison is conditional on the final question, independent-run design, and pilot evidence. After the Phase 03/04 and adviser gates, either approve a defensible independent-run inferential design with a justified estimand/model/sample basis and retain formal H0/H1, or recast/remove formal H0/H1 and limit conclusions to descriptive, configuration-specific engineering results. Until that decision, do not claim statistical significance, reject/fail-to-reject a null hypothesis, or generalize to a wider population. Do not patch the statistics paragraph in isolation; align the research questions, hypotheses, outcomes, and analysis together. No manuscript edit is made in this audit step.


### M-82 — S2: Shukla et al. (2022) studies exhaust-preheated WCO/diesel blends and engine brake output, but not preheat-temperature effects

Shukla et al. (2022), *International Journal of Vehicle Structures & Systems*, 14(2), 150–157, DOI 10.4273/ijvss.14.2.04, is available as a publisher abstract and author-uploaded full text. It uses Tezpur University canteen WCO, settled and filtered, blended at 10%, 20%, and 30% with diesel; an exhaust-gas shell-and-tube heat exchanger is designed to preheat the blend to about 90 °C. It reports engine brake-power and torque curves for a 444.5 cc single-cylinder DI diesel engine over speed, and a WCO viscosity table from 40 to 100 °C.

**Limitations:** The experiment does not vary WCO preheat temperature; the blend percentage and engine speed are the comparisons. The paper does not state the measured WCO temperature at the injector or identify the torque/dynamometer instrument and calibration chain. Its reported 0.14 kg/s WCO flow in one table conflicts with later 0.1–0.5 kg/s and is implausibly high for the stated 6.5 kW engine. The abstract's claim of a small torque increment due to preheating is not isolated by an unheated control; plotted outputs mainly decline as WCO blend fraction rises.

**Disposition:** Important adjacent prior art for WCO/diesel preheating and brake-output reporting, but not raw-WCO external combustion, steam expansion, or a controlled preheat-temperature/shaft-power study. Retain internally; do not count in the core RRL or use the flow/measurement figures as validated benchmarks.

 
### M-83 — S2: Hussain and Singh (2022) abstract mentions boiler load/brake-power plots, but the measurement apparatus is unknown

The publisher record for Hussain, M. N., and Singh, P. H. (2022), *Performance and emission analysis of diesel-fired boiler using biodiesel made from waste cooking oil*, *Journal of Biofuels*, 13(1), 28–38, DOI 10.5958/0976-4763.2022.00004.6, identifies an experiment that transesterifies WCO, blends the resulting biodiesel with petroleum diesel as B10/B20, and uses the blends in a boiler. The abstract states that plant-efficiency-versus-load, load-versus-brake-power, and BSFC plots were generated.

**Unresolved:** The full article was not accessible. The abstract does not describe the apparatus, define the applied load, identify the prime mover, or specify how/where brake power was measured. It does not establish a steam expander, dynamometer, torque transducer, or direct shaft measurement. Do not infer a boiler-to-shaft system from the title/abstract. The fuel is WCO-derived biodiesel blended with petroleum diesel, not raw WCO.

**Disposition:** Retain as an abstract-only adjacent prior-art lead and pursue full text if accessible. Do not cite/count it in the 8-local/7-international core RRL or bibliography, and do not use its unverified brake-power wording as evidence that the proposed raw-WCO steam-to-shaft experiment has already been performed.

 
### M-84 — S2: Pepito et al. (2026) is a local biodiesel-burner comparator, but its efficiency omits blower electricity and several claims require qualification

The full open-access article by Pepito et al. (2026), *Innovation in Engineering*, 3(1), 55–68, DOI 10.58712/ie.v3i1.44, was inspected. It evaluates ethanol-derived WCO biodiesel in a forced-draft commercial burner using a 1 L open-vessel water-boiling test against LPG. It reports 19.46% thermal efficiency, 0.401 L/h fuel consumption, 22.3 ppm CO, and 0 ppm HC.

**Method/data limitations:**
- The burner uses a 12 V, 2.94 A blower (nominal 35.3 W if those are operating ratings). Actual blower electrical power is not measured, and the stated thermal-efficiency denominator includes fuel energy only. It is not an auxiliary-inclusive system efficiency.
- The paper labels 1.48 MJ/L as specific fuel consumption, but its equation defines total energy supplied divided by volume of water boiled; this is an energy-per-water-volume index, not conventional fuel-specific consumption.
- The text treats zero HC as proof of complete combustion, although CO is 22.3 ppm and NOx/SOx were not measured. Do not repeat the complete-combustion claim.
- The 165.85 g crude biodiesel mass per 100 g WCO is attributed by the authors to residual ethanol; density is 0.9756 g/mL (above the cited ASTM D6751 range) and pH is 10.63. The product is not demonstrated to meet the full biodiesel standard.
- Equation 8's fuel-mass notation does not clearly distinguish mass from mass flow. The reported thermal efficiency is the authors' open-vessel WBT result, not a validated benchmark for a steam/shaft system.

**Disposition:** Retain in the 8-local core RRL as a relevant local WCO-derived-biodiesel burner/WBT study, but qualify its reported efficiency and fuel properties. It uses biodiesel rather than raw WCO and does not measure useful steam, shaft torque/power, or fuel-to-shaft efficiency. Do not use its 19.46% as a design target or its results as evidence of raw-WCO steam-to-shaft performance.

 
### M-85 — S1: Siricharoenpanich et al. (2026) reports inconsistent WBT mass, steam-state enthalpy, and untraceable volumetric steam flow

The full peer-reviewed *Eng* article and accessible preprint were rechecked. The method states that 3,000 g of water is added to the WBT container. Table 6 reports remaining plus evaporated water as 2.7 + 3.3 kg, 2.4 + 3.6 kg, and 3.6 + 2.4 kg, respectively—6.0 kg in every test, twice the stated initial mass. The same table reports saturated-liquid and saturated-vapor enthalpies of 417.5 and 2,674 kJ/kg, corresponding to approximately 100 °C saturation values, while reporting boiling/steam temperatures of 112, 115, and 114 °C. No corresponding boiler/steam pressure is reported. The table's “boiling steam flow rate” of 6.0–6.1 m³/min has no described measurement method and cannot be reconciled with the reported evaporated-water masses without test duration and flow-instrument details. The paper also includes blower electricity in its economic table but not in the thermal-efficiency denominator.

**Disposition:** This remains important direct used-vegetable-oil/crude-glycerol boiler steam-generation prior art; do not dismiss its existence. However, do not treat the reported 72.2–73.1% efficiency, steam flow, or 112–115 °C steam state as validated performance or a pressure-vessel design benchmark. The source does not establish pressure, steam quality, or an auxiliary-inclusive energy balance. Keep its use in Chapter II strictly descriptive and explicitly qualify the reported data.

 
### M-86 — S1: Simpao et al. (2026) CO readings are below stated sensor accuracy; PM averaging and cookstove-tier claims are inconsistent

The full *E3S Web of Conferences* article by Simpao et al. (2026), DOI 10.1051/e3sconf/202669102005, was inspected. It compares household-collected raw WCO, waste engine oil, and a 50:50 blend in a TOYA burner using a 1 L WBT and gas/particulate sensors.

**Critical evidence limitations:**
- The stated CO sensor range is 0–2,000 ppm with ±5% full-scale accuracy, or ±100 ppm. The reported average CO values (8.4–16.2 ppm) are far below this stated accuracy. The sensor specification cannot resolve those readings, so the claimed blend-related CO reduction and claim that 8.4 ppm meets an indoor-air threshold are unsupported.
- PM samples are collected every 90 s for 15 min, but the paper compares these results with WHO 24-hour average guideline values. The averaging periods are not comparable; no 24-hour exposure conclusion follows.
- The paper says 19.8% efficiency reaches a Tier 3/≥20% range, but its own Table 6 gives Tier 1 ≥15%, Tier 2 ≥20%, Tier 3 ≥25%, Tier 4 ≥30%. Thus 19.8% does not reach Tier 2.
- The 50:50 blend HHV of 40 MJ/kg is estimated by averaging 38 and 42 MJ/kg values for the individual fuels; it is not reported as a measured blend calorific value.

**Disposition:** Retain as a local raw-WCO burner/WBT comparator. Do not repeat its CO reduction, WHO-threshold, or cookstove-tier claims as validated results. Treat its thermal-efficiency values as indicative only because the blend HHV is estimated. It does not measure steam or shaft output and does not vary measured burner-inlet WCO temperature.

 
### M-87 — S2: Sudarno et al. (2024) demonstrates used-motor-oil stove preheating, not WCO inlet-temperature control

The full *Journal of Applied Engineering Science* article (DOI 10.5937/jaes0-48185) was inspected. It explicitly identifies its fuel as used motor-vehicle oil, filtered through three layers of cotton cloth. It compares a conventional stove, a ring preheater, and a ring-plus-spiral preheater, reporting 45.76%, 50.28%, and 55.52% efficiency and steam production of 1.801, 1.859, and 1.921 g/s. The paper does not report a numerical measured fuel-inlet temperature or a temperature-controlled treatment series; its experimental factor is preheater geometry. Its stated 9.76% improvement is the difference in percentage points (55.52 − 45.76), not a 9.76% relative increase.

**Disposition:** Important adjacent prior art for preheater geometry and waste-oil stove performance, but not a WCO study. Keep internal to gap validation; do not count it in the 8-local/7-international core RRL or claim it establishes a WCO preheat setpoint or measured WCO temperature response.

 
### M-88 — S1: Fernanda et al. (2026) steam-assisted waste-oil stove is design-only and contains material thermal/fuel/pressure-vessel inconsistencies

The full 14-page issue PDF for Fernanda, Mulyadi, Widodo, and Akbar (2026), *Indonesian Journal of Innovation Studies*, DOI 10.21070/ijins.v26i4.2128, was inspected. It presents a design/calculation concept for a 40 cm cubic boiler fired by used motor oil. Steam is routed through a nozzle to induce combustion airflow, replacing a blower/compressor. The article specifies a planned 2 bar working pressure, calculates 0.0170 kg/s steam generation, and reports a simulation-derived nozzle velocity of 531 m/s. No fabricated/tested boiler or pressure test is reported.

**Critical discrepancies:**
1. The design states a 2 bar working pressure but calculates steam production at 100 °C and 1 atm, without reconciling the saturation state.
2. The text states ΔT = 100 − 25 = 75 °C but substitutes 25 °C into the conduction calculations. The resulting 38.382 kW heat duty is therefore inconsistent with its stated temperature difference.
3. With its stated fuel LHV of 38 MJ/kg and assumed 60% efficiency, a 38.382 kW duty requires about 6.06 kg/h fuel, not the reported 1.2 kg/h.
4. It applies a cylindrical-shell thickness equation to a cubic/rectangular vessel using R = 20 cm as a pseudo-radius. It calculates 1.14 mm plus 1 mm corrosion allowance = 2.14 mm but specifies 2 mm SS201 plate. The claimed pressure-safety/ASME compliance is not demonstrated.
5. The 531 m/s nozzle velocity is a simulation result, not a measured flow; pressure, steam state, and validation data are insufficient to accept it as a design target.

**Disposition:** This is important adjacent prior art for a waste-oil-fired steam-jet/air-induction burner concept, but it is not WCO-specific, does not drive a shaft, and is not an experimentally validated pressure system. Acknowledge the concept in the internal gap audit; do not adopt its calculated values, boiler dimensions, wall thickness, fuel rate, or nozzle velocity.

 
### M-89 — S2: Sumarna et al. (2026 online) tests steam pressure in a sealed thermal core, not WCO preheating or steam expansion

The full 7-page article PDF (DOI 10.29165/ajarcde.v11i1.1479) was inspected. It is an experimental used-lubricating-oil pool-combustion study using a sealed steam-filled thermal core at 1.0, 1.5, and 2.0 bar. It reports triplicate flame/core temperature data and burning rates for 120 g oil burns. Flame temperature rises from 395.67 to 502.67 °C and burning rate from 7.38 to 9.02 g/min over the tested pressure range.

**Limitations:** The fuel is used lubricating oil, not WCO. The steam remains sealed in a thermal core; there is no steam mass flow, expansion device, or shaft output. The study does not measure heat flux, fuel-surface temperature, or thermal transients; the authors explicitly state that causal heat-transfer mechanisms are not directly measured. Pressure reference (gauge/absolute), gauge accuracy/calibration, and sensor placement/calibration are not documented. Only three replicates are summarized, without uncertainty or SD.

**Disposition:** Retain as internal adjacent prior art for the influence of a sealed steam thermal core on used-oil pool combustion. It does not close the controlled WCO inlet-temperature/steam-expander shaft-power gap and must not be used as a pressure-vessel safety or operating-pressure benchmark. The journal's publisher HTML currently shows unrelated injected spam links; metadata is corroborated through SINTA/GARUDA and the PDF was inspected.

 
### M-90 — S1: Firiski et al. (2024) built a used-motor-oil steam-pressure burner, but its flow, boiler sizing, strength, and boiling-time calculations are invalid/inconsistent

The full 8-page *Jurnal Rekayasa Mesin* article (DOI 10.26740/jrm.v9i03.65130) and UNESA repository record were inspected. It describes a built/tested used Honda AHM MPX2 10W-30 motor-oil stove with a sealed water/steam tube, pressure gauge, and 8/9/10-hole 2 mm nozzle variants at a stated 2.5 bar. The WBT uses 1 L water and 800 mL used motor oil; gasoline is used to initiate combustion. The UNESA repository lists a 2025 D4 thesis with the same title/author lineage; count one project lineage. This is genuine adjacent prior art for a steam-pressure-assisted waste-motor-oil burner, but not WCO or shaft expansion.

**Critical technical/data errors:**
1. It claims steam increases oxygen content; steam does not add oxygen.
2. Its orifice calculation gives (Q_{th}=7.54\times10^{-5}\,m^3/s), then restates it as 0.00754 m³/s and treats 0.00754 as a velocity. It uses water density for a steam-flow calculation. The body reports 0.0136 kg/s, while the conclusion reports 5.4 kg/s.
3. It calculates boiler volume as 3.14 cm³ using radius 0.002 m, but elsewhere states the boiler body volume as 0.0314 m³ (31.4 L).
4. Its wall-thickness calculation yields 5.64 µm, which is not a credible pressure-vessel design basis.
5. Its raw trial data do not match the reported means: 8-hole average is 378.04 s (not 391.02); 9-hole average is 283.04 s (not 275.04); 10-hole average is 247.04 s (not 247.02). Abstract, table, and graph disagree.
6. No no-steam control, calibrated pressure trace, measured steam flow, fuel mass flow, efficiency, emissions, or shaft output is reported.

**Disposition:** Acknowledge the built steam-pressure-assisted used-motor-oil burner as prior art. Do not use its 2.5 bar, flow, boiler volume, wall thickness, or boiling-time results as design benchmarks. It does not demonstrate raw-WCO operation or a steam-to-shaft system.

 
### M-91 — S2: Nugroho et al. (2021) directly combines raw WCO, fuel preheating, and steam-assisted burner operation, but reports are incomplete/inconsistent

The full 2021 JMIO article (DOI 10.46365/jmio.v2i02.435) and the near-identical 2022 JUSTEK version were inspected. The study describes a pressure-type stove with externally heated water producing steam through a nozzle; it compares used cooking oil (raw WCO) and used motor oil, preheats the fuels, varies nozzle diameter (3/5/7/10 mm), and records flame characteristics and 1 L WBT time. The 2021 abstract/conclusion report 3.27 min for WCO and 3.21 min for used motor oil at 7 mm, but its discussion later gives 5.4 and 5.35 min for the same condition. The 2022 version repeats the 3.27/3.21 min values. The 2022 article has a placeholder DOI and substantially duplicates the 2021 paper; count one lineage.

**Evidence limitations:** No numerical fuel preheat temperature, fuel or steam mass flow, steam-pressure history, no-steam control, thermal efficiency, or emissions measurement is reported. The paper incorrectly claims steam adds oxygen.

**Disposition:** Screened but not selected for the 7-source international core. Although it directly combines raw WCO, preheating, and steam-assisted combustion, the steam is a combustion aid rather than measured useful steam and the operating data are incomplete/inconsistent. Keep it in the internal prior-art/gap audit; it has been removed from the manuscript RRL table and bibliography. Asmoro et al. (2025) replaces it in the international core because its measured auxiliary electrical consumption supports the revised energy-boundary method. The 8/7 balance and 33-entry bibliography remain unchanged.

 
### M-92 — S2: Hikmah (2022) measures nozzle/burner temperatures but does not vary WCO inlet temperature

The full publisher PDF was rechecked. It measures temperature at the spuyer/nozzle (Tsp), burner (Tb), burner tip (Tub), and flame tip (Tuj), while varying primary air–fuel ratio. WCO is preheated through a kerosene-heated coil and stabilization chamber; the reported maximum Tspuyer is 224 °C. This is important prior art for measuring nozzle-region temperature, but Tspuyer is not a controlled WCO inlet-temperature treatment immediately upstream of the atomizer. The independent variable is AFR, and no multiple inlet-temperature levels, steam output, shaft output, or auxiliary-inclusive system efficiency are tested.

**Disposition:** Retain as a core international pressurized-WCO/preheating study. In the revised manuscript, distinguish its measured nozzle-region temperature from the proposed controlled WCO inlet-temperature factor. Do not claim that no prior WCO burner study has measured temperature anywhere in the burner.


### M-96 — S2: UNTAG Cirebon WCO-preheater abstracts added to transparency note; 33-entry bibliography requires fresh layout review

Marwanto (2025, eprint 243) and Wibowo (2025, eprint 280) are official repository records with abstract-level evidence of WCO-preheated stove designs and water-boiling/combustion-chamber observations. They do not establish measured WCO temperature immediately upstream of an atomizer, controlled fuel mass flow, steam/shaft output, or an auxiliary-inclusive energy boundary. They are not counted in the core RRL because full texts and possible project-lineage overlap remain unresolved.

**Disposition:** The manuscript now acknowledges both records briefly in the prior-art transparency note and cites their official repository records. The bibliography increases from 31 to 33 entries; the 8-local/7-international core is unchanged. The previous 31-entry visual pagination audit is superseded. Typst workflow 46866512149 completed successfully on the 33-entry manuscript (32 pages). Visual inspection of pages 30–32 found that the Hikmah (2022) reference initially split across pages 30–31; a page break was added before that entry. The final PDF was rebuilt successfully and pages 30–32 rechecked: each reference now remains intact, the 33 entries are alphabetized, and no clipping/overlap is visible. Page 32 has substantial white space because the remaining references fit in the available area; this is acceptable and does not warrant a layout hack. **Subsequent researcher instruction (issue #22, 2 December 2026):** this completed historical page review remains valid for that build, but no further visual checks, contact-sheet reviews, page-layout inspections, or visual/layout fixes may be performed until the substantive manuscript is final and the researcher explicitly locks it. The next visual review is deferred to the single final-production pass in Phase 07.


### M-97 — S2: Chapter I WCO-property claims need direct source attribution; recent support located

The current introduction states that repeated heating, food residues, oxidation, water contamination, and storage conditions change WCO properties, but the paragraph has no in-text citation. The theoretical subsection states that WCO/vegetable-oil viscosity decreases with temperature, also without a source attached to that specific statement. These are relevant technical claims and should not be left as uncited generalizations.

Two suitable supporting sources were verified and added to the internal claim–evidence matrix and source-search log:

- Awogbemi and Von Kallon (2024), *International Journal of Ambient Energy*, 45(1), Article 2345253, DOI 10.1080/01430750.2024.2345253: review describes repeated frying/heating, oxidation, hydrolysis, thermal degradation, polymerization, contamination, and source/use-dependent WCO property variability. It is background evidence, not burner-performance evidence.
- Khalighi et al. (2025), *ACS Omega*, 10(26), 27699–27721, DOI 10.1021/acsomega.4c09412: measures raw-WCO viscosity across 298–373 K with a Brookfield rotational viscometer and reports temperature-dependent rheology. It supports measuring viscosity across the project's selected temperature range, but its values are not transferable to the study feedstock or atomizer.

**Disposition:** Add appropriate citations during the substantive manuscript rewrite after the Phase 03 feasibility and Phase 04 gap/source gates. Keep both as supporting theory/methods references, not additional core Chapter II rows; the 8-local/7-international balance remains unchanged. No manuscript or PDF was edited in this pass.


### M-98 — S2: LHV wording is internally inconsistent and the derivation equation/basis is absent

The current manuscript describes LHV as a “measured” fuel property in the theoretical efficiency definition and research questions, but Chapter III says HHV will be measured calorimetrically and LHV will be calculated from HHV using measured hydrogen content and moisture (or another validated method). The manuscript does not state the actual conversion equation, reference temperature/latent-heat basis, or whether HHV, hydrogen, and moisture are reported on an as-received or dry basis. The internal methods recommendation correctly warns that ASTM D240 is scoped to liquid hydrocarbon fuels and does not automatically validate a raw-WCO HHV/LHV result.

**Disposition:** The working manuscript now uses “determined LHV/NCV” and includes the basis-explicit candidate conversion in Chapter III, based on UK CHPQA Guidance Note 29 v3 (2026), GN29.12. The equations distinguish as-received GCV, dry GCV, dry-ash-free GCV, as-received/dry/dry-ash-free hydrogen, moisture, and ash basis. The conversion is not treated as a WCO-specific test standard. The laboratory must still confirm that the method is suitable for raw WCO and state the exact sample/reporting basis. The corresponding formula is also retained in `quality/methodology-recommendations.md` and `engineering/shaft-power-measurement-plan.md`. first determine `NCV_dry = GCV_dry − (2.442 × 8.936 × H_dry)/100`, then `NCV_ar = NCV_dry × (100 − m_ar)/100 − 2.442 × m_ar/100`, with `H_dry` and `m_ar` in mass percent and heating values in MJ/kg. Convert `GCV_ar` to `GCV_dry` only if the lab reports as-received GCV. If the lab reports dry-ash-free heating value or hydrogen, measured ash is also required to convert both to dry basis (`NCV_dry = NCV_daf × (100 − Ash_dry)/100`; `H_dry = H_daf × (100 − Ash_dry)/100`). If hydrogen is reported as-received, convert it to dry basis using `H_dry = H_ar × 100/(100 − m_ar)`. No ash correction is needed when GCV and hydrogen are already dry basis including ash. GN29.13 uses as-fired GCV for CHPQA energy-input accounting, while this study's proposed NCV/LHV efficiency convention must be stated separately and must not be called CHPQA compliance. This guidance covers alternative solid/liquid fuels but is not a WCO-specific standard; obtain the laboratory's written method-suitability confirmation and exact basis before use. Propagate GCV, hydrogen, moisture, and ash uncertainty if daf conversion is needed. Do not silently assume an empirical hydrogen fraction, mix bases, double-correct moisture, or relabel HHV as LHV. A subsequent source-level check identified one omitted reporting branch: when GCV is already reported on a dry basis including ash, it is used directly rather than converted again. The manuscript now states this explicitly; the equations and other reporting-basis rules are unchanged.


### M-99 — S2: fuel-to-shaft efficiency boundary does not yet define startup/pilot-fuel accounting

The current manuscript/engineering plan must define how ignition, startup, warm-up, and flame-stabilization fuel/electricity are treated. This matters because WCO stove precedents may use kerosene or another pilot fuel during startup. The recommended primary outcome is steady-state system fuel-to-shaft efficiency over a synchronized window, with every fuel chemical-energy rate and active auxiliary electrical input included. The result may be called WCO-to-shaft only if WCO is the sole fuel during that window; if pilot/co-fuel continues, include its energy rate, hold its rate/composition fixed across trials, and label the result mixed-fuel fuel-to-shaft efficiency. Startup-only fuel and electrical energy must be recorded separately; a start-to-stop cycle efficiency requires all fuel and auxiliary inputs from startup through shutdown.

**Disposition:** **Agent recommendation (pending researcher/adviser confirmation):** retain steady-state system fuel-to-shaft efficiency as the secondary research response and primary system-efficiency metric because the independent variable is compared under controlled steady operation. The preferred calculation window begins only after startup/pilot fuel is shut off and predeclared WCO-only steady-state criteria are met. Use the same synchronized interval for brake power, every fuel mass/chemical-energy rate, and auxiliary electrical energy. Label the result WCO-to-shaft only if WCO is the sole steady-state fuel. If pilot/co-fuel cannot be shut off, include its measured energy rate, hold its rate/composition fixed across trials, and label the outcome mixed-fuel steady-state fuel-to-shaft efficiency. Record startup/pilot fuel and startup-only electrical energy separately per independent run; exclude those startup-only inputs from the steady-state denominator only if they have ended before the window. Include any fuel or electrical load that continues during steady state. A start-to-stop cycle efficiency may be added only if every fuel and auxiliary input over the complete cycle is measured over that same interval. Do not call the steady-state metric “overall” or cycle efficiency. This is a proposed default, not a researcher-approved decision; confirm the actual startup procedure and terminology with the adviser before freezing the manuscript. No manuscript edit was made.


## 2026-12-02 — Chapter I formula-level audit (Phase 04.6.3)

The following displayed relationships in the current manuscript were checked for algebraic form and stated assumptions:

| Relationship | Audit result | Limitation / disposition |
|---|---|---|
| `nu = mu/rho` | Correct definition of kinematic viscosity. | State the measurement temperature and use the density at the same temperature if converting measured dynamic viscosity. |
| Hagen–Poiseuille `Q = pi D^4 DeltaP/(128 mu L)` | Correct for steady, fully developed, laminar, incompressible Newtonian flow in a straight circular tube. | The manuscript correctly limits it to a qualitative design relationship; do not use it as a burner/nozzle/pump model or substitute for measured mass flow. |
| `Re = rho u D/mu`, `We = rho u^2 D/sigma`, `Oh = mu/sqrt(rho sigma D)` | Correct definitions for the stated characteristic length/velocity. | Explanatory only. The study does not measure droplet size or surface tension, so it must not claim quantified atomization improvement from these groups alone. |
| `CxHyOz + (x + y/4 - z/2)O2 -> xCO2 + (y/2)H2O` | Correct idealized complete-oxidation balance for a C/H/O fuel representation. | Actual WCO is a mixture; do not calculate a theoretical air requirement without a suitable measured/justified elemental composition. The manuscript already states this limitation. |
| `Qdot_s = mdot_s (h_s - h_fw)` | Correct steady energy-rate expression for the enthalpy rise imparted to feedwater/steam across the stated boundary. | It is not the selected final useful output after the shaft-output decision; retain only as a supporting boiler/steam-side quantity after the post-gate rewrite (M-61). |
| `eta_system = Qdot_s/(mdot_f LHV + Edot_aux)` and `SFC = mdot_f/mdot_s` | Dimensionally interpretable as steam-energy efficiency and kg WCO/kg steam when units are consistent. | Both definitions belong to the superseded steam-as-final-output contract. Replace with measured brake power, fuel-to-shaft efficiency, and kg WCO/kWh shaft output in the single post-gate rewrite (M-61/M-81). |

The combined separating/throttling-calorimeter relations are separately supported by Rozzia et al. (2011), ENEA report NNFISS–LP3–032, pp. 89–93. The report states that at least 5 °C of superheat after throttling is needed for confidence that the outlet is in the superheated region, and recommends a separator upstream when the original steam is too wet for throttling alone. This 5 °C margin is a calorimeter-outlet measurement criterion, not a boiler/expander operating-temperature requirement; the project's actual acceptance margin must still be set from sensor uncertainty and operating conditions. The method remains bounded by a representative sample, approximately isenthalpic throttling, and demonstrable downstream superheat. The torque/brake-power relation `T = F r_perp` and `P_brake = 2 pi N T/60` is recorded in the revised internal engineering plan; it is dimensionally correct when N is rpm and T is N·m. The fuel-to-shaft efficiency equation is likewise dimensionally consistent when fuel-energy rate and auxiliary electrical power use the same units.

**Disposition:** No algebraic defect was identified in the checked Chapter I equations under their stated assumptions. The major correction is not algebraic but contractual: steam-energy rate, steam-based SFC, and steam-output efficiency are superseded by the approved shaft-output end-use. The audit does not certify pressure-vessel design, atomizer sizing, or apparatus safety. No manuscript change was made.




### M-101 — S2: Authenticated USM 2017 micro steam-engine report is a direct rope-brake method precedent

The official Universiti Sains Malaysia repository contains the complete 27-page BEng Mechanical Engineering project report by Mark Selvan A/L Anthony Rogers Louis (2017), *Performance of Micro Steam Engine*. It documents an LPG-fired 7.5 L vertical fire-tube boiler, pressure regulator, two-stroke Micro Wobbler steam engine, leather rope-brake dynamometer with two weighing scales, and tachometer. The author varies inlet pressure and applied load, holds engine speed near 1000 rpm, calculates torque from the difference between two scale forces multiplied by the effective radius, and calculates brake power from torque and rpm. The report states a highest brake power of 4.35 W at 4.5 bar and 0.2942 N load, with steam flow estimated from boiler water-level change.

**Relevance:** This is a direct methods precedent for a small reciprocating steam expander and friction/rope brake; it supports retaining a reaction-arm/rope-brake candidate. **Limits:** It uses LPG, not WCO; it does not study burner-inlet WCO temperature, atomization, or auxiliary-inclusive fuel-to-shaft efficiency. The report does not establish traceable calibration or an uncertainty budget, and its reported efficiencies/power/pressure ratings are not adopted as benchmarks or design targets. The complete source is authenticated but remains a methods reference, not a core RRL study. No manuscript edit or bibliography change was made.


### M-102 — S1: Working manuscript incrementally aligned with the approved shaft-output research contract

**Source revision:** commit 9c0f0712af110201547982ae34af4bd85639455a; Typst CI run 46887538153 succeeded and published the current preview.

The working manuscript no longer presents steam generation as the final useful output. The title, Introduction, Theoretical Framework, Conceptual Framework, Statement of the Problem, Research Questions, Hypotheses, Objectives, Scope and Delimitations, Significance, Definition of Terms, Comparative Synthesis, Research Design, System Description and Boundary, Variables, Instruments, Experimental Procedure, Data Reduction, Statistical Treatment, and Quality-Control sections now consistently define direct brake/shaft power as the primary outcome and fuel-to-shaft efficiency as the secondary outcome at the corresponding maximum-power point. The independent variable remains measured WCO temperature immediately upstream of the atomizer; each temperature uses the same predeclared brake-load sweep. No generator is included. All steady-state fuels and included external auxiliary electrical inputs are accounted for; startup-only fuel is reported separately and any continuing co-fuel is included.

Four sources were added to the bibliography and cited in the manuscript: Bassett (2013) and Thillen (2012) patent disclosures, Louis (2017) as a method-only rope-brake precedent, and Saputro et al. (2026) as a limited-access internal-combustion comparator. The core RRL remains 8 Philippine/local and 7 international; the manuscript bibliography now contains 37 entries. The new source classes are explicitly separated from the core RRL.

**Verification:** Typst CI compiled every Typst source with zero compiler warnings/errors and published the PDF to the preview branch at source commit 9c0f0712. The generated PDF is 36 A4 pages; text extraction confirms the shaft-output scope, the four new citations, and the 37-entry reference list. No visual review was performed, in accordance with issue #22; the one-time earlier visual check does not authorize another check before final lock.

**Remaining work:** This is a first content synchronization, not final acceptance. The facility, expander type, pressure/temperature limits, brake configuration, fuel mass-flow controller, LHV laboratory basis, steam-state/flow methods, steady-state duration, independent-run count, measurement uncertainty, regulatory pathway, all-in budget, and adviser/PME approvals remain provisional or unverified. Continue the Chapter II/III sentence-level evidence and design audit; update the manuscript incrementally as each claim is verified. Do not claim a novel architecture, universal WCO performance, emissions reduction, or safe/code-compliant operation.


**M-98 implementation update (2 December 2026):** The formula and basis handling have now been integrated into `manuscript/revised_proposal.typ` under *Lower Heating Value and Reporting Basis*. The instruments table includes elemental-analysis/external-laboratory reporting as a conditional requirement. The cost estimate retains hydrogen/ash analysis as unpriced pending an actual quote. The manuscript explicitly warns that GN29 is a calculation reference, not a WCO-specific test standard; laboratory suitability and exact sample basis remain unresolved. Typst CI run 46889864338 compiled and published the current 39-page A4 PDF at source commit c09d5a4d0a8a37c985ff8eac2db347d44f74d6bc. The first research question distinguishes measured physical properties from determined calorific values; the steady-state fuel-energy calculation requires laboratory-determined or calculated as-fired NCV/LHV; the 2.442 MJ/kg-water latent-heat correction is identified at 25 °C; and fuel-energy-rate conversion to kW is explicit (MJ/h ÷ 3.6 or MJ/s × 1000). No visual review was performed.


### M-103 — S1: shaft-power measurement plan contradicts the manuscript's prescribed brake-load sweep

The current manuscript defines the same predeclared brake-load sequence at every WCO-temperature treatment and uses the highest valid sustained brake-power value observed in that sweep to identify maximum sustained shaft power. The engineering plan instead says to select one load point and hold that setting, and states that a full load-speed map is outside the one-factor study. Those instructions conflict: a single fixed point cannot establish the maximum over the prescribed sweep. The plan's Section 1 correctly includes every steady-state fuel in its efficiency denominator, but Section 5 still uses a WCO-only denominator, creating a second internal inconsistency.

**Disposition:** Align the engineering plan with the current manuscript: apply the same predeclared load sequence, stabilization/dwell/acceptance criteria, and control rule at every temperature; describe the sweep as an operating procedure, not a second independent variable or a complete engine map. Calculate steady-state fuel-to-shaft efficiency using every fuel and active external auxiliary in the same synchronized window. The engineering plan, methodology recommendations, gap-validation summary, and researcher verification notes have now been aligned with the manuscript's repeated load-sweep protocol. Actual load points, dwell times, and control hardware remain unselected pending facility/expander feasibility and adviser review. No manuscript edit was needed because the manuscript already states the current contract.


### M-104 — S2: the candidate characterization budget does not cover every property listed in the manuscript

Research Question 1 and the feedstock-preparation/instrumentation sections call for density, viscosity, moisture, insoluble solids, acid value, gross heating value, elemental hydrogen, basis-explicit LHV/NCV, and flash point. The published-fee bundle lists density, viscosity, moisture, acid value, flash point, heating value, and CHN analysis, but does not price insoluble-solids determination. Ash analysis is also unpriced if the laboratory reports a dry-ash-free calorific-value or hydrogen basis requiring conversion. The ₱13,248 trimmed candidate omits density and acid value as well; it is a partial allowance, not the cost of the complete characterization scope.

**Disposition:** Do not silently remove required measurements or describe the ₱13,248 candidate as complete. Obtain a written laboratory quote or a validated in-house method for insoluble solids and ash if required by the reporting basis. Confirm whether density and acid value are needed for feedstock acceptance, compatibility, interpretation, or calculations before pruning them. Then reconcile the research question, instrumentation/procedure, and all-in budget together. No manuscript change was made because laboratory capability, method suitability, and the final characterization package remain unconfirmed.


### M-105 — S3: steam-side energy-rate unit convention is implicit

The supporting steam-side energy-rate equation is dimensionally correct, but the manuscript did not state the mass-flow and enthalpy units required to interpret the result. With mass flow in kg/s and specific enthalpy in kJ/kg, the product is kW; with mass flow in kg/h, the result is kJ/h and must be divided by 3600 to obtain kW.

**Disposition:** Added the explicit unit convention to the manuscript and methodology recommendations. This is a supporting thermal-balance quantity only; it does not replace measured torque-times-speed shaft power or establish expander efficiency without a defensible inlet/exhaust state and mass/energy boundary.


### M-106 — S2: uncertainty propagation must assess model nonlinearity before relying on first-order GUM

The manuscript cited JCGM 100:2008 and Amendment 1:2026 but only instructed the researchers to propagate uncertainty and include covariance where material. It did not state what to do if the fuel-to-shaft efficiency ratio or heating-value basis-conversion models are sufficiently nonlinear that first-order linearization is inadequate.

**Evidence:** The final first-edition JCGM 100:2008/Amd.1:2026 PDF published by BIPM states in its note to 4.1.4 that when model nonlinearity is significant, a Monte Carlo method as described in JCGM 101:2008 can be applied or higher-order Taylor terms must be included. The amendment also explains in H.1.7 that the estimate and combined uncertainty are incomplete when non-negligible higher-order terms are omitted. The final 2026 BIPM PDF was checked; an earlier 2025 committee draft was not used as the final authority.

**Disposition:** Added a conditional nonlinearity check to the manuscript and methodology recommendations: assess whether first-order linearization is adequate, and use Monte Carlo propagation or the required higher-order terms when significant nonlinearity is present. This does not mandate Monte Carlo for every calculation or complete the numerical uncertainty budget. Model-specific adequacy, input distributions, covariance, and instrument uncertainties remain pending actual instrument selection and pilot data.


### M-107 — S2: synchronized torque/speed data reduction must average instantaneous power

Brake power is calculated from torque and rotational speed, both of which can vary during a nominally steady load point. In general, the mean of the instantaneous products \(N(t_i)T(t_i)\) is not equal to the product of the separately calculated means \(\bar N\bar T\). The engineering measurement plan already specifies calculating \(P_b(t_i)=2\pi N(t_i)T(t_i)/60\) for each matched sample and then taking the steady-state run mean, but the manuscript only said to calculate power for each synchronized observation without explicitly stating the averaging rule.

**Disposition:** Added the instantaneous-product/steady-state-mean rule to the manuscript. If the acquisition system cannot synchronize torque and speed, the approximation and its effect on uncertainty must be documented. This is a textual data-reduction correction; instrument selection, synchronization, and calibration remain open.


### M-108 — S2: confirm boiler-operating personnel requirements and resolve a source cross-reference discrepancy

Rule 1162(7) addresses minimum personnel for boiler operation by reference to the Philippine Mechanical Engineering Act. The Supreme Court E-Library's 18 December 2001 Rule 1160 text points to Section 34 of RA 8495. The OSHC-hosted consolidated *Occupational Safety and Health Standards* PDF (URL path uploaded in December 2020) instead prints Section 36. The Act itself identifies Section 34 as **Personnel Required in Mechanical Plant** (with staffing complements beginning at 100 kW) and Section 36 as **Practice Not Allowed for Firms and Corporations**. This is an apparent cross-reference inconsistency in the consolidated OSH PDF; it must not be silently corrected or used to infer an exemption.

**Disposition:** The manuscript now flags the need to confirm any applicable boiler-operator/personnel requirements with the DOLE Regional Office after the final rated capacity and boiler classification are established. The rated capacity is not yet known. Do not assume that a particular operator credential is required or that no requirement applies. Obtain DOLE clarification before operation.

**Primary sources:** 2001 Rule 1160: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/39869 ; OSHC-hosted 2020 consolidated OSH Standards PDF: https://oshc.dole.gov.ph/wp-content/uploads/2020/12/OSH-Standard-2020.pdf ; RA 8495: https://lawphil.net/statutes/repacts/ra1998/ra_8495_1998.html .

### M-109 — S2: cooling/condenser auxiliaries must be explicit in the system energy boundary

The engineering measurement plan and methodology recommendations identify a cooling-water pump as a possible external auxiliary. The manuscript's explicit auxiliary examples listed the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition, and controls, but did not name a cooling-water pump or condenser fan. If the selected expander/condenser arrangement uses powered cooling equipment, omitting its real electrical input would understate the denominator of steady-state fuel-to-shaft efficiency.

**Disposition:** The manuscript now explicitly includes any cooling-water pump or condenser fan used by the selected arrangement in the auxiliary boundary and true-power measurement description. This is conditional: the actual condenser/cooling arrangement is not selected, and no such device is assumed to exist. Before testing, identify every included process auxiliary and measure its real power over the same synchronized steady-state interval as shaft output and fuel consumption. Instrumentation/DAQ power should be classified consistently with the final declared boundary rather than silently added or omitted.


### M-110 — S2: Philippine standard accuracy attribution and uncertainty terminology require correction

The methodology recommendations and shaft-power measurement plan previously attributed torque accuracy ±1% and rotational-speed accuracy ±0.5% to PNS/BAFS 397:2024. A full-text search of the official standard found no occurrence of “accuracy” or “0.5%”; the standard does require regular instrument calibration/physical checks and describes stabilized dynamometer-based testing, but it does not specify torque/speed accuracy values. By contrast, Table 1 of PNS/BAFS PABES 302:2020 explicitly lists a 1% minimum scale of accuracy for both rotational speed and torque. Annex A lists a Prony brake as one dynamometer option. That standard is for four-wheel tractors/PTO testing, not a steam expander.

The earlier plan also described the 1% values as measurement-uncertainty limits. Instrument scale/accuracy and combined measurement uncertainty are not interchangeable. The latter must be calculated for the complete measurement chain, including calibration, resolution, repeatability, drift, alignment, effective-arm geometry, synchronization, and other material contributors.

**Disposition:** Corrected the manuscript, methodology recommendations, engineering plan, and source-search log. The manuscript now uses 1% of measured value or better as a provisional instrument-performance target for torque and speed, informed by PNS/BAFS PABES 302:2020 only. PNS/BAFS 397:2024 is described only as a procedure-level adjacent reference for calibration and stabilized dynamometer testing. Both are explicitly non-normative for the steam expander. The manuscript now requires a separate uncertainty budget and an assessment of whether the smallest practically meaningful treatment effect is resolvable. Actual instrument selection, ranges, calibration, and uncertainty remain open.

**Primary sources:** PNS/BAFS PABES 302:2020, Table 1 and Annex A: https://amtec.uplb.edu.ph/wp-content/uploads/2021/01/BPS-End_FWT_MoT.pdf ; PNS/BAFS 397:2024: https://amtec.uplb.edu.ph/wp-content/uploads/2025/01/PNS-BAFS-397-2024-Internal-Combustion-Engine-%E2%80%94-Methods-of-Test.pdf .


### M-111 — S2: rotating-machinery protection must be explicit in the safety section

The engineering plan identifies hazards from the expander shaft, coupling, brake, exposed rotating parts, overspeed, possible flywheel/rotor failure, and brake heat. The manuscript's safety paragraph addressed pressure-vessel rupture, scalding, fire, electrical hazards, and boiler controls, but did not explicitly state the rotating-machinery protection measures. The instruments table's requirement for secure brake mounting and heat rejection is not a substitute for a system-level safety requirement.

**Disposition:** Added requirements to guard the expander shaft, coupling, brake, and exposed rotating parts; provide independent overspeed protection and secure mounting; provide appropriate containment if a flywheel or other high-energy rotating mass is used; verify brake thermal capacity and safe heat rejection; and define stop/trip criteria for overspeed, abnormal vibration, guard failure, loss of required cooling, and uncontrolled load/shaft behavior. These are design requirements, not evidence that the apparatus is already protected. The final arrangement and thresholds remain subject to qualified PME review before fabrication or operation.


### M-112 — S2: preheater requires independent overtemperature protection

The shaft-power measurement plan's safety hold points specify an independent preheater overtemperature cutout and fail-safe fuel shutoff, explicitly warning against reliance on the normal controller setpoint alone. The manuscript safety section listed high-pressure shutdown, flame supervision, and emergency fuel shutoff but did not explicitly require independent preheater overtemperature protection. A controller or sensor fault, or loss of fuel flow while the heater remains energized, could otherwise overheat stagnant WCO and increase fire/vapor-generation risk.

**Disposition:** Added a separate preheater overtemperature cutout, fail-safe fuel shutoff, and stop/trip criteria for sensor failure and loss of fuel flow during heating. The protection must be independent of the normal control loop. Actual sensor, cutout, setpoint, reset logic, interlocks, and process-safety/PME review remain unresolved until the heater and fuel-delivery architecture are selected. No safe operating temperature is inferred.


### M-113 — S2: mechanically driven auxiliaries must be reconciled with the shaft measurement plane

The revised energy boundary includes every external auxiliary electrical input, but the current apparatus is not yet selected and the manuscript did not state how to treat a process auxiliary mechanically driven from the expander shaft. If such an auxiliary takes power upstream of the brake measurement plane, the measured brake output could represent gross shaft power rather than net useful shaft output. Conversely, subtracting an auxiliary already located downstream of the brake would double-count its demand.

**Disposition:** Added a measurement-plane rule to the manuscript, engineering plan, and methodology recommendations: either measure net shaft power downstream of the mechanical auxiliary takeoff or quantify and subtract that mechanical auxiliary demand from gross shaft power. Do not count mechanically consumed shaft power as useful output. The actual drivetrain and auxiliary configuration remain facility/expander-dependent; no shaft-driven load is assumed.


### M-114 — S2: combustion exhaust capture and workplace-atmosphere controls must be explicit

The manuscript safety section required general "ventilation" but did not explicitly require capturing combustion products at their source, routing exhaust to a safe discharge point, or verifying workplace air quality where testing occurs indoors or near occupied areas. This leaves the control strategy underspecified for a WCO-fired burner/boiler, where combustion gases and other airborne contaminants could permeate the workroom.

**Evidence:** The official DOLE/OSHC-hosted *Occupational Safety and Health Standards (as amended)* state in Rule 1076.02 that suitable air supply must be maintained and mechanical ventilation provided where natural ventilation is inadequate; Rule 1076.03(1) requires work-generated dusts, gases, vapors, and mists to be removed at their points of origin and not permitted to permeate workrooms; Rule 1077.03 includes ventilation and substance concentrations in workplace measurements and specifies that measurements be performed by safety/medical personnel with adequate training and experience. The standards do not prescribe this prototype's exhaust design or a continuous CO-alarm setpoint.

**Disposition:** The manuscript now requires source capture and safe exhaust discharge, an OSH-approved local-exhaust/general-ventilation and workplace-monitoring plan for indoor/near-occupied testing, and calibrated ambient CO/other relevant contaminant measurements where warranted by the risk assessment. Qualified OSH personnel must set sampling and stop/evacuation criteria against applicable exposure limits. No numeric threshold, continuous-monitoring mandate, or emissions-performance outcome is inferred. Outdoor testing still requires a discharge location that does not expose occupied areas or air intakes.
