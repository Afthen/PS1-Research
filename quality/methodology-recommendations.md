# Methodology hardening recommendations

**Status:** Candidate methods only. These recommendations are not approved design specifications. The researcher has selected measured mechanical shaft power as the useful output and excluded an electrical generator; see `engineering/shaft-power-measurement-plan.md`. Confirm feasibility, standards applicability, and safety with the adviser, laboratory, DOLE Regional Office, and a licensed Professional Mechanical Engineer (PME) before incorporating them into the formal methodology.

## 1. Fuel mass-flow control

Burner-inlet WCO temperature is the sole independent variable. Fuel **mass-flow rate** must therefore remain at a defined target across all temperature treatments. Measuring total fuel consumed after a run does not prove that flow was controlled during the run.

A practical candidate for a small prototype is a WCO-compatible positive-displacement metering pump with variable-speed drive, a reservoir mounted on a calibrated load cell, and PLC/PID feedback based on the rate of reservoir mass loss. This remains a candidate architecture, not a selected pump/controller specification. Mount the weigh tank on an isolated frame with thermal standoff and flexible, low-force hose connections so piping, vibration, and heat do not shunt load-cell force. Avoid a return/bypass line to the weighed reservoir during measurement; if unavoidable, measure and account for return flow because reservoir mass loss would otherwise overstate burner delivery. Estimate mass-flow rate from a filtered slope of the recorded mass-versus-time signal over a predeclared moving window; do not drive the PID from a noisy instantaneous derivative. Log raw mass, timestamps, filtered mass-flow estimate, setpoint, and pump command. Independently verify average mass flow gravimetrically at or as close as safely practicable to the burner inlet over each steady-state interval using a separate calibrated balance/catch method. Calibrate the pump/controller at the actual treatment temperatures and operating pressures because viscosity and volumetric efficiency change with conditions.

A Coriolis mass-flow meter is a more direct option if available and suitable for the flow, viscosity, temperature, and pressure, but cost may make it impractical. Do not substitute timed solenoid pulsing for continuous mass-flow control without validating its time-averaged delivery and combustion stability. Asmoro et al. (2025) used timed solenoid dosing; that is a comparator, not proof of constant flow.

Set the allowable mass-flow deviation before testing, based on instrument uncertainty and the smallest practically meaningful treatment effect.

## 2. Steam mass flow and thermodynamic state

### Candidate steam-quality measurement: combined separating and throttling calorimeter

A pressure-temperature pair identifies the steam state only when the state is single-phase or superheated. In the two-phase region, pressure and temperature are linked by saturation and do not identify dryness fraction. Do not assume dry saturated steam.

If wet steam is possible, the candidate method is a representative steam sample through a **separating calorimeter followed by a throttling calorimeter**:

1. Extract a representative sample through a properly designed sampling probe at or immediately upstream of the steam-expander inlet, downstream of any pressure-reducing/control component that could change the state. The sampling plane must represent the steam entering the expander; document its location and any intervening heat loss or pressure drop. The sample branch, valves, fittings, separator, throttle, pressure instruments, and drains must be rated for the maximum design pressure and temperature, and reviewed by the responsible PME. Insulate the sample path to limit heat loss.
2. The separator removes a portion of entrained liquid. Collect and weigh the separated liquid mass, $m_l$.
3. Pass the remaining sample through an insulated throttling restriction. Measure absolute pressure immediately upstream of the throttle, $p_s$, and downstream pressure and temperature, $p_t$ and $T_t$. The throttling process is treated as approximately isenthalpic only when heat/work and kinetic/potential-energy changes are negligible.
4. Confirm that the downstream state is measurably superheated. A technical ENEA report recommends at least 5 °C superheat for confidence in a throttling-calorimeter reading; the project's acceptance margin must be set from the actual sensor uncertainty and operating range. If the downstream sample remains saturated or wet, its enthalpy is not identifiable from pressure and temperature and the throttling result is invalid.
5. Obtain $h(p_t,T_t)$, $h_f(p_s)$, and $h_{fg}(p_s)$ from IAPWS-IF97. The quality of the partially dried stream is:
   \\[x_t = \\frac{h(p_t,T_t)-h_f(p_s)}{h_{fg}(p_s)}\\]
6. Condense and weigh the vapor stream leaving the separator, $m_v$. Reconstruct the quality of the original sample:
   \\[x_{main}=\\frac{m_v}{m_v+m_l}x_t\\]
7. Repeat representative samples and include separator carryover, sample representativeness, heat loss, mass measurement, pressure, temperature, and steam-property uncertainty in the quality uncertainty budget.

For all steam-property lookups using IAPWS-IF97, use absolute pressure. If a field instrument reports gauge pressure, record local atmospheric pressure simultaneously and convert with $p_{abs}=p_g+p_{atm}$. A condenser may operate below atmospheric pressure; use an absolute-pressure or suitably ranged vacuum transducer for that condition rather than a positive-only gauge instrument. Keep this thermodynamic measurement channel distinct from independent boiler-safety pressure indication and overpressure protection.

A throttling calorimeter alone is acceptable only if the outlet is demonstrably superheated. A separating calorimeter alone can be biased by incomplete droplet separation. If the combined arrangement is impractical or cannot meet its uncertainty requirement, select another validated calorimetric method or redesign the steam outlet to a verified superheated state. Do not infer quality from boiler pressure alone. This candidate method is based on the ENEA technical report's discussion of separating, throttling, and combined calorimeters (Rozzia et al., 2011, pp. 89–93).


Steam mass flow used in the expander energy balance must represent flow entering the expander. Prefer a calibrated steam meter at or immediately upstream of the expander inlet; if another measurement plane or condensate collection after the expander is used, validate a mass balance that reconciles the measured quantity to expander-inlet flow, including intervening drains, vents, leakage, and inventory changes. Demonstrate complete condensate capture and quantify losses/collection delay. If a calorimeter sample branch is installed, place the main-flow meter downstream of the sample takeoff or measure and subtract the sample mass over the same interval; do not assume the diverted sample flow is negligible.

The useful steam-energy rate is:

```
Q̇_s = ṁ_s (h_s − h_fw)
```

