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

**Not compliant with the stated document specification:**

- Global text is set to Libertinus Serif, 11 pt, rather than the requested Arial Narrow, 12 pt.
- References are explicitly reduced to 9 pt.
- Running header and footer use 8 pt and 9 pt.
- Word spacing is set to 200%, creating visibly excessive spacing on the cover and some justified lines.
- The cover's author list is compressed into one long line.
- The requested capital-I-height base word spacing has not been measured or implemented.
- The available font archive was not suitable for repository/CI use because it contained only a Bold face and had restricted embedding metadata. Do not commit or embed it without a valid licence.

Do not claim that the current PDF satisfies the required typography. Resolve font licensing and implementation first, then recompile and inspect the complete PDF.

## C. Adversarial findings

Severity: **S0** fatal; **S1** major; **S2** significant; **S3** minor; **S4** editorial.

| ID | Severity | Finding / panelist challenge | Required action |
|---|---|---|---|
| M-01 | S1 | **Fuel-flow control is asserted but not engineered.** A balance/load cell measures mass loss; it does not by itself hold WCO mass-flow rate constant across temperature treatments. How will the pump or metering device maintain target mass flow as viscosity changes? | Specify the metering architecture, control method, calibration curve, feedback or adjustment procedure, acceptable deviation, and independent verification of mass flow. |
| M-02 | S1 | **Steam quality may be unidentifiable.** In the two-phase region, pressure and temperature alone do not determine steam quality. A condensate mass measurement determines mass, not enthalpy or dryness. | Select and justify a suitable calorimetric or other steam-state measurement method, or restrict operation to a verified superheated/single-phase condition. Define uncertainty and the enthalpy calculation. |
| M-03 | S1 | **Pressure equipment is not yet designed or approved.** The manuscript lists safety devices but has no design pressure, capacity, vessel design, materials, calculations, fabrication procedure, inspection plan, or confirmed applicable code. | Obtain a qualified engineer's code determination and documented design review before fabrication or operation. A generic checklist does not establish compliance. |
| M-04 | S1 | **The sample size remains unresolved.** The original fixed three-run minimum and five-run preference were not supported by pilot variance or power analysis. | The manuscript now requires an a priori power analysis based on pilot variance, a practically meaningful effect, three groups, and the two-outcome correction. Three to five runs are treated only as a provisional shakedown range; if retained as the final resource-constrained design, the study must be described as exploratory. |
| M-05 | S2 | **Detailed engineering design is not yet presented.** The proposal describes subsystem functions but does not establish burner type, atomizer/nozzle, chamber geometry, heat-transfer surface, boiler capacity, rated operating envelope, material selection, or design calculations. | Add design requirements, selection rationale, sizing calculations, drawings, and component specifications. Distinguish calculations from assumptions and supplier ratings. |
| M-06 | S2 | **Fuel characterization methods are not yet finalized.** Candidate method families are documented, but the actual laboratory standards, equipment, sample conditioning, and uncertainty remain unconfirmed. | The manuscript now adds acid value and separates measured HHV from derived LHV. Confirm each method with the laboratory, document sample compatibility and method scope, and complete the instrument-specific uncertainty budget before testing. |
| M-07 | S2 | **The energy-balance boundary needs a complete inventory.** The efficiency equation includes WCO LHV and auxiliary electricity, but the final equipment inventory may omit water-feed pumping, control electronics, ignition, or other loads. Boiler inventory changes, blowdown, and transient heat storage also need treatment. | Draw a system-boundary diagram; list every energy stream; define steady-state acceptance; account for mass/energy accumulation and blowdown where material. |
| M-08 | S2 | **Measurement uncertainty is not yet quantified.** Calibration is mentioned, but no instrument-specific uncertainty budget or propagation result can be completed until instruments and ranges are selected. | The manuscript now adopts JCGM 100:2008 and its 2026 nonlinearity amendment as the framework. Complete the instrument-specific budget and propagation through steam-energy and efficiency equations after equipment selection. |
| M-09 | S2 | **The conceptual framework was initially a table captioned as a figure.** | Corrected in the current source: the three-column object is now captioned “Table 1.” Confirm numbering and references after final layout. |
| M-10 | S2 | **Research locale and feedstock supplier remain unconfirmed.** Equipment layout, fuel quantity, utilities, ventilation, and safe operating conditions depend on the actual facility and oil source. | Confirm site access, WCO supply, collection traceability, utilities, waste handling, and supervision before final design. |
| M-11 | S2 | **The independent-variable manipulation needs a validated operating window.** Treatment levels are intentionally unset, but no preliminary protocol or criteria define feasible, safe, and sufficiently separated temperature levels. | Define viscosity-temperature characterization, preliminary test sequence, sensor location, stability criteria, upper temperature limits, and stop conditions before assigning T1–T3. |
| M-12 | S1 | **The proposed closed steam generator appears likely to meet the broad Rule 1160 definition of a steam boiler.** Rule 1162 requires a permit before installation/operation and design documents for locally fabricated boilers; Rule 1162.01 adopts current editions of ASME BPVC, ASME piping, API, ISO, and PSME codes. | Rule 1160 and the 2005 amendment to inspection/testing requirements have been added to the manuscript and bibliography. The researchers must obtain DOLE Regional Office confirmation of classification, permit, inspection/testing route, and applicable current code editions before design/fabrication. |
| M-13 | S3 | **The literature gap remains provisional.** The manuscript correctly limits its claim, but the Philippine search is explicitly incomplete and some adjacent studies are not restaurant-WCO studies. | Expand the search across Philippine repositories, theses, conference proceedings, and international databases; document search terms, dates, and inclusion criteria. |
| M-14 | S3 | **The working PDF contains researcher-verification notes.** They are explicitly marked not for submission but occupy the final page. | Keep them in the working copy while unresolved; move them to a separate internal checklist before producing a submission copy. |
| M-15 | S3 | **Repeated future-tense constructions reduce readability.** | Consolidate repeated procedural wording without removing operational detail or changing the researchers' intended methods. |
| M-16 | S1 | **The original problem statement used a tautological gap:** it described the absence of data for the proposed apparatus and selected feedstock, which is true of any newly proposed apparatus and does not establish a literature gap. | Revised the statement to identify the specific combination not established in the studies reviewed to date, with explicit provisional language and a requirement for a broader search. Reassess this claim after the expanded literature review. |
| M-17 | S1 | **Mechanical design responsibility is a statutory gate.** RA 8495 Sections 33(a) and 35 restrict responsible charge of mechanical designs/plans and require designs, plans, layouts, and specifications to be prepared by or under the responsible charge of and duly signed and sealed by a Professional Mechanical Engineer. | RA 8495 has been added to the manuscript and references. Engage a licensed PME to take the required responsible charge and confirm the exact scope of professional review/signature/seal before any fabrication. |
| M-18 | S1 | **The initial literature review missed several directly comparable studies.** Wirawan et al. (2017) varied WCO preheating temperature and pressure; Sudarno et al. (2025) measured steam production and efficiency using a preheated WCO stove; Irawan et al. (2026) tested a WCO-fueled steam-pressurized burner; and Fernanda et al. (2026) integrated a waste-oil boiler. The novelty claim was too broad until these were considered. | Four studies have been added and the gap narrowed to pressurized useful-steam output, temperature as the sole factor, controlled fuel flow, and full auxiliary-energy accounting. Complete the wider search and compare full methods before treating this gap as definitive. |
| M-19 | S2 | **Fernanda et al. (2026) contains an unresolved abstract-level energy-balance inconsistency.** The abstract reports 0.0170 kg/s steam generation, 38,382 W heating power, and 1.2 kg/h fuel consumption; those figures do not reconcile without further information. | Cite the paper only as evidence of an integrated waste-oil/steam arrangement. Do not use its numerical performance as a benchmark until the full calculations, units, and energy balance are checked. |
| M-20 | S2 | **Wirawan et al. (2017) reports preheater setpoints of 350–390 °C while citing a WCO flash point of 309 °C.** The flash-point value is cited from an earlier source rather than measured in that study. | Do not transfer these setpoints to the present apparatus. Determine treatment levels from the actual feedstock's measured properties and a licensed PME's safety review. |
| M-21 | S1 | **A potentially overlapping Philippine thesis was found only through an unauthenticated third-party mirror.** The document excerpt is titled “Design and Development of Used Oil-Powered Stove with Built In Off-Grid Micro Steam Generator” and attributes itself to a BS Electrical Engineering thesis at the University of Southern Mindanao–Kidapawan City Campus. The mirror metadata inconsistently lists a different school/course. | Do not cite the mirror as an academic source. Obtain the original from the USM library, author, or adviser and verify its status, date, design, fuel, steam circuit, and results. If authentic, include it in the Philippine literature review and narrow the novelty claim accordingly. |
| M-22 | S2 | **Asmoro et al. (2025) is a close WCO-stove comparator.** It reports 54.4% WBT thermal efficiency and 430.1 W electrical consumption, but reports electricity separately from the fuel-only thermal-efficiency denominator. Its fuel feed uses timed solenoid pulses rather than a demonstrated constant mass-flow controller. | Added to the manuscript and evidence matrix. Explicitly distinguish net system efficiency and continuous mass-flow control from this stove's reported thermal efficiency and pulsed fuel delivery. |
| M-23 | S2 | **Simpao et al. (2026) is a recent Philippine WCO-stove study.** It evaluates WCO, WEO, and a 50:50 blend using a TOYA burner, with thermal efficiency and emissions outcomes. | Added to the Philippine related-studies section. It does not test pressurized steam generation or burner-inlet preheating temperature; the full conference paper should be inspected before detailed numerical comparison. |
| M-24 | S1 | **The LHV measurement description risked conflating gross calorific value with lower heating value.** An oxygen-bomb calorimeter ordinarily reports gross/higher heating value; LHV requires a water-vapor correction based on hydrogen content and moisture or another validated method. | The manuscript now separates HHV measurement from LHV derivation and requires the hydrogen/moisture basis, equation, and uncertainty to be documented. Laboratory capability and the final method remain to be confirmed. |
| M-25 | S2 | **Trial independence is asserted but not operationally defined.** Repeated runs on one apparatus can be correlated by thermal carryover, startup state, day, or feedstock batch. | The manuscript now defines an independent run as a full startup–steady-state–shutdown cycle after return to specified starting conditions and requires randomized order and blocking where material. Validate the reset and account for day/batch effects in the final analysis. |
| M-26 | S2 | **Steam/condensate mass collection lacks an explicit water mass-balance closure.** Blowdown, venting, relief discharge, leaks, retained boiler inventory, and incomplete condensation can bias steam rate and efficiency. | The manuscript now requires recording these streams and checking a water mass balance for each trial. Define capture efficiency and flag trials with unquantified losses. |
| M-27 | S2 | **Simpao et al. (2026) contains internal interpretation issues that must not be repeated.** It describes 19.8% efficiency as within a Tier 3 threshold of ≥20%, although 19.8% is below that threshold; it also compares short-duration pollutant samples with longer-period WHO averages and appears to mix CO units (ppm versus g/MJ) in its tier discussion. | The manuscript cites only the reported WCO/WEO stove comparison and does not repeat the paper's safety/tier conclusions. Treat its efficiency and emissions values as the authors' reported results, not as proof of standards compliance or indoor safety. |

