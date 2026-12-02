# Steam-expander shaft-power measurement plan

**Status:** Candidate engineering plan; not yet a final design specification.  
**Researcher decision:** The prototype's useful output is mechanical shaft power under an applied load. A generator is excluded. Recorded in issue #13 on 2 December 2026.  
**Research contract:** One traceable WCO batch; sole candidate independent variable is measured WCO temperature immediately upstream of the atomizer.

## 1. System boundary

The revised candidate energy-conversion chain is:

`WCO preparation → metered fuel delivery → atomization → combustion → boiler → steam expander → measured shaft load`

The shaft is the final useful output. The project does not include an electrical generator or grid connection. The steam expander may be a small reciprocating engine or an impulse turbine; the type is not selected yet.

## 1A. WCO feedstock pre-processing (controlled preparation)

Apply one preparation sequence to the entire experimental batch before splitting it among the temperature treatments:

1. Quiescent settling/gravity separation of free water and dense food residues.
2. Decant the clarified upper oil phase.
3. Coarse filtration for visible food particles and large solids.
4. Fine filtration using a pore rating selected from the actual pump/nozzle passage and supplier requirements.
5. Controlled dehydration with safe vapor handling; consider vacuum dehydration only if justified by the moisture measurement and available equipment.
6. Homogenize and store in a sealed, chemically compatible container.

Record mass before/after each stage, batch identity, moisture and insoluble solids before/after conditioning, final conditioned-fuel yield, and storage conditions. Apply identical settling, filter rating, dehydration, and storage conditions to all T1–T3 trials. These are feedstock-preparation controls, not experimental factors.

Full oil distillation/refining, deacidification, bleaching, solvent extraction, or biodiesel conversion is not included by default. Add a targeted treatment only if a measured contaminant or pilot failure demonstrates the need. Do not confuse controlled water removal (including possible vacuum dehydration) with distilling/fractionating the oil itself.

## 2. Primary response variables

1. **Brake/shaft power**, calculated from measured shaft torque and rotational speed.
2. **Overall fuel-to-shaft efficiency**, using shaft power as the useful output and including all external auxiliary electrical inputs within the declared boundary.

Supporting measurements include WCO mass-consumption rate, steam mass flow/consumption, steam pressure and temperature/state, boiler pressure, shaft torque, shaft speed, exhaust temperature, combustion-stability events, and auxiliary electrical power.

## 3. Shaft torque and speed measurement

### Candidate instrumentation

- A calibrated in-line rotary torque transducer is the preferred direct method if a suitable range, coupling, and data-acquisition channel are available.
- A lower-cost candidate is a reaction-arm dynamometer/brake with a calibrated load cell at a known effective arm length. The brake reaction force is converted to torque using the measured perpendicular moment arm.
- Measure shaft speed with an optical encoder or tachometer. Select a range and pulse resolution suitable for the chosen expander speed.
- Calibrate the torque/load measurement with traceable deadweights or a calibrated reference before and after the test series. Verify the effective arm length and alignment.
- Do not infer torque from engine pressure, theoretical diagrams, belt tension, or nameplate ratings.

For a reaction-arm arrangement:

[
\(T = F r_{\perp}\)
]

where (F) is the measured reaction force and (r_perp) is the perpendicular distance from the shaft axis to the force line of action.

Brake power is:

\(P_b = \frac{2\pi N T}{60}\)

where (N) is shaft speed in revolutions per minute and (T) is torque in N·m. The resulting power is in watts.

### Load-control requirement

The brake/dynamometer load is a controlled operating condition, not a second experimental factor. Select a feasible load point during preliminary commissioning and hold the same load-setting/control rule across the WCO-temperature treatments. Record actual torque and speed throughout the steady-state interval. Do not claim a fixed torque if the brake cannot maintain it; document the actual control mode and deviations.

A full load-speed map would introduce another experimental dimension and is not part of the current one-factor paper unless the researcher/adviser explicitly revises the design.

## 4. Candidate brake/dynamometer architectures

| Candidate | Advantages | Limitations / checks |
|---|---|---|
| Reaction-arm friction brake (Prony/rope style) | Mechanically simple; low electrical complexity; torque can be measured by a load cell and known arm. | Friction heating, wear, torque ripple, cooling requirement, guarding, and calibration; may be unsuitable at high speed. |
| Water-cooled brake/dynamometer | Can dissipate continuous mechanical power and provide a controllable load. | Requires cooling-water flow and measurement; leakage, corrosion, and heat rejection must be engineered. |
| Eddy-current brake | Smooth controllable load with no friction contact at the rotor. | Requires electrical excitation/control, suitable speed range, and calibration; auxiliary electrical input belongs in the system boundary. |
| In-line torque transducer with a separate load | Direct torque measurement and clearer calibration chain. | Higher cost; alignment, coupling, temperature, vibration, and overload range must be checked. |