Use steam mass flow in kg/s and enthalpy in kJ/kg to obtain kW. If mass flow is in kg/h, divide the resulting kJ/h by 3600 to obtain kW.

The steam enthalpy must correspond to the measured state:

- For verified superheated steam, use measured pressure and temperature with IAPWS-IF97.
- For saturated wet steam, pressure and temperature alone do not determine quality. Use a suitable validated calorimeter (for example, a separating/throttling arrangement where appropriate to expected quality and pressure) or another accepted steam-quality method.
- If quality or superheat cannot be established, do not calculate a steam-energy numerator or claim boiler/expander subsystem efficiency from pressure and temperature alone. The secondary research response—steady-state system-input-to-shaft efficiency—remains calculable from measured brake power, the mass-consumption rate and as-fired LHV/NCV of every fuel active during the window, every active external auxiliary electrical input, and any external thermal-energy input crossing the boundary; steam-side efficiency is a separate optional secondary result.

Choose the calorimeter only after the target pressure and expected steam condition are defined.

## 3. Steady-state system energy boundary

The primary system boundary is now system-input-to-shaft:

```
η_input-to-shaft = P_brake / [Σ_j(ṁ_f,j LHV_j) + Σ_k P_aux,k + Q̇_ext] × 100%
```

where `j` indexes every fuel consumed during the steady-state window (WCO and any pilot/co-fuel), and `k` indexes every external electrical auxiliary operating during that same window. Quantify external thermal input as net energy transferred across the system boundary, not from supply temperature or equipment rating alone. For feedwater heated by an external thermal utility, use a calibrated heat meter or calculate heat delivered from measured feedwater mass flow and the enthalpy rise across the external heater, using synchronized pressure/temperature and the feedwater state immediately before heating. For an indirect steam/thermal-utility heater, the utility-side enthalpy drop may instead be used, including measured return/condensate state. Use only one side of a given transfer; do not add both the receiving-stream enthalpy rise and the utility-side enthalpy drop. If an external heater is electrically powered and its measured real electrical consumption is already included in the external auxiliary-power sum, count that electrical input once and do not also add the same heater's process-side heat duty to `Q̇_ext`. For auxiliary steam injected directly into the process, measure incoming mass flow and thermodynamic state and include its mass and enthalpy consistently in the same boundary balance relative to a declared reference state; do not count the same stream again as a separate heat rate. Synchronize the input measurement with brake power, fuel flow, and auxiliary power. If the net thermal input cannot be quantified by a suitable heat meter or measured flow/state data, do not use that configuration when reporting total-input-to-shaft efficiency. `Q̇_ext` is the measured external thermal-energy input rate crossing the boundary and is zero when no external heat is supplied. If it is nonzero, label the outcome total-input-to-shaft efficiency; when it is zero, the metric reduces to the defined fuel-to-shaft efficiency. Measure `P_brake` and each `P_aux,k` in kW; use each fuel's mass rate in kg/s and its as-fired LHV/NCV in kJ/kg so every denominator term is kW. All terms must use the same synchronized integration window. When external thermal input is zero and WCO is the sole steady-state fuel, the denominator reduces to `ṁ_WCO LHV_WCO + ΣP_aux` and the result may be labelled WCO-to-shaft efficiency. If another fuel continues, include its energy rate and use mixed-fuel fuel-to-shaft terminology. If external thermal input is nonzero, include it in the denominator and label the result total-input-to-shaft efficiency regardless of the fuel mix. Use a measured or traceably cited as-fired LHV/NCV for each co-fuel; do not insert an unreferenced assumed value. Steam-energy rate may be reported as a supporting boiler/expander input only when steam flow and thermodynamic state are measured defensibly. Do not call the steam enthalpy rate the final useful output.

Include all external electrical loads inside the declared boundary: WCO preheater (if electrically heated), fuel pump, combustion-air blower, feedwater pump, ignition, PLC, and material-control electronics. Measure real power during each steady-state trial; do not substitute nameplate ratings or infer AC power from current alone without accounting for power factor and waveform. **Recommended default (pending researcher/adviser confirmation):** retain steady-state system-input-to-shaft efficiency as the secondary research response and primary system-efficiency measure. Calculate brake power, every fuel chemical-energy rate, measured auxiliary electrical power, and any externally supplied thermal-energy input over the same synchronized interval. Distinguish electrical heating from external thermal supply: an electrically powered feedwater/WCO heater contributes its measured real electrical power to `ΣP_aux`; do not also count the same heater's delivered heat duty as `Q̇_ext`. For an indirect steam/thermal-utility heater, quantify net external heat from one side only (receiving-stream enthalpy rise or utility-side enthalpy drop including return/condensate state). Directly injected auxiliary steam requires measured mass flow/state and a declared reference state in the mass/energy balance. If `Q̇_ext>0`, report total-input-to-shaft efficiency regardless of fuel mix. If `Q̇_ext=0`, report WCO-to-shaft only when WCO is the sole steady-state fuel; if pilot/co-fuel continues, include its measured energy rate and report mixed-fuel fuel-to-shaft efficiency. The preferred calculation window begins only after startup/pilot fuel is shut off and a predeclared WCO-only steady state is reached. Record startup/pilot fuel and startup-only electrical energy separately per run; exclude those startup-only inputs from the steady-state denominator only when they have ended before the window. Include any fuel or electrical load that continues during steady state. A start-to-stop cycle metric must integrate all fuel, auxiliary electrical energy, and external thermal energy from startup through shutdown, and is valid only when all such inputs are measured over that same complete interval. Do not call the steady-state metric whole-cycle or unqualified “overall” efficiency. This recommendation is not an approved researcher decision; confirm the actual ignition/startup procedure and terminology with the adviser before freezing the manuscript.

