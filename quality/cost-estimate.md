# Preliminary research cost estimate

**Currency:** Philippine peso (PHP)  
**Price-check date:** 2 December 2026  
**Status:** Planning estimate only. It is not a supplier quotation, procurement authorization, or final bill of materials. The expander, boiler pressure/temperature, steam duty, and actual EARIST equipment inventory are not yet confirmed.

## 1. Executive estimate

| Scenario | Assumption | Estimated incremental student/project cost |
|---|---|---:|
| **A1 — Full EARIST trainer access** | EARIST provides an approved, operational thermal-power trainer/boiler/expander, pressure instrumentation, a usable shaft measurement point or dynamometer, machine shop, and most laboratory instruments. The project only supplies the WCO burner/fuel-conditioning subsystem, missing sensors, characterization, calibration, and consumables. | **₱25,000–₱45,000** |
| **A2 — Steam trainer available, but instrumentation is incomplete** | A permitted boiler/expander is available, but the project must add a brake/dynamometer, low-range force/torque measurement, tachometer/encoder, some pressure/temperature instruments, and data acquisition. | **₱40,000–₱80,000** |
| **B — No usable certified steam rig** | The team must obtain or commission a pressure-rated boiler/steam expander/condenser assembly, certified safety devices, installation, pressure testing, and applicable DOLE inspection/permit, in addition to the WCO system and instruments. | **₱150,000–₱300,000+** planning envelope; obtain vendor/inspection quotations before treating this as a budget. |

**Working planning figure until EARIST inventory is confirmed: ₱60,000–₱90,000.** This assumes some major steam equipment is available but not every instrument. If no permitted pressure-rated steam rig exists, the project may exceed this range substantially.

The estimate excludes tuition, printing/binding, transport, meals, and student labor. It also excludes the institutional cost of buying a full thermal-power trainer.

## 2. Critical EARIST asset lead — verify before spending

EARIST's FY2023 Annual Procurement Plan, page 54, lists **“Procurement of Thermal Power Plant Trainer for the Enhancement of Engineering Laboratories of EARIST”** with a total ABC of **₱12,000,000**, including a stated **₱10,000,000 CHED grant**. The plan schedules the first six procurement milestones in Q2 2023 and the remaining seven, including delivery/completion and acceptance/turn-over, in Q3 2023. EARIST's President's Corner separately reports securing a ₱10 million CHED grant for the thermal power plant trainer.

**Important limitation:** An annual procurement plan and grant announcement do not prove that the trainer was awarded, delivered, commissioned, is still operational, or is accessible to BSME students. The public transparency/procurement pages reviewed did not establish a notice of award, acceptance/turn-over, commissioning status, or technical specifications for this specific trainer. This does not prove that it was not acquired; it means the asset's current status is unverified. Do not assume the equipment is available.

If it exists and is accessible, it could remove the largest cost drivers: pressure-rated boiler, steam expander, condenser, instrumentation, and test infrastructure. It may still be impossible or unsafe to retrofit its burner without manufacturer/PME approval. Confirm the asset and allowed use with the Mechanical Engineering department/laboratory custodian before designing around it.

Sources:
- EARIST FY2023 Annual Procurement Plan: https://earist.edu.ph/wp-content/uploads/2023/02/EARIST-APP-FY-2023.pdf (see page 54; public PDF text confirms ₱12,000,000 total and Q2/Q3 2023 schedule).
- EARIST President's Corner: https://www.earist.education/presidents-corner
- EARIST Transparency Seal / procurement disclosures: https://www.earist.education/transparency

## 3. Candidate itemized costs

These are incremental estimates for a student-built WCO subsystem and measurement package. Items already owned by EARIST should be removed from the bill of materials.