Do not select a brake from a nominal power rating alone. First estimate the expander's feasible torque-speed envelope from its design and a controlled commissioning test, then select the instrument and load range with adequate overload margin.

## 5. Energy calculations

Overall fuel-to-shaft efficiency:

\(\eta_{f\to s} = \frac{P_b}{\dot m_f\,LHV_{WCO}+\sum P_{aux}}\times100\%\)

Use consistent power units in the numerator and denominator: if WCO LHV is in kJ/kg and mass flow is in kg/s, the fuel chemical-energy rate is in kW, so express measured brake power and auxiliary electrical power in kW (or convert all terms to W). The same consistency applies to the steam-side equation when enthalpy is in kJ/kg and steam flow is in kg/s.

where:

- (P_b) is measured brake/shaft power;
- (dot m_f) is measured WCO mass-flow rate;
- (LHV_{WCO}) is the characterized feedstock lower heating value on a stated basis;
- (sum P_{aux}) is measured external auxiliary electrical power inside the boundary.

Include the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition, control electronics, cooling-water pump, and other equipment inside the declared boundary. Use a true-power analyzer; do not substitute nameplate ratings. If recovered combustion heat is used for preheating, define the boundary to avoid double counting.

A supporting steam-to-shaft expander efficiency may be reported only if steam mass flow and inlet thermodynamic state are measured defensibly:

\(\eta_{expander} = \frac{P_b}{\dot m_s(h_{in}-h_{exhaust})}\times100\%\)

This expression requires the correct exhaust state/enthalpy and a complete mass/energy boundary. Do not use it if wet-steam quality, exhaust condition, or mass flow is not known.

**Critical distinction:** Alit, Rahman, and Ibrahim (2022) at PNJ calculate a peak turbine power of 421.011 W from steam mass flow and inlet/outlet enthalpy; the associated thesis abstract separately reports 37 W actual power. The accessible proceedings paper does not explain the direct measurement behind the 37 W. This illustrates why ṁ(h_in−h_out) must be treated as a steam-side thermodynamic power estimate, not measured shaft output. The project's primary result must come from measured shaft torque and speed; report the steam-side estimate separately and compare them only after defining the expander efficiency and measurement boundaries.

## 6. Experimental control

- Keep WCO source/batch, preparation, burner/atomizer, combustion-air supply, feedwater inlet condition, and selected shaft-load setting consistent across the three fuel-temperature treatments. Select treatment temperatures only after measuring the conditioned WCO's viscosity-temperature curve, moisture, insoluble solids, and flash point, and after checking the pump/nozzle and heater ratings. The measured factor is the actual bulk WCO temperature immediately upstream of the atomizer, not heater-wall or controller setpoint. Place and calibrate the sensor close to the nozzle inlet. Do not copy the 350–390 °C setpoints reported in Wirawan et al. (2017) as safe design values; verify that paper's sensor location and the thermal-stability/flash/coking implications before using it as a comparison.
- Maintain and independently verify WCO mass flow. Temperature-dependent density/viscosity makes fixed volumetric delivery inadequate as proof of constant mass flow.
- Select one feasible expander operating point and brake-load control rule during preliminary testing. Do not select treatment temperatures before feedstock characterization and qualified safety review.
- Define steady-state criteria for boiler pressure, steam state, fuel temperature, fuel mass flow, shaft speed/torque, and auxiliary loads.
- Define an independent run as a full startup–steady-state–shutdown cycle after return to the specified starting state. Randomize treatment order and block by day/batch where needed.
- Record raw time-series torque, speed, steam conditions, fuel mass, and auxiliary power; calculate run-level averages only after predeclared stability criteria are met.

## 7. Expander-type decision still open

| Type | Potential fit | Main design burden |
|---|---|---|
| Small reciprocating steam engine | Lower speed and potentially higher shaft torque; easier to apply a brake load at modest RPM. | Cylinder, piston/seals, valve timing, lubrication, condensate handling, flywheel/overspeed protection, and fabrication tolerances. |
| Small impulse turbine | Compact rotating expander; aligns with existing Indonesian mini-PLTU demonstrators. | High rotational speed, nozzle/rotor design, balancing, bearings, containment, overspeed protection, and low-torque measurement. |

The final type must be selected from actual component availability, achievable shaft output, pressure/temperature rating, manufacturability, and qualified safety review—not from novelty preference.

### International steam-expander test-rig reference