Draw a system-boundary diagram and identify all energy inputs, useful outputs, losses, blowdown, and accumulation. Include external thermal energy crossing the boundary as well as fuel and electrical inputs. If an external thermal utility heats feedwater, auxiliary steam is injected, or another thermal stream crosses the boundary, measure its mass flow and thermodynamic state or use a suitable heat meter. An electrically powered heater inside the boundary is represented by measured real electrical power in `ΣP_aux` only; do not add its delivered heat duty to `Q̇_ext`. Determine the net heat crossing the boundary from the receiving-stream enthalpy rise or the utility-side enthalpy drop, using measured inlet and return conditions; use only one side of the same heat transfer to avoid double-counting; for an electrically powered heater already represented by measured real power in `ΣP_aux`, do not also add the same heater's delivered heat duty; add a separately measured external thermal input to the denominator and label the metric total-input-to-shaft efficiency. Do not call it fuel-to-shaft efficiency if external heat is unmeasured or omitted. If no external thermal input is used, state that explicitly. Define steady-state acceptance so transient heat stored in the boiler and metalwork is not misreported as steady output. Do not double-count recovered exhaust heat as an external input. If a pneumatic/air-assisted atomizer is selected, distinguish its atomizing-air stream from combustion air, hold and record its pressure/flow, and include compressor/booster or allocated facility-air energy in the boundary; if facility air is used, obtain a metered or validated compressor-energy allocation for the delivered volume. Likewise, include the measured real power of any separate induced-draft/exhaust fan or powered furnace-draft control in the auxiliary boundary; do not count a combustion-air blower twice if it also provides the draft function.

Asmoro et al. (2025) is a useful comparator: it reports WCO-stove electrical consumption separately from its fuel-only thermal-efficiency calculation. The proposed study's distinction must be a clearly defined net system boundary, not merely collecting an electrical-power reading.

**M-145 fuel-state/measurement-plane control:** Keep WCO mass flow and as-fired NCV/LHV on the same stream and measurement plane. The paired-moisture pilot check and fallback measurement rule are specified in the fuel-energy-basis section below; this is a quality-control check, not a second independent variable.

## 4. WCO characterization: candidate tests and applicability

Use one traceable WCO source and characterize the actual batch used. Candidate tests:

| Property | Candidate method | Applicability caution |
|---|---|---|
| Density / relative density | ISO 6883 or AOCS Cc 10c-95 | Measure at a stated reference temperature; if volumetric pumping is used, characterize density over the operating temperature range. |
| Viscosity/rheology | Use temperature-controlled rotational viscometry/rheometry to measure apparent dynamic viscosity versus shear rate at each selected temperature, with a WCO-suitable geometry/spindle and increasing/decreasing multi-speed sweeps | This is the researcher-selected engineering method. Choose shear-rate coverage from the eventual pump, lines, filter, and atomizer; report geometry, rpm/shear rate, temperature, sample conditioning, repeatability, and calibration. Do not treat one rpm as a material constant. D445/Cannon-Fenske is not the selected default; the published ITDI Brookfield fee with D2564/1084 is not accepted as a validated WCO protocol. Obtain an itemized laboratory method/quote under issue #15. |
| Moisture | AOCS Ca 2e-84 Karl Fischer method, if sample-compatible | Designed for fats and oils; alkaline compounds/peroxides can cause secondary reactions and high results. |
| Insoluble impurities | ISO 663, IUPAC 2.604, or AOCS Ca 3a-46, as accepted by the laboratory | Define separation/filtration, sample conditioning, and reporting basis. |
| Acid value / free fatty acids | AOCS Cd 3d-63 or ISO 660 | Useful for describing degradation and batch condition. |
| Gross heating value (HHV) | Calibrated oxygen-bomb calorimetry using a laboratory-validated method for fats/oils | ASTM D240 is scoped to liquid hydrocarbon fuels, not raw WCO. Do not claim direct applicability without laboratory justification. |
| Lower heating value (LHV) | Calculate from HHV using measured hydrogen content and moisture, with stated basis and equation | Do not label bomb-calorimeter HHV as LHV. If hydrogen content is not measured, justify the LHV estimate and its uncertainty. |
| Flash point | Closed-cup method accepted by the testing laboratory for fats/oils, with documented range and precision | ASTM D93's stated scope covers petroleum products and biodiesel; its precision is not established above 250 °C. Select a suitable method with the laboratory. |

Codex methods for vegetable oils identify ISO 663 for insoluble impurities and ISO 6883/AOCS methods for density. AOCS Ca 2e-84 is a Karl Fischer moisture method for fats and oils; AOCS Cd 3d-63 applies to acid value in fats and oils.

Standardize collection, homogenization, storage, filtration, and conditioning. If WCO is filtered before firing, characterize the batch before and after filtration and define the filter specification. Record source, collection date, batch identifier, and handling history.

### Controlled pre-processing train for direct combustion

Use one reproducible preparation sequence for the entire experimental batch: (1) quiescent settling/gravity separation of free water and dense residues; (2) decant the clarified oil phase; (3) coarse filtration to remove food particles; (4) fine filtration with a pore rating selected from the actual pump/nozzle passage and supplier requirements; (5) controlled dehydration with safe vapor handling (vacuum dehydration may be considered if justified); (6) homogenize and store in a sealed, compatible container. Record the mass at each stage and the final conditioned-fuel yield. Measure moisture and insoluble solids before and after preparation to demonstrate what was removed.

Apply this same procedure to the entire batch before dividing it among T1–T3. Do not vary filter grade, settling time, washing, adsorbent, drying temperature, or other conditioning steps between treatments. These are controlled feedstock-preparation conditions, not additional experimental factors.

Full distillation, deacidification, bleaching, solvent extraction, and biodiesel conversion are not default steps for this direct-combustion study. Distillation may be relevant to specific refining/dewatering routes, but its need must be tied to a measured contaminant or a defined process objective; otherwise it adds energy demand, apparatus, hazards, and possible thermal alteration without a demonstrated benefit. Distinguish simple water removal (including controlled vacuum dehydration) from fractionating/distilling the oil itself. Do not wash the oil unless soluble salts/contaminants are identified and the added water can subsequently be removed and verified.

## 5. Temperature-treatment selection

Do not copy the 350–390 °C settings used in Wirawan et al. (2017). That paper cites a flash-point value below its preheater test range, and that value is not a characterization of the present WCO batch. Thillen's patent also discloses a 120–160 °C liquid-fuel preheater for atomization; this is a design disclosure, not a verified safe or optimal treatment range for the present WCO, atomizer, or apparatus.