## D. Priority order

1. Resolve M-01 through M-04 before claiming that the experiment is adequately specified.
2. Resolve M-05 through M-08 before freezing equipment design and measurement procedures.
3. Resolve M-10 through M-12 before fabrication.
4. M-09 has been corrected by relabeling the three-column object as Table 1. M-16 has been corrected provisionally with a bounded literature-based gap statement. M-18 adds four close comparators and narrows the novelty claim; the broader search remains open. M-19 and M-20 document comparator limitations and prevent unverified literature values from becoming design targets. M-22 and M-23 add the WCO-stove electrical-consumption and Philippine stove comparators. M-24 separates HHV measurement from LHV derivation; confirm laboratory capability and the calculation basis. Resolve M-13 through M-15 during manuscript revision.
5. Authenticate M-21 through the University of Southern Mindanao before accepting the local novelty claim; resolve M-22 and M-23 comparisons in the final literature synthesis.
6. Resolve M-01 by selecting, calibrating, and validating the continuous fuel-flow controller; resolve M-02 by selecting the steam-state measurement method; resolve M-04 through a pilot-based power analysis; and complete the instrument-specific M-08 uncertainty budget.
7. Complete typography only after a licensed font route is established.

## E. Current acceptance status

- Typst compilation: **PASS**.
- PDF generation: **PASS**.
- Sampled visual inspection: **PASS with formatting defects**.
- Requested typography: **FAIL / pending licensed font**.
- Citation existence and metadata: **initial audit completed; one author correction applied**.
- Citation-to-claim support: **not yet fully audited**.
- Experimental design and measurement defensibility: **not yet accepted; S1 findings remain open**.
- Pressure-equipment compliance: **not established**.
- AI-detector percentage: **not available and not asserted**.