Weerasinghe and Hounsham (2017), *Small Engines as Bottoming Cycle Steam Expanders for Internal Combustion Engines*, tested small reciprocating and Wankel engines as steam expanders using a custom table-top dynamometer. Their measurement chain uses an inline torque transducer, optical pulse encoder for shaft speed/crank angle, pressure/temperature sensors at steam inlet/outlet/cylinder, and condensate mass collected over time. Because exhaust steam is wet, they added a reheater-based steam-quality analyzer; pressure and temperature alone cannot identify wet-steam quality. The paper describes reciprocating expanders as high-torque and relatively simple, with low operating speeds, and notes small-engine endurance/reliability concerns. It tests with industrial steam at 10–15 bar; those pressures are not design targets for this project.

**Method implication:** The preferred measurement is direct inline torque plus encoder/tachometer. A reaction-arm brake with a calibrated load cell is a lower-cost alternative if its uncertainty is adequate. The study supports the need to distinguish actual shaft power from steam-side enthalpy-drop estimates and to avoid calculating engine efficiency unless exhaust steam state/quality is known.

Source: Weerasinghe, R., and Hounsham, S. (2017), Journal of Combustion, Article ID 1742138, https://doi.org/10.1155/2017/1742138 (full open-access article).

### Preliminary preferred architecture (not yet frozen)

A **single-cylinder reciprocating steam engine with a mechanical brake dynamometer** is the leading candidate over an impulse turbine for this project. Reasons: the shaft speed is lower than a typical small impulse rotor, the torque is more amenable to direct brake measurement, and commercial educational rigs already demonstrate a spring-balance/weight brake arrangement. The ESSOM TH120 specification reports approximately 7 W mechanical output at about 2000 rpm with a mechanical brake dynamometer; the Kinetics TH23 reports a 5 W double-acting reciprocating engine. These are feasibility references only, not target specifications.

The 7 W / 2000 rpm reference corresponds to only about 0.033 N·m. A reaction-arm brake with a short, accurately measured lever arm and a low-range calibrated load cell may be more practical than a general-purpose in-line torque transducer. Alternatively, a modest belt reduction could increase torque at the brake shaft, but its losses would then be part of the measured system boundary. A pilot sizing calculation must establish whether the chosen output is large enough for reliable measurement and the intended mechanical demonstration.

For a **50 mm effective reaction arm**, the corresponding load-cell force is approximately 0.48 N at 5 W/2000 rpm, 0.67 N at 7 W/2000 rpm, 2.39 N at 25 W/2000 rpm, and 4.77 N at 50 W/2000 rpm. A 5 W engine at 1200 rpm gives about 0.040 N·m and 0.80 N on the same arm. These are sizing examples, not a target output. The load cell should be selected so its calibrated force range covers the maximum brake reaction with overload margin and its resolution/uncertainty is small relative to the minimum expected reaction force. A generic 50–100 N load cell would likely be unnecessarily insensitive for a 5–7 W engine; a low-range 0–5 N or 0–10 N sensor may be more appropriate, subject to actual accuracy, creep, temperature, and calibration data.

**Preliminary recommendation:** use a reciprocating engine and a reaction-arm brake/dynamometer as the default design path; retain an impulse turbine only if a verified available unit offers a materially better output/measurement/safety envelope. Do not copy the 4 bar or 5 kg/cm² reference operating pressures. The actual pressure must be derived from the selected engine and a qualified pressure-vessel design review.

**Provisional target recommendation — derived under researcher authorization in issue #16; awaiting researcher approval:**

Recommend a **minimum sustained brake-power target of 50 W**, with a **design/validation envelope of approximately 50–90 W** at a selected, repeatable shaft operating point. Treat 90 W as an upper comparison/aspirational level, not a guaranteed result. Do not use 5–10 W as the project target unless facility or expander constraints force a documented downscale.

Rationale:
- The Kinetics TH23 vendor specification is a 5 W reciprocating engine at 1200 rpm and 1 kg/h saturated-steam consumption at 4 bar; the generator is rated only 2.5 W. The ESSOM TH120 specification gives approximately 7 W mechanical at 2000 rpm, with a spring-balance mechanical brake. These demonstrate that 5–7 W is an educational miniature scale, not a compelling target for a full student-built WCO-fired boiler/expander.
- The Philippine ASCOT 2022 procurement specifies a complete steam-engine trainer at approximately 90 W and 2000 rpm with a band-brake dynamometer, torque/speed/power display, steam-state measurement, condensate measurement, and DAQ. This is a relevant local engineering benchmark, not a component quote or an obligation to match its turnkey apparatus.
- A 50 W minimum is about 56% of that 90 W benchmark and 7–10 times the 5–7 W miniature engines. It is large enough to make the mechanical output materially distinguishable while remaining below the institutional trainer scale. It is a feasibility target, not evidence of novelty.