Select T1–T3 only after measuring apparent dynamic-viscosity flow curves as a function of shear rate and temperature, characterizing moisture/solids/acid value/HHV-LHV/flash point, confirming the safe operating envelope with a licensed PME, and checking that the preheater, pump, seals, hoses, nozzle, sensors, and pressure equipment are rated for the conditions. Ensure adjacent treatment levels are separated sufficiently relative to the combined uncertainty of atomizer-inlet temperature measurement and achievable control variation; if these are comparable to the level spacing, widen the levels or improve measurement/control before definitive trials. When applying the manuscript's band-separation rule, do not double-count repeatability or within-window control variation in both the empirical 95% within-level band and the expanded uncertainty of the difference; include only uncertainty components not already represented in the bands. Select the temperature sensor for suitable range, resolution, calibration, and response. Run preliminary tests to establish stable combustion and temperature control.

Flash point alone is not a complete safety limit. Assess hot surfaces, vapor spaces, atomized droplets, leakage, ignition sources, and pressure. Set an engineering safety margin and stop conditions before assigning treatment levels.

## 6. Experimental design, engineering calculations, and data analysis

Both research responses are **computed engineering quantities**, not quantities to be estimated by ANOVA:

Before calculating specific WCO consumption, express fuel mass rate in kg/h and brake power in kW to obtain kg/kWh; if the measured mass rate is kg/s, multiply by 3600 before dividing by kW.

1. For every synchronized torque/speed sample, calculate brake power using \(P_b(t)=2\pi N(t)T(t)/60\) when \(N\) is rpm. If speed is recorded in revolutions per second, omit the division by 60. Average the instantaneous power samples over the predeclared steady-state window; do not multiply separately averaged torque and speed when both fluctuate.
2. For each independent run, calculate steady-state system-input-to-shaft efficiency from measured brake power, the measured mass-consumption rate and as-fired LHV/NCV of every fuel active during the window, measured auxiliary electrical power for every active load inside the boundary, and any external thermal-energy input.
3. Propagate calibration, resolution, repeatability, and other instrument uncertainties through the power and efficiency calculations. Keep measurement uncertainty separate from run-to-run repeatability.

**Experimental design controls**

- Use one characterized WCO batch and the same preparation procedure for all treatments. Allocate sealed, labelled aliquots to independent runs where practical and avoid repeatedly heating/cooling the same oil between treatments. If reuse is unavoidable, record and balance the number of heat/cool cycles and cumulative residence time at each treatment temperature; include aliquot ID and thermal history in the raw data.
- Control or independently measure WCO mass flow; fixed volumetric flow is not sufficient when temperature changes density and viscosity.
- Hold the expander, the same predeclared brake-load sequence and control/stabilization rule, boiler/feedwater conditions, combustion-air supply, furnace draft/combustion-chamber pressure if draft-controlled, expander exhaust/backpressure, and auxiliary equipment consistent across treatments, or measure and account for deviations. If an air-assisted atomizer is selected, hold atomizing-air pressure/flow constant and record it separately from combustion air. If a condenser is used, hold and record exhaust/condensing pressure and cooling-water inlet temperature/flow; if atmospheric exhaust is used, document the fixed discharge arrangement. The repeated load sequence identifies the highest valid sustained power among tested points; it is not a second independent factor or a complete engine map.
- Randomize treatment order where practical. If day, startup, or batch effects are material, block the sequence and report the block.
- Define quantitative steady-state acceptance criteria and failed-run rules before data collection. Identify the monitored channels, stabilization/dwell windows, allowable within-window variation and trend limits, and out-of-tolerance handling. Set limits from pilot repeatability, instrument uncertainty, system response, and the approved operating envelope; use the same rules across treatments and load points. Define independent runs separately from repeated sensor readings.
- An independent run is a separate startup–steady-state–shutdown cycle after the apparatus returns to its documented starting condition. Repeated sensor readings within one run improve the run average but do not increase the independent sample count.

**Primary reporting**

- Preserve and report each independent run's calculated brake power and system-input-to-shaft efficiency, using WCO-to-shaft/mixed-fuel fuel-to-shaft labels only when external thermal input is zero and total-input-to-shaft when it is nonzero.
- Summarize repeated runs using transparent descriptive statistics (e.g., mean, standard deviation, range, and confidence interval where justified) alongside the propagated measurement-uncertainty interval.
- Plot each outcome against the **actual measured WCO temperature immediately upstream of the atomizer**, not only the controller setpoint.
- Report absolute differences and percentage changes between temperature treatments, with uncertainty. Show individual run points rather than only bars.
- Keep steam-flow, steam-state, combustion-stability, and auxiliary-power measurements as supporting evidence. Do not use steam enthalpy-drop calculations as a substitute for measured shaft power.

**Inferential statistics are conditional, not mandatory.** A formal test is useful only if the final research question requires a population-level inference (for example, whether treatment means differ beyond observed run-to-run variability), the experiment has enough genuinely independent runs, and the assumptions can be defended. If that need is established after the pilot and design review, select the method to fit the design: a model using actual measured temperature may be more informative than treating ordered temperature levels as unrelated categories; a group-comparison test may be appropriate for a fixed three-level design. Do not select ANOVA, regression, or a non-parametric test by habit.

Do not prescribe a generic power-analysis table or a fixed replicate count before pilot variance, a practically meaningful difference, the actual treatment levels, and the final resource envelope are known. If inferential analysis is required, justify its model and sample size from the actual design and pilot data, and confirm that the resulting runs fit the budget and facility limits. If the achievable run count is small, frame the work as an engineering characterization/exploratory experiment, emphasize computed values, effect estimates, uncertainty, and limitations, and do not use a nonsignificant p-value as evidence that no effect exists.

## 7. Measurement uncertainty

Prepare an uncertainty budget for WCO mass flow, steam/condensate mass flow, fuel inlet temperature, feedwater temperature, steam pressure and temperature, steam quality/superheat, auxiliary electrical power, HHV/LHV, steam enthalpy rise, and calculated system efficiency.