| Cost item | Planning range | Basis / notes |
|---|---:|---|
| WCO collection, settling containers, decanting vessels, sampling bottles, coarse/fine filter housings and media | ₱2,000–₱5,000 | Planning allowance; filter rating must match the selected pump/nozzle. |
| Fuel pump, atomizer/nozzle, shutoff/check valves, tubing, fittings and return line | ₱4,000–₱10,000 | Planning allowance; pump/nozzle selection depends on measured WCO viscosity and required mass flow. |
| WCO preheater, PID/SSR control, independent overtemperature cutout and insulation | ₱2,500–₱5,000 | Planning allowance for heater, control, cutout and insulation; choose only after the actual fuel flow and heater duty are sized. |
| 2–3 suitable industrial temperature probes | ₱4,600–₱12,600 | Industrial K-type probes found at roughly ₱2,300–₱4,200 each; low-cost controller kits are cheaper but should not be treated as calibrated instrumentation. |
| Reaction-arm brake/dynamometer, low-range force gauge or load cell, encoder/tachometer, coupling/guard and data logger | ₱10,000–₱25,000 | A 6 N KERN force gauge was listed around ₱8,900; lower-range 2–5 N instruments may require quotation. A low-cost load-cell/HX711 kit is not research-grade without calibration and uncertainty verification. |
| Pressure measurement (one suitable pressure transmitter plus mechanical gauge, siphon/isolation fittings as required) | ₱3,000–₱15,000 | Public RS Philippines listings ranged from about ₱1,500 for a mechanical gauge to about ₱11,500 for a 0–10 bar transmitter. Verify process-temperature rating; a sensor must not be exposed directly to steam above its rating. |
| True-power measurement for external auxiliaries | ₱1,500–₱5,000 | Planning allowance; use a true-power meter/analyzer, not nameplate wattage. Remove if EARIST already has suitable instrumentation. |
| WCO characterization at DOST-ITDI | **₱5,900–₱7,600 per batch/sample set** | Published fee references: gross heating value ₱1,500; kinematic viscosity ₱800; density ₱700; flash point ₱700; water content ₱840; water and sediment ₱840; total acid number ₱520. Repeat water/moisture tests on raw and conditioned samples as needed. Confirm current fee/sample requirements before submission. |
| Calibration / metrology | ₱5,000–₱12,000 | ITDI NMD's published fees include load-cell/proving-ring calibration below 5 kN at ₱5,800 per direction, pressure gauge calibration at ₱975, non-contact tachometer calibration at ₱800, digital thermometer calibration at ₱2,180 for the first four points plus ₱1,090 per additional probe, and thermocouple-with-indicator calibration at ₱2,150 per point (300–1000 °C). Actual service range and uncertainty must be confirmed for the selected sensor. |
| Frame, mounting, shaft guard, thermal insulation, non-pressure structural fabrication and machining | ₱5,000–₱15,000 | Planning allowance assumes EARIST machine-shop access. Outsourced machining/welding can increase this substantially. |
| PPE, spill containment, fire protection, ventilation/ducting, emergency fuel shutoff and consumables | ₱3,000–₱8,000 | Planning allowance; final requirements depend on the burner and laboratory risk assessment. |
| Contingency | 10–15% of subtotal | Covers price movement, replacement probes/fittings, and failed pilot components. |

The line-item ranges overlap by scenario: do not add every maximum blindly. Remove equipment supplied by EARIST, then produce a final bill of materials after the expander, pressure envelope, and instrumentation are selected.

## Price and calibration sources

- DOST-ITDI Testing and Analysis fee schedule (fuel characterization): https://itdi.dost.gov.ph/technical-services-fees/testing-and-analysis/
- DOST-ITDI National Metrology Division calibration fees (load cells, pressure gauges/transducers, tachometers, thermometers/thermocouples): https://itdi.dost.gov.ph/technical-services-fees/nmd-calibration-fees/
- DOST-MIRDC in-house testing/calibration services: https://mirdc.dost.gov.ph/in-house-testing-services-2/
- RS Philippines product catalogue (pressure transmitters, gauges, thermocouples, steam relief valves): https://ph.rs-online.com/
- element14 Philippines product catalogue (force gauges and instrumentation): https://ph.element14.com/

The RS/element14 figures above are catalogue observations from 2 December 2026, not binding quotations. Marketplace prices for generic load cells/controllers are not accepted as proof of accuracy or suitability for steam service. The final bill of materials must use manufacturer datasheets, range/accuracy specifications, and written supplier quotations.