Measurement sizing illustration:
- At 2000 rpm, 50 W requires (T=0.239\,\mathrm{N\,m}); 90 W requires (T=0.430\,\mathrm{N\,m}).
- At 1000 rpm, 50 W requires (T=0.477\,\mathrm{N\,m}); 90 W requires (T=0.859\,\mathrm{N\,m}).
- With a 100 mm effective reaction arm, these correspond to force readings of about 2.39–8.59 N. A calibrated 0–20 N force transducer/load cell with ≤0.01 N display resolution is a plausible starting specification, subject to its actual accuracy, creep, hysteresis, thermal isolation, overload rating, and calibration certificate. This is not yet a selected instrument.
- The resulting torque range is roughly 0.24–0.86 N·m over 1000–2000 rpm. A direct inline torque transducer should cover this range with suitable overload margin and resolution if it is more economical/available than the reaction-arm system.
- A 50–90 W brake dissipates the same 50–90 W as heat continuously. Brake surface temperature, guarding, friction stability, and heat rejection still require design and measurement; the load is modest but not negligible.

Steam/boiler duty remains a major uncertainty:
- TH23's stated 1 kg/h at 5 W implies 0.20 kg/h per mechanical watt for that particular miniature system. A simple linear scale to 50–90 W would imply 10–18 kg/h. This is only a conservative order-of-magnitude screening extrapolation from one vendor specification; it is not a validated specific-steam-consumption law and must not be used as a boiler design value.
- The ESSOM TH120's approximately 7 kg/h figure is boiler equivalent evaporation/capacity, not a clearly stated engine steam-consumption rate. Do not treat it as 7 kg/h actual engine demand.
- Before fixing boiler duty or fuel rate, obtain an actual candidate expander's steam-consumption map or measure steam mass flow during a qualified pilot. Calculate the boiler heat input from measured feedwater/steam enthalpy rise and losses; derive WCO fuel rate from the characterized batch LHV and measured boiler performance.
- The TH23's 4 bar and TH120's 5 kg/cm² ratings are vendor-specific reference conditions, not proposed operating pressures. The selected engine envelope and PME/DOLE determination control the eventual pressure design.

Decision status: **recommendation only; awaiting researcher approval and budget/facility feasibility**. The researcher has since set a hard total project ceiling of ₱40,000 (₱10,000 per member × four members). The 50 W minimum / 50–90 W envelope is plausible only if an approved institutional steam rig, expander, brake, and most measurement channels are provided in-kind and WCO-burner integration is permitted. If the safe apparatus cannot fit within the cap, do not force the target by omitting pressure-equipment safety, inspection, calibration, or essential measurement; return a feasibility/pivot decision. If EARIST confirms only a 5–10 W accessible engine, revisit the target against the actual facility capability before changing the study contract. Do not procure the engine, boiler, brake, load cell, or pressure components from this screening calculation.