Include calibration traceability, instrument resolution, repeatability, drift, and uncertainty propagation. State the uncertainty method and report no more precision than the uncertainty supports.

## 8. Regulatory and professional gates

- Confirm the apparatus classification and permit pathway with the DOLE Regional Office under Rule 1160 before design finalization or fabrication.
- Confirm current code editions, inspection, and test requirements with DOLE and a licensed PME.
- Engage a licensed PME to take the responsible charge required by RA 8495 for mechanical designs/plans and provide the required professional review/signature/seal.
- No improvised pressure vessel, informal leak test, or academic approval alone substitutes for applicable engineering and regulatory requirements.

## 9. Decisions required before the methods can be frozen

1. Confirm facility and WCO supplier.
2. Confirm boiler operating pressure and target steam condition (saturated or superheated).
3. Confirm steam mass-flow method and steam-quality/enthalpy method.
4. Select a feasible continuous mass-flow control architecture.
5. Confirm laboratory access for WCO characterization.
6. Confirm the PME and DOLE regulatory route.
7. Use pilot variance to determine replicate count and test order.

## 10. Method-source links and scope checks

- [ASTM D445-26](https://store.astm.org/d0445-26.html): kinematic viscosity of transparent/opaque **liquid petroleum products**; the method notes Newtonian-flow behavior. Confirm laboratory suitability before applying it to raw WCO.
- [ASTM D240-25](https://store.astm.org/standards/d240): bomb-calorimeter heat of combustion for **liquid hydrocarbon fuels**. It is not a blanket authorization to call the result a standardized raw-WCO LHV test.
- [ASTM D93-26](https://store.astm.org/standards/d93): Pensky-Martens closed-cup flash point for petroleum products and biodiesel; the standard notes that precision is not established above 250 °C. Confirm applicability to the actual WCO matrix with the testing laboratory.
- [AOCS Ca 2e-84](https://myaccount.aocs.org/PersonifyEbusiness/Store/Product-Details?productId=111476): Karl Fischer moisture method for fats and oils; sample compatibility matters where alkaline compounds or peroxides are present.
- [AOCS Cd 3d-63](https://myaccount.aocs.org/PersonifyEbusiness/Store/Product-Details?productId=111545): acid value method for crude/refined animal and vegetable fats and oils.
- [Codex methods for vegetable oils](https://www.fao.org/4/y2774e/y2774e04.htm): identifies ISO 663 for insoluble impurities and ISO 6883 / AOCS methods for density.

These links support the stated method scopes. They do not replace the testing laboratory's confirmation that a particular method is valid for the actual waste-oil matrix and measurement range.


The uncertainty framework is [JCGM 100:2008](https://doi.org/10.59161/JCGM100-2008E) and its [2026 amendment on nonlinearity in measurement models](https://doi.org/10.59161/PPDI3267), both published by the BIPM/JCGM. The framework does not replace an instrument-specific uncertainty budget. Assess whether first-order linearization is adequate for each measurement model, especially the system-input-to-shaft efficiency ratio and heating-value basis conversions. If nonlinearity is significant, use Monte Carlo propagation as identified by the amendment or include the required higher-order Taylor terms; do not assume first-order propagation is sufficient.

## 10A. Trial independence and water mass balance

Define an independent trial as a separate startup–steady-state–shutdown cycle after the apparatus returns to a documented starting condition (boiler water inventory, thermal condition, fuel-line state, and control settings). Randomize treatment order. If test day, batch, or startup sequence creates systematic variation, use blocking or an appropriate mixed model rather than assuming all observations are independent.

For each run, close the water/steam mass balance:

```
m_feedwater = m_condensate/steam + m_blowdown + m_vented/leaked + Δm_boiler_inventory
```

This is a measurement check, not a claim that every term is useful output. Blowdown, venting, leakage, and inventory changes must be measured or bounded. Condensate mass equals generated steam mass only when capture and condensation are demonstrably complete and other water exits are accounted for.


## Regulatory clearance gate — pressurized steam vessel

The proposed system's intended closed-vessel generation of steam above atmospheric pressure by combustion appears to meet the definition of a steam boiler in DOLE Rule 1161(1). Rule 1162(1) states that no boiler may be installed or operated without a permit; Rule 1162(3) sets an application route for locally fabricated boilers, and Rule 1162.01 adopts the latest revision of the listed construction/inspection standards, including ASME BPVC. Rule 1162.02 inspection/testing provisions were amended by DOLE Department Order No. 74-05. The exact category and approval route for the student prototype remain for DOLE and a licensed PME to determine. The final instrument/control list must include pressure-rated boiler water-level indication and an independent low-water cutoff that fails safe to shut off fuel; a feedwater pump or PLC control loop alone is not a substitute. It must also include an independent high-pressure limit/shutdown device separate from the normal operating pressure controller and relief valve; the trip setting, reset, and test procedure must be set by the approved boiler design, applicable code, and licensed PME.

**Mandatory hold point:** Before fabricating or operating any pressure-containing steam vessel, obtain written guidance from the DOLE Regional Office and professional determination of the applicable code, design category, permit, inspection, and test requirements. Do not presume an exemption based on small scale, low pressure, or academic use. A homemade pressure vessel or a successful informal leak test is not an acceptable substitute for regulatory clearance and code-compliant engineering review. The PME/manufacturer must also review the routing and sizing of safety-valve discharge, expander exhaust, blowdown, and vents so hot steam/condensate is discharged away from personnel, discharge paths remain unobstructed, and relief devices are not exposed to unacceptable backpressure.


## Steam quality and LHV measurement requirements

- Pressure and temperature at saturation do not determine wet-steam quality. The protocol must use a suitable calorimeter or validated mass/energy method if wet steam is possible; do not assume dryness fraction $x=1$.
- If the facility cannot determine steam quality, the researchers must revise the measurement/energy-balance method or explicitly limit the efficiency claim.
- Deriving LHV from HHV requires measured elemental hydrogen content and moisture on a consistent basis. Add CHNS/O analysis (or another validated hydrogen-content method) to feedstock characterization; do not calculate LHV from an assumed literature hydrogen fraction.
- **Candidate transparent conversion (not a raw-WCO test standard):** UK CHPQA Guidance Note 29 v3 (2026), GN29.12, gives the following gross-to-net conversion for alternative solid and liquid fuels, with all heating values in MJ/kg and hydrogen/moisture in mass percent:

  ```text
  NCV_dry = GCV_dry - (2.442 × 8.936 × H_dry) / 100
  NCV_ar  = NCV_dry × (100 - m_ar) / 100 - 2.442 × m_ar / 100
  GCV_dry = GCV_ar × 100 / (100 - m_ar)   [only if the laboratory reports GCV as-received]
  ```

  Here `H_dry` is measured hydrogen mass percent on a dry basis, `m_ar` is measured moisture mass percent as received, 2.442 MJ/kg is water's latent heat of vaporization at 25 °C, and 8.936 kg water/kg hydrogen is the stoichiometric water formed from hydrogen combustion. If the laboratory reports a dry-ash-free (daf) value rather than a dry-basis value, convert it to a dry basis using measured dry-basis ash: `NCV_dry = NCV_daf × (100 − Ash_dry)/100` and `H_dry = H_daf × (100 − Ash_dry)/100`; do not use daf values directly as MJ/kg of as-fired fuel. If hydrogen is reported as-received, convert it using `H_dry = H_ar × 100/(100 − m_ar)`. If the laboratory reports dry-basis GCV and hydrogen including ash, no additional ash correction is needed. GN29.13 uses as-fired GCV for CHPQA's own energy-input accounting; this project is proposing as-fired NCV/LHV for its stated system-input-to-shaft efficiency convention and must not claim CHPQA compliance or interchange GCV and NCV. Use the equation only after the laboratory confirms the calorimetry result's basis and that the sampling/conditioning and hydrogen/moisture methods are suitable for the actual conditioned WCO. Do not apply the as-received correction twice. The target result for the efficiency denominator is `NCV_ar` for the conditioned WCO as fired. Propagate uncertainty from GCV, hydrogen, moisture, and ash if a daf-to-dry conversion is required. During pilot operation, compare moisture in the conditioned reservoir fuel with a representative, safely collected atomizer-inlet sample at each treatment temperature. The WCO mass-flow rate and NCV/LHV used together must refer to the same fuel condition and measurement plane. Reservoir mass loss may represent atomizer-inlet flow only if the paired moisture check and downstream gravimetric verification show equivalence within measurement uncertainty; otherwise use a matched atomizer-inlet sample and post-preheater mass flow or a reconciled mass balance. Do not pair reservoir mass loss with an unmatched LHV basis. Count electrical preheater input once in auxiliary power. Source: https://assets.publishing.service.gov.uk/media/699f53dd6457311dafbbcd17/chpqa-guidance-note-29-alternative-fuels-energy-inputs.pdf (GN29.1–GN29.2, GN29.7–GN29.12, pp. 1–4).


## Flash-point interpretation and preheat limit

Flash point is a flammability indicator under a specified test method; it is not by itself a safe maximum WCO operating temperature. Set the three burner-inlet treatment temperatures only after the feedstock's closed-cup flash point, vapor-generation risk, hot-surface/ignition exposure, oxygen ingress, pressure, pump/seal/line material compatibility, and the qualified PME/process-safety review have been considered. Do not define the maximum setpoint as simply “below flash point.”


## 11. Shaft-power measurement for the revised mechanical end-use

The researcher has selected mechanical shaft output under an applied load as the useful end-use and excluded a generator. The candidate architecture and measurement equations are maintained in `engineering/shaft-power-measurement-plan.md`.

Measure torque directly with a calibrated in-line torque transducer, or measure the reaction force of a brake/dynamometer using a calibrated load cell and a known perpendicular arm length:

```
T = F r_perp
P_brake = 2*pi*N*T/60
```

where (F) is reaction force, (r_perp) is the effective moment arm, (N) is shaft speed in rpm, and (T) is torque in N·m. Apply the same predeclared sequence of brake-load points at every WCO-temperature treatment, with the same control and stabilization rules. The sequence is used to identify the highest valid sustained brake-power point among those tested; it is not a second independent factor and does not claim a complete engine performance map. Define dwell, acceptance, and stop criteria before testing. Size the torque transducer or reaction-arm load cell from the expected torque range, not from generic laboratory availability. Commercial teaching engines are only about 5–7 W at roughly 1200–2000 rpm (approximately 0.03–0.04 N·m); at a 50 mm reaction arm this produces only about 0.5–0.8 N. A standard 50–100 N load cell may therefore be too coarse. Verify range, resolution, accuracy, creep, temperature sensitivity, calibration, and overload margin against the actual expander output.

Steady-state system-input-to-shaft efficiency is:

```
eta_input-to-shaft = P_brake / (sum_j(m_dot_f,j * LHV_j) + sum_k(P_aux,k) + Q_dot_ext) * 100%
```

Include every fuel consumed, every active external auxiliary electrical load, and any external thermal-energy input crossing the boundary during the same synchronized steady-state window. When external thermal input is zero, label the result WCO-to-shaft only if WCO is the sole steady-state fuel; otherwise include all co-fuel energy and use mixed-fuel fuel-to-shaft terminology. When external thermal input is nonzero, use total-input-to-shaft terminology regardless of the fuel mix.

The external auxiliary boundary must include the preheater, blower, fuel/feedwater pumps, ignition, controls, any cooling-water pump or condenser fan used by the selected arrangement, and every other included process load. If any process auxiliary is mechanically driven by the expander shaft, define the measurement plane so the brake measures net useful shaft output downstream of that takeoff, or measure and subtract the mechanical auxiliary demand from gross shaft power. Steam enthalpy flow is a supporting intermediate-energy measurement, not the final useful output. A separate expander efficiency must not be claimed unless steam mass flow, inlet/exhaust state, and mass/energy boundary are all measured defensibly. Weerasinghe and Hounsham (2017, DOI 10.1155/2017/1742138) provide a directly relevant small-steam-expander test-rig precedent using an inline torque transducer, optical encoder, pressure/temperature sensors, and condensate weighing. They also show that wet exhaust requires a steam-quality method beyond pressure/temperature alone. Use this as a method reference, not as a source for WCO fuel or a pressure design target.

The engine type, brake/dynamometer type, rated pressure, speed, and torque range remain open. Do not select pressure from the research gap; derive it from the chosen expander and a qualified design/code review. Shaft guarding, brake heat rejection, overspeed protection, and condensate/live-steam hazards are mandatory design considerations.


## Philippine standards as measurement-quality benchmarks (not direct compliance)

PNS/BAFS PABES 302:2020 (four-wheel tractor methods of test) lists a Prony brake as a dynamometer option, requires pre-test checking/calibration by the official testing agency, and specifies a 1% minimum scale of accuracy for both torque and rotational speed in Table 1. PNS/BAFS 397:2024 (internal-combustion engine methods of test) requires regular calibration and physical checks of test instruments and describes stabilized dynamometer-based performance testing; it does **not** prescribe torque or speed accuracy values. Its stated scope is fully equipped reciprocating internal-combustion engines up to 20 kW for agricultural/biosystems purposes. Neither standard covers a steam expander; use them only as adjacent Philippine method/measurement-quality references, not as applicable certification or proof of compliance.

For the prototype, use 1% of measured value or better as a provisional instrument-performance target for both torque and speed, informed by PNS/BAFS PABES 302:2020. This is not a combined measurement-uncertainty limit and is not a direct standard requirement for the proposed steam expander. Calibrate the complete measurement chain, report resolution and traceability, and calculate combined uncertainty separately, including calibration, resolution, repeatability, drift, alignment, effective-arm geometry, and synchronization. If the target cannot be achieved at the selected expander's low torque/speed, report actual instrument performance and combined uncertainty, then assess whether the smallest practically meaningful treatment effect remains resolvable before locking the design.


### WCO rheology measurement basis — engineering decision selected; laboratory validation open

**Selected property:** apparent dynamic viscosity as a function of shear rate and temperature, not a single kinematic-viscosity value. This is the mechanically relevant choice for the fuel pump, line, filter, and atomizer because WCO can be shear-thinning at low shear rates before approaching a Newtonian plateau.

**Selected method and geometry:** temperature-controlled rotational rheometry in steady-shear, controlled-rate mode, using **coaxial-cylinder (concentric-cylinder/cup-and-bob) geometry** as the selected measuring geometry. Apply ISO 3219-2:2021 general principles and ISO 3219-3:2026 guidance for selecting the measuring device, geometry, and temperature-control unit. The coaxial-cylinder geometry is selected because the sample is a liquid oil; the annular cup-and-bob chamber is appropriate for low-viscosity oils and avoids the exposed-sample loss that can occur with plate geometries. Confirm the bob/cup dimensions and gap against the instrument torque range, filtered residual particle size, sample volume, and temperature range; verify wall-slip, end-effect, evaporation, thermal-stability, and inertial/secondary-flow controls. Require the provider to state the geometry-specific upper laminar shear-rate limit at each temperature. Low-viscosity liquids can develop secondary flow/turbulence at high shear in concentric-cylinder systems; do not report post-onset values as absolute viscosity. If onset occurs within the required fuel-circuit range, use a validated narrower-gap or double-gap coaxial-cylinder geometry and re-establish its torque/rate envelope. If no coaxial configuration covers the required range without invalid secondary flow, record a method-feasibility failure rather than extrapolating. The selected protocol requires this geometry. If a laboratory cannot cover the required torque/shear-rate range with it, that laboratory is not suitable for this protocol; do not substitute a single-speed spindle or an unvalidated geometry. Consider another geometry only after a separate engineering review confirms its shear field, torque/rate range, sample compatibility, and equivalence, and the protocol is revised before testing.

**Test procedure:** at each characterization temperature, equilibrate the sample, use the same documented pre-shear/rest and conditioning sequence, and run log-spaced increasing and decreasing steady-shear-rate sweeps. Record torque, shear stress, rotational speed, calculated shear rate, geometry dimensions/gap, actual sample temperature, sample conditioning, repeatability, and calibration. Sweep points within one loading are not independent replicates. Select shear-rate coverage from the calculated operating range of the candidate pump passages and lines and the geometry/flow conditions of the filter and atomizer; do not transfer literature rpm or shear-rate limits to this circuit. For straight circular lines in steady, fully developed laminar flow, estimate nominal apparent wall shear rate as $dot(gamma)_("app") = 8V/D = 32Q/(pi D^3)$ and apply the Rabinowitsch–Mooney correction $dot(gamma)_w = ((3n' + 1)/(4n')) dot(gamma)_("app")$, where $n' = d ln(tau)/d ln(dot(gamma)_("app"))$ is the local slope of the measured flow curve. Use this correction only while the tube-flow assumptions hold; do not apply the circular-tube equation to pump clearances, filters, bends, or atomizer passages. If the nozzle's expected shear range exceeds the rheometer's validated range, do not extrapolate the curve: supplement with an appropriate high-shear method or a pressure–flow/mass-flow test of the actual fuel circuit.

**Design use:** fit a generalized-Newtonian model such as Cross or Carreau–Yasuda only if the measured curve supports it over the design range and residuals/parameter identifiability are acceptable. Otherwise use bounded interpolation within the measured range. Use the measured curve for pump selection and non-Newtonian pressure-loss calculations. **Regardless of rheometer shear-rate coverage, validate the actual pump/filter/line/nozzle circuit at each candidate treatment temperature before combustion trials** by recording pump speed, pump-discharge/nozzle-inlet pressure, filter differential pressure, nozzle-inlet temperature, and gravimetric WCO mass flow. Maintain the target mass flow with one predeclared pump-speed control rule, record the required pump speed/pressure, and keep atomizing-air pressure/flow fixed if air-assisted atomization is used. Conduct hot-oil flow/spray checks only in an approved enclosed non-ignition arrangement with qualified ventilation/fire-safety controls. Hagen–Poiseuille is quantitative only if the relevant WCO flow is demonstrated to be Newtonian and laminar; otherwise it is only a Newtonian limiting case.

Khalighi et al. (2025, https://doi.org/10.1021/acsomega.4c09412) used a temperature-controlled Brookfield Thermosel/SC4-18 setup, 8 mL samples, and repeated 10–200 rpm sweeps; it reports shear-thinning below approximately 0.8 s⁻¹ followed by a Newtonian plateau. This is a WCO-specific research precedent, not an ITDI-approved standard or evidence that the same shear-rate range applies to this apparatus.

**Rejected as the default:** Cannon-Fenske / ASTM D445. It reports kinematic viscosity and is scoped to liquid petroleum products/primarily Newtonian behavior; it is not the best default where the engineering question concerns shear-dependent flow through a real WCO delivery/atomization system. ITDI's listed Brookfield ₱840 line with ASTM D2564/1084 also does not establish a suitable WCO rheology service because those references concern PVC solvent cement and adhesives. Ask ITDI to quote a WCO-suitable multi-speed rotational protocol or identify another validated rheometry service. If only dynamic viscosity is measured, do not relabel it kinematic; conversion requires density at the same temperature and an uncertainty statement.

**Temperature selection remains open:** obtain the actual feedstock flow curves first, calculate the expected shear range in the candidate fuel circuit, validate pump/filter/nozzle pressure-flow behavior, and establish equipment and flash-point/process-safety limits before selecting T1–T3. Select levels to span a safe, mechanically useful change in apparent viscosity while preserving stable atomization and controlled mass flow; do not choose arbitrary or evenly spaced temperatures without reference to the measured curve and safe operating envelope. Researcher selected the rheology-first engineering path in issue #32; the measurement method and selected geometry are now specified, while ITDI capability, actual shear-rate coverage, sample quantity, fee, and turnaround remain unconfirmed under issue #15. [ISO 3219-2:2021](https://www.iso.org/standard/76033.html); [ISO 3219-3:2026](https://www.iso.org/standard/88798.html); [ITDI testing fees](https://itdi.dost.gov.ph/technical-services-fees/testing-and-analysis/); [Khalighi et al. (2025)](https://doi.org/10.1021/acsomega.4c09412); [rheometer geometry guidance](https://wiki.anton-paar.com/us-en/avoid-measurement-errors-in-rheometry/).

## 11A. Additional small steam-expander measurement precedent — USM 2017 project report

The official Universiti Sains Malaysia repository provides the complete 27-page BEng Mechanical Engineering project report by Mark Selvan A/L Anthony Rogers Louis (2017), *Performance of Micro Steam Engine*. The apparatus is a two-stroke Micro Wobbler reciprocating engine supplied by an LPG-fired 7.5 L vertical fire-tube boiler and loaded by a leather rope-brake dynamometer. The author varies engine inlet pressure and load, uses a tachometer to maintain approximately 1000 rpm, calculates torque from the difference between two scale forces multiplied by the effective radius, and calculates brake power from torque and rpm. The report states 4.35 W maximum brake power at 4.5 bar and 0.2942 N load, and approximately 6 kg/h maximum steam flow.

**Use:** A directly relevant methods precedent for a small reciprocating steam expander and a friction/rope brake with force-based torque calculation. It supports the candidate architecture but does not establish the current project's WCO combustion or fuel-temperature question. It is LPG-fired, uses boiler-water-level change to estimate steam flow, and does not provide a traceable calibration/uncertainty budget or a complete auxiliary-inclusive boundary. Do not use its reported efficiency figures, 4.35 W output, or boiler pressure rating as project targets. Keep it out of the core RRL; consider a methods citation only if the final Chapter III explanation needs a local-to-regionally relevant apparatus precedent.


## 11B. Recent wet-steam expander test stand — Zima et al. (2026), internal methods comparator

**Zima, W., Cebula, A., Morański, K., and Cisek, J. (2026).** “Simulation and Experimental Testing of Waste Heat Utilisation for Electricity Generation Using a Rotary Blower Driven by Wet Steam.” *Energies*, 19(20), 4799. Published 11 October 2026. DOI: https://doi.org/10.3390/en19204799. [Full open-access article](https://www.mdpi.com/1996-1073/19/20/4799).

The paper builds a wet-steam test stand around a 700 kg/h, 1 MPa nominal oil-fired boiler and a commercial Roots blower operated in reverse as an expander. It injects feedwater into saturated steam and reports expander-inlet conditions of approximately 2–2.8 bar(g), 425–500 kg/h wet-steam flow, and quality 0.70–0.83. The measured generator-terminal output is approximately 70–130 W. For a representative point, the authors estimate about 19 W of auxiliary electrical demand (injection-water, condensate, and cooling-water pumps), reducing 71.5 W gross electrical output to about 52.5 W net; the reported boiler thermal input is 228.3 kW. The test stand reaches steady state after roughly 30 minutes of measurement following a longer warm-up.

**Critical measurement limitation:** The study does not directly measure expander shaft torque. It measures generator speed and terminal electrical power, then calculates generator-shaft power using a generator-efficiency curve and calculates expander performance using an assumed 80% mechanical efficiency. The authors explicitly list adding a torque-measurement system as future work. Auxiliary pump consumption is estimated rather than directly metered. Thus its shaft-power values are indirect estimates, not a brake/dynamometer measurement. Its steam-quality method is also an indirect mass/energy calculation using saturated-steam flow, injection-water flow, and calculated condensate; it is not a direct calorimeter result.

**Disposition:** Retain as a recent internal methods/feasibility comparator, not a WCO prior-art source or core RRL entry. It reinforces the need for direct torque × speed measurement and measured auxiliary power in the present project. Do not transfer its 700 kg/h boiler, 2–2.8 bar(g), wet-steam flow/quality, or 70–130 W generator output as design targets; the rig is much larger, uses fuel oil, and employs an indirect generator-based measurement chain. No manuscript or bibliography change is made.

**Method implication for this project:** Do not substitute generator-terminal power or enthalpy-derived shaft estimates for direct brake power. Measure torque and rotational speed at the actual expander shaft with a calibrated, mechanically controllable load. Measure real auxiliary electrical power over the same steady-state window rather than estimating it from nominal pump ratings. If wet steam is used, keep the quality method and measurement plane explicit; the paper's indirect injection-water/condensate balance is a candidate precedent, not automatic validation of that method for this apparatus.