## 4. Pressure equipment is the major cost and compliance risk

The steam expander requires a pressure-rated boiler and steam circuit. The system must not use an improvised pressure vessel or a generic low-cost relief valve.

- DOLE occupational safety rules state that a boiler may not be installed or operated without the required permit and inspection; plans/design and qualified professional review are required. A miniature boiler is not automatically exempt.
- A boiler safety valve must be selected for the actual boiler capacity, set pressure, steam service, and applicable code. Published industrial steam safety-valve examples on RS Philippines were approximately **₱26,700–₱81,600**, depending on model/size/set pressure. This is a price reference, not a selected part.
- Boiler/pressure-vessel design, fabrication, NDT/hydrostatic testing, installation, inspection, permit fees, and professional sign-off are **not priced** here. They require a defined design and written quotations.
- The ESSOM TH120 and Kinetics TH23 are educational steam-plant references, but no public Philippine purchase price was confirmed. Do not assume an inexpensive steam engine kit is pressure-rated or approved for this duty.

If EARIST's thermal-power trainer is not available, obtain written quotations for the complete pressure-rated steam subsystem before committing to the thesis scope. The pressure equipment may make a fully new build infeasible under a typical student budget.

Regulatory references:
- DOLE Occupational Safety and Health Standards 2020, Rule 1160 (Boiler), including definitions and permit/design provisions: https://oshc.dole.gov.ph/wp-content/uploads/2020/12/OSH-Standard-2020.pdf#page=74.
- Philippine government boiler permit/inspection requirements: https://lawphil.net/ and current DOLE implementing rules.

## 5. What must be checked in EARIST before finalizing the budget

Ask the ME laboratory custodian or department chair to confirm the following. The public EARIST procurement documents identify a thermal-power-trainer project but do not reveal its final installed inventory.

- [ ] Was the ₱12M Thermal Power Plant Trainer actually procured, delivered, accepted, commissioned, and is it operational?
- [ ] Can BSME thesis groups access it, and who is the responsible laboratory custodian?
- [ ] Does it contain a permitted boiler/steam generator? Record manufacturer, model, capacity, maximum allowable working pressure, inspection/permit status, and approved fuel.
- [ ] Does it have a reciprocating engine or steam turbine? Record speed, torque/power rating, steam inlet/exhaust conditions, and whether the shaft is accessible before any generator.
- [ ] Does it include a dynamometer, torque transducer, load cell, tachometer/encoder, pressure transmitters, thermocouples, data logger, and true-power analyzer?
- [ ] Does it have a condenser, cooling-water loop, feedwater pump, water-level protection, independent safety valve, and emergency shutdown?
- [ ] Is burner replacement/retrofit permitted by the manufacturer and the institution's PME/safety officer? Do not assume that a WCO burner can be connected to the trainer.
- [ ] Which WCO characterization instruments are available: analytical balance, viscometer, moisture analyzer/Karl Fischer, flash-point tester, acid-value titration setup, and bomb calorimeter?
- [ ] Which machine-shop facilities are available: lathe, milling, welding, sheet-metal work, machining, and approved hydrostatic testing?
- [ ] Can EARIST or a partner laboratory calibrate the force/torque, pressure, temperature, mass, and speed instruments?

## 6. Cost decision rule

1. **Do not purchase a boiler, engine, safety valve, or pressure transmitter yet.** First verify the EARIST trainer and existing laboratory equipment.
2. If a certified trainer is available and can safely accept the WCO burner, target Scenario A1/A2 and remove duplicated equipment from the budget.
3. If no permitted pressure-rated steam rig is available, pause procurement and obtain professional/vendor quotations. Reassess project feasibility before fabrication.
4. Keep the mechanical output measurement direct: calibrated torque × measured rotational speed. Do not spend money on a generator merely to infer shaft power.
5. Use DOST-ITDI for the minimum WCO characterization panel and DOST-MIRDC/ITDI NMD for calibration where the required range and uncertainty are supported.

**Budget status:** provisional; final cost depends primarily on EARIST trainer availability, permission to use/modify it, expander selection, and the pressure-vessel compliance route.