Sources:
- Kinetics, [TH23 Miniature Steam Power Plant specification](https://kinetics.co.th/home/assets/upload/file/5b602b6ba6e55.pdf), pp. 1–2.
- ESSOM, [TH120 Mini Steam Power Plant](https://essom.com/author/admin01/page/9/), technical data: 7 W mechanical, 2000 rpm, spring-balance brake.
- PhilGEPS, [ASCOT Mechanical Engineering Research Laboratory Equipment, Ref. 8555570](https://notices.philgeps.gov.ph/GEPSNONPILOT/Tender/PrintableBidNoticeAbstractUI.aspx?refid=8555570), 90 W at 2000 rpm, band brake and measurement system.


### Commercial reciprocating-engine feasibility reference (not selected)

A Kinetics TH23 miniature steam-power-plant specification describes a single-cylinder, double-acting reciprocating steam engine rated at **5 W maximum**, **1200 rpm maximum**, and **1 kg/h saturated-steam consumption at 4 bar**, with a gas-heated 4 bar boiler, atmospheric condenser, and 100 L/h cooling-water consumption. It demonstrates that a small reciprocating engine can be instrumented as a teaching plant, but it is an educational-scale reference rather than a practical power target. Its original configuration couples the engine to a 2.5 W DC generator; this project would replace that generator with a calibrated mechanical load if a comparable engine were used. The 5 W rating is very small and may be insufficient for the researcher's intended notion of a useful machine; do not adopt it without a defined load requirement.

Source: Kinetics, *TH23 Miniature Steam Power Plant*, technical specification PDF: https://kinetics.co.th/home/assets/upload/file/5b602b6ba6e55.pdf (specification lines list engine output/speed/steam consumption, boiler pressure, condenser, cooling-water flow, and instrumentation).

A second commercial reference, the ESSOM TH120 Mini Steam Power Plant, explicitly includes a **mechanical brake dynamometer with spring balance and weights**. Its published specification reports approximately **7 W mechanical output**, approximately **2 W electrical output**, maximum engine speed around **2000 rpm**, and a maximum boiler working pressure of **5 kg/cm²**; it also lists torque measurement by spring balance/weights and engine-speed measurement. This is a particularly relevant architecture reference because the brake dynamometer can be retained while omitting the generator from the project. However, 7 W at 2000 rpm corresponds to only about **0.033 N·m** shaft torque, so a low-range calibrated torque/load sensor and carefully selected lever arm are essential. A conventional high-range torque sensor may have inadequate resolution. If this output is too small for the researcher's intended machine, the expander power/load requirement must be increased before selecting the boiler.

Source: ESSOM, *TH 120 Mini Steam Power Plant*, https://essom.com/author/admin01/page/9/ (technical data at lines 117–141 of the product page).

## 7A. Philippine measurement-standard references (adaptation only)

Two Philippine National Standards provide useful local benchmarks for torque/speed measurement practice, but neither is directly normative for a steam expander:

- **PNS/BAFS PABES 302:2020**, four-wheel tractor methods of test, requires measuring instruments to be checked/calibrated by the official testing agency and lists a Prony brake as one dynamometer option. Its accuracy table gives 1% of measured value for rotational speed and torque, and 1 °C for temperature. It also requires stable test conditions, repeated readings, and reporting of deviations. Its scope is tractor PTO performance, not a steam engine. Source: https://amtec.uplb.edu.ph/wp-content/uploads/2021/01/BPS-End_FWT_MoT.pdf
- **PNS/BAFS 397:2024**, internal-combustion engine methods of test, specifies calibrated dynamometer-based engine testing and includes instrument accuracy requirements such as torque ±1% and speed ±0.5% of measured value. Its scope is internal-combustion engines, not a steam expander. Source: https://amtec.uplb.edu.ph/wp-content/uploads/2025/01/PNS-BAFS-397-2024-Internal-Combustion-Engine-%E2%80%94-Methods-of-Test.pdf

**Provisional measurement target:** use these standards as a local engineering benchmark when setting measurement-system requirements, not as a claim of formal compliance. Target torque measurement uncertainty at or below ±1% and speed at or below ±1% if achievable with the selected brake/load cell and speed sensor; document calibration traceability, resolution, linearity, hysteresis, repeatability, alignment, zero drift, and combined uncertainty. If this target is not achievable at the low torque/speed range of the selected expander, quantify the actual uncertainty and revise the experimental design rather than claiming compliance.

## 8. Safety and regulatory hold points

- The boiler/steam vessel and all pressurized lines, valves, fittings, and instruments require a qualified design/code determination and the applicable DOLE/PME review before fabrication or operation.
- Select pressure and temperature from the expander's verified operating envelope and a professionally reviewed boiler design. No numerical operating pressure is assumed in this plan.
- Provide independent overpressure protection, pressure indication, low-water protection, safe feedwater control, flame supervision, emergency fuel shutoff, and documented shutdown procedure. Provide independent preheater overtemperature protection and a fail-safe fuel shutoff; do not rely on the controller setpoint alone.
- Guard the shaft, coupling, flywheel, brake, and all rotating parts. Provide overspeed protection and a containment plan for rotor/flywheel failure.
- Manage brake heat and any cooling-water circuit; protect against hot condensate and live-steam discharge.
- No pressure-vessel fabrication, pressure test, or firing test before the regulatory and professional hold points are cleared.

## 9. Acceptance criteria before the manuscript is revised

1. Expander type and actual candidate unit are selected and its pressure/temperature/speed envelope is documented.
2. A mechanically controllable shaft load is selected and its torque/speed measurement ranges are suitable.
3. Torque and speed instruments have a traceable calibration/verification method and an uncertainty budget.
4. The same defined shaft-load condition can be reproduced across WCO-temperature treatments.
5. The system boundary includes every external auxiliary load and the steam/condensate mass balance is defensible.
6. The revised research gap survives comparison with Saputra (2015), the WCO boiler/power-generation patent records, and Indonesian mini-PLTU/steam-engine projects.
7. PME/DOLE and adviser/statistician review gates are documented.

Until these criteria are met, this file is a candidate plan—not a final apparatus specification or evidence of validated shaft-power capability.
