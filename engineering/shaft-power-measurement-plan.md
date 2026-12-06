# Steam-expander shaft-power measurement plan

**Status:** Candidate engineering plan; not yet a final design specification.  
**Researcher decision:** The prototype's useful output is mechanical shaft power under an applied load. A generator is excluded. Recorded in issue #13 on 2 December 2026.  
**Research contract:** One traceable WCO batch; sole candidate independent variable is measured WCO temperature immediately upstream of the atomizer.

## 1. System boundary

The revised candidate energy-conversion chain is:

`WCO preparation → metered fuel delivery → atomization → combustion → boiler → steam expander → measured shaft load`

The shaft is the final useful output. The project does not include an electrical generator or grid connection. The steam expander may be a small reciprocating engine or an impulse turbine; the type is not selected yet.

The defined steady-state system-input-to-shaft efficiency metric is:

\[
\eta_{input\to shaft} = \frac{P_{brake}}{\sum_j \dot m_{f,j} LHV_j + \sum_k P_{aux,k} + \dot Q_{ext}}\times100\%
\]

Here `j` indexes every fuel consumed during the steady-state window (WCO and any pilot/co-fuel), and `k` indexes every external electrical auxiliary operating during that same window. `Q̇_ext` is only net thermal energy supplied from outside the declared boundary; it is zero when no external thermal utility/heat source crosses the boundary. For feedwater heated by an external thermal utility, quantify the delivered heat using a calibrated heat meter or measured feedwater mass flow and the enthalpy rise across the external heater. For an indirect steam/thermal-utility heater, the utility-side enthalpy drop may instead be used, including measured return/condensate state; use only one side of the transfer. For an electrically powered feedwater/WCO heater, count its measured real electrical power in `ΣP_aux` and do not also add the same heater's delivered heat duty to `Q̇_ext`. For auxiliary steam injected directly into the process, measure incoming mass flow and thermodynamic state and include its mass/enthalpy consistently relative to a declared reference state; do not count the same stream twice. Synchronize all inputs with brake power, fuel flow, and auxiliary power. If `Q̇_ext>0`, label the result total-input-to-shaft efficiency regardless of fuel mix. If `Q̇_ext=0`, label it WCO-to-shaft only when WCO is the sole steady-state fuel; when another fuel continues, include its measured chemical-energy rate and use mixed-fuel fuel-to-shaft terminology. If external thermal input cannot be quantified, do not use that configuration for a total-input-to-shaft result. Use `P_brake` and each `P_aux,k` in kW, fuel mass rates in kg/s, and as-fired LHV/NCV in kJ/kg so the denominator terms are kW. All terms must use the same synchronized integration window. Any process auxiliary mechanically driven from the expander shaft must be reconciled with the measurement plane: either measure net shaft power downstream of that auxiliary takeoff or quantify and subtract its shaft-power demand from gross shaft power. Do not count mechanically consumed shaft power as useful output. Use measured or traceably cited as-fired LHV/NCV for each co-fuel; do not insert an unreferenced assumed value.

## 1A. WCO feedstock pre-processing (controlled preparation)

Apply one preparation sequence to the entire experimental batch before splitting it among the temperature treatments: After homogenization, allocate sealed, labelled aliquots to independent trials where practical. Avoid repeatedly heating and cooling the same oil between treatments; if reuse is unavoidable, record and balance the number of heat/cool cycles and cumulative residence time at each temperature across treatments.

1. Quiescent settling/gravity separation of free water and dense food residues.
2. Decant the clarified upper oil phase.
3. Coarse filtration for visible food particles and large solids.
4. Fine filtration using a pore rating selected from the actual pump/nozzle passage and supplier requirements.
5. Controlled dehydration with safe vapor handling; consider vacuum dehydration only if justified by the moisture measurement and available equipment.
6. Homogenize and store in a sealed, chemically compatible container.

Record mass before/after each stage, batch identity, moisture and insoluble solids before/after conditioning, final conditioned-fuel yield, and storage conditions. Apply identical settling, filter rating, dehydration, and storage conditions to all T1–T3 trials. These are feedstock-preparation controls, not experimental factors.

Full oil distillation/refining, deacidification, bleaching, solvent extraction, or biodiesel conversion is not included by default. Add a targeted treatment only if a measured contaminant or pilot failure demonstrates the need. Do not confuse controlled water removal (including possible vacuum dehydration) with distilling/fractionating the oil itself.

## 1B. Fuel-pump architecture and selection gate

**Provisional engineering choice:** evaluate an appropriately sized, variable-speed **external gear positive-displacement pump first** for conditioned and adequately filtered WCO. This is the simplest compact candidate for low-flow fuel delivery with pressure capability and speed control. It is not a final pump specification, model selection, or purchase authorization.

| Candidate | Why it fits | Main constraints / rejection gate |
|---|---|---|
| External gear rotary PD pump — first candidate | Compact; commonly used in fuel-oil service; relatively inexpensive; low NPSH demand; can handle a range of oil viscosities when correctly selected. | Internal slip varies with differential pressure, viscosity, clearances, wear, and temperature. Requires filtration and verified particle-size/clearance compatibility. Thermal expansion changes clearances; seals/materials and start-up torque must cover the actual WCO range. |
| Progressive-cavity rotary PD pump — fallback | Low pulsation; flow is speed-dependent; suitable for high-viscosity or shear-sensitive service and some solids-bearing fluids. | Elastomer stator compatibility and temperature rating, dry-run damage, pressure-per-stage, external relief, footprint, and maintenance may make it impractical for a small student prototype. |
| Centrifugal pump | Familiar and widely available. | Not the default for viscous, low-flow metering; delivered flow changes with system head and viscosity can sharply reduce performance. Reject unless actual WCO data and a pump curve establish suitability. |
| Standard domestic light-oil burner pump | Integrated gear set, pressure regulator, filter, solenoid, and nozzle-pressure control are commercially common. | Do not assume WCO compatibility. The EOGB X-series manual lists one Danfoss BFP11 L3 example at 1.3–12.0 cSt, 7–15 bar, and −10 to +70 °C; these are model-specific limits and are not a WCO rating. |

**Pump-guideline edition caveat:** the type comparison above uses the accessible full text of PIP REEP006:2013 (sections 5.2.1, 5.2.5, and 5.2.7) as preliminary engineering background. Intertek identifies the 2013 edition as superseded by PIP REEP006:2020; the current edition's full text has not been reviewed. Do not present the 2013 clauses as current requirements or a compliance basis. Final selection must use the applicable current edition, supplier curves/rating, and qualified engineering review. [2013 text](https://kh.aquaenergyexpo.com/wp-content/uploads/2024/01/PIP-REEP006-Pump-Selection-Guidelines.pdf) · [2020 edition metadata](https://www.intertekinform.com/en-us/standards/pip-reep006-2020-920116_saig_pip_pip_2840516/).

**Placement to evaluate first:** mount the pump upstream of the preheater, on the cooler side, to avoid exposing the pump seals/bearings/motor to the experimental hot-oil temperature. Accept this arrangement only if the coldest-condition WCO viscosity, suction head/NPSH, inlet filling, and start-up torque are within the selected pump's supplier-rated envelope. If a hot-side pump is necessary, require an explicit continuous hot-WCO temperature and material-compatibility rating. The preheater and downstream hot-oil piping then form a pressurized boundary requiring independent pressure/thermal-expansion protection and PME review. Pump placement remains conditional until the actual burner/nozzle pressure and pressure-boundary design are known.

**Required sizing inputs before a model can be selected:**

1. Minimum/normal/maximum WCO mass flow from the burner heat-duty and nozzle requirements; convert to volumetric flow using measured density at the pump inlet temperature.
2. Apparent viscosity curve at pump-inlet temperature and at the atomizer-inlet treatment temperatures, including the shear-rate range relevant to the pump.
3. Insoluble-solids concentration and maximum particle size after the proposed filtration train; confirm the pump's clearances and filter rating with the supplier.
4. Minimum/normal/maximum suction pressure, static head, line losses, NPSH available, discharge/nozzle pressure, filter differential pressure, and required differential pressure.
5. Cold-start torque, operating-speed range, motor/drive duty, maximum pump temperature, wetted metals, seals/elastomers, and chemical compatibility.
6. Manufacturer performance data at the actual viscosity, temperature, and differential pressure—not water-only curves—including delivered capacity/slip, allowable speed, power/torque, pressure rating, and relief-valve requirements.

**Control and protection:** use a variable-speed drive with filtered gravimetric mass-slope feedback. Pump speed is a manipulated variable, not a surrogate measurement of fuel flow. The weigh tank must be mechanically isolated with thermal standoff and flexible, low-force connections. No recirculating bypass may operate during a valid steady-state measurement. Provide an independent full-capacity pressure-relief path to a safe return; if it opens, stop and invalidate the run. Any normal return flow, leakage, or changing line inventory must be reconciled. Verify delivered mass flow independently by timed gravimetric collection at or near the atomizer inlet. Log pump speed, discharge pressure, filter differential pressure, atomizer-inlet pressure and temperature, reservoir mass, and delivered mass flow.

**Non-ignition acceptance gate:** at every candidate WCO temperature, the actual pump/filter/line/nozzle assembly must hold the same predeclared target mass flow within the tolerance established from measurement uncertainty and practical effect; show stable pressure, no cavitation/air ingress, no leakage, acceptable filter differential pressure, and no unintended relief opening. Calibrate/verify with the actual conditioned WCO and actual pressure range. A water-only pump test does not validate hot-WCO delivery. No combustion trial is permitted until the enclosed test arrangement, ventilation/fire protection, pressure boundary, and professional/institutional safety approval are in place.

**Decision status:** external gear pump is the first candidate; progressive-cavity is the fallback if the measured fluid/solids/suction duty exceeds the gear-pump envelope. No model, pump location, displacement, speed, motor, nozzle pressure, or numeric flow is frozen. Obtain supplier data/quotation only after WCO characterization and the actual burner/nozzle duty are defined.

### Pump sizing and acceptance calculation sequence

Do not size the pump from a generic burner rating or a literature viscosity value. Use the measured WCO properties and the selected nozzle/burner requirements:

1. **Required volumetric flow at the pump inlet:**
   \[Q_{req}(T)=\frac{\dot m_{WCO,req}}{\rho(T)}\]
   Use the density at the actual pump-inlet temperature. The target mass flow comes from the selected burner heat duty/nozzle specification and the approved energy balance; neither is currently fixed.
2. **Positive-displacement capacity:**
   \[Q_{th}=V_d n,\qquad Q_{actual}=Q_{th}-Q_{slip}=\eta_v V_d n\]
   where (V_d) is displacement per revolution, (n) is revolutions per second, (Q_{slip}) is internal leakage/slip, and (eta_v) is volumetric efficiency. Obtain the supplier's capacity/slip curves at the measured viscosity/temperature and required differential pressure. At low commanded speeds, slip can become a larger fraction of theoretical displacement; require the supplier to confirm stable minimum speed and volumetric efficiency at the required low-flow point. Verify actual delivery gravimetrically; do not infer (eta_v) from water data or assume it is constant across treatments.
3. **Required differential pressure:**
   \[\Delta p_{req}=p_{nozzle}-p_{reservoir}+\Delta p_{filter}+\Delta p_{line}+\rho g\Delta z\]
   Use absolute pressures for the reservoir and nozzle terms or a consistent differential-pressure balance. Determine filter and line losses at the actual WCO rheology and flow; use the measured flow curve for non-Newtonian losses and validate the assembled circuit by pressure/flow testing. Include the atomizer's required pressure/air-assist conditions from its manufacturer.
4. **Suction availability:** for a vented reservoir, calculate
   \[NPSH_A=\frac{p_{atm}-p_v(T)}{\rho(T)g}+z_s-h_{f,suction}\]
   where (z_s) is the liquid-surface elevation above the pump suction datum and (h_{f,suction}) is the suction-line loss. For a sealed/pressurized reservoir, replace atmospheric pressure with the measured absolute gas pressure above the liquid. Compare with the supplier's NPSH3 curve at the relevant speed and flow, including the supplier/qualified engineer's required margin. NPSH3 is commonly determined with water; require the pump supplier to state whether the published curve applies to the actual WCO viscosity/temperature or provide a validated viscosity correction/representative-fluid test. Do not assume a water-based NPSH3 transfers unchanged to WCO. Check cold-start filling and viscosity; a low NPSH3 rating does not remove the need to verify available suction head.
5. **Pump shaft power and drive:**
   \[P_{hyd}=\Delta p_{req}Q_{actual},\qquad P_{pump,shaft}=\frac{P_{hyd}}{\eta_p}\]
   where η_p is the supplier-supported overall pump efficiency at the selected operating point. Size the drive for the full operating envelope, starting torque, viscosity/temperature extremes, and manufacturer requirements; do not use a water-only curve or generic motor nameplate as proof.
6. **Independent overpressure protection:** size the relief device and return path for the pump's maximum credible discharge at maximum permitted speed, with the discharge blocked, and set pressure no higher than the allowable limit of the weakest protected component. Install upstream of the first discharge isolation valve. Confirm the pump's internal relief is not being treated as the sole protection unless the qualified design explicitly accepts it. The relief line must not be isolatable or restricted; any relief event terminates the run and invalidates its data.

**Release gate:** no pump purchase or hot-oil/combustion operation until the measured WCO property range, target mass flow, nozzle pressure, filter/line losses, NPSH margin, cold-start torque, supplier capacity/slip curves, materials/seal compatibility, motor duty, and independently reviewed relief design are documented. The non-ignition test must then demonstrate the required gravimetric mass flow and stable pressure at each candidate temperature with no cavitation, leakage, unmetered return, or relief opening.

## 2. Primary and secondary response variables

1. **Primary — maximum sustained brake/shaft power**, calculated from measured shaft torque and rotational speed across the same predeclared brake-load sequence at every WCO-temperature treatment. The primary response is the highest valid sustained value among the tested load points within the approved safe continuous operating envelope.
2. **Secondary — steady-state system-input-to-shaft efficiency** at the corresponding maximum-power point, using measured brake power as useful output and including every fuel-energy input, every active external auxiliary electrical input, and any external thermal-energy input crossing the same predeclared steady-state boundary. When external thermal input is zero, label it WCO-to-shaft only if WCO is the sole steady-state fuel; if another fuel continues, use mixed-fuel fuel-to-shaft terminology. When external thermal input is nonzero, use total-input-to-shaft terminology regardless of the fuel mix.

Supporting measurements include WCO mass-consumption rate, steam mass flow/consumption, steam pressure and temperature/state, boiler pressure, shaft torque, shaft speed, exhaust temperature, combustion-stability events, and auxiliary electrical power. The steam mass-flow value used for expander energy characterization must represent flow entering the expander; measure at that plane or reconcile an alternate measurement plane through a validated mass balance. If a calorimeter sample branch is used, measure main steam flow downstream of the sample takeoff or quantify and subtract the diverted sample flow. Distinguish the feedwater-to-expander-inlet enthalpy-rise indicator ṁ_s(h_s−h_fw) from a boiler-only water-side energy balance. The indicator uses expander-inlet state and is not boiler heat transfer. The boiler-only control volume ends at the boiler steam outlet and must use the main-steam outlet enthalpy h_bo,out and flow ṁ_bo, every other boiler outlet stream, feedwater inlet enthalpy, and the boiler water/metal inventory-energy change. Do not substitute expander-inlet h_s when a steam line separates the planes; reconcile boiler-outlet and expander-inlet flow across intervening drains, vents, leaks, sample branches, and line-inventory changes. If the planes coincide, one measured state may serve both. If required states/streams or mass/energy closure are unavailable, report steam flow/state only and omit the derived boiler water-side rate. This supporting balance never substitutes for direct shaft torque × speed.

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

Apply the same predeclared sequence of brake-load points at every WCO-temperature treatment. The sequence is an operating procedure for identifying the highest valid sustained brake-power value among the tested points; it is not a second independent factor and does not justify claiming a complete engine performance map. Record actual torque and speed throughout each point, together with the brake-control mode and any deviations. Before definitive runs, define quantitative steady-state acceptance criteria: identify each monitored process/measurement channel, the stabilization and dwell windows, allowable within-window variation and trend for each channel, and failed/out-of-tolerance handling. Base limits on pilot repeatability, instrument uncertainty, system response, and the approved operating envelope; apply the same criteria across treatments and load points. Keep the point sequence and control rule consistent across temperature treatments, or document a justified blocking/randomization rule if order effects require it. Do not assume torque or speed is constant merely because a brake setting is repeated.

## 4. Candidate brake/dynamometer architectures

| Candidate | Advantages | Limitations / checks |
|---|---|---|
| Reaction-arm friction brake (Prony/rope style) | Mechanically simple; low electrical complexity; torque can be measured by a load cell and known arm. | Friction heating, wear, torque ripple, cooling requirement, guarding, and calibration; may be unsuitable at high speed. |
| Water-cooled brake/dynamometer | Can dissipate continuous mechanical power and provide a controllable load. | Requires cooling-water flow and measurement; leakage, corrosion, and heat rejection must be engineered. |
| Eddy-current brake | Smooth controllable load with no friction contact at the rotor. | Requires electrical excitation/control, suitable speed range, and calibration; auxiliary electrical input belongs in the system boundary. |
| In-line torque transducer with a separate load | Direct torque measurement and clearer calibration chain. | Higher cost; alignment, coupling, temperature, vibration, and overload range must be checked. |

Do not select a brake from a nominal power rating alone. First estimate the expander's feasible torque-speed envelope from its design and a controlled commissioning test, then select the instrument and load range with adequate overload margin.

## 5. Energy calculations

Steady-state system-input-to-shaft efficiency:

\(\eta_{ss} = \frac{P_b}{\sum_j \dot m_{f,j} LHV_j + \sum_k P_{aux,k} + \dot Q_{ext}}\times100\%\)

Use consistent power units in the numerator and denominator. With fuel mass rates in kg/s and as-fired NCV/LHV in kJ/kg, each fuel chemical-energy rate is in kW; express measured brake power and auxiliary electrical power in kW (or convert every term to W). Use the same synchronized steady-state integration window for every fuel, auxiliary, torque, and speed measurement. The summation includes every fuel that continues during that window, not only WCO.

where:

- (P_b) is measured brake/shaft power;
- (dot m_{f,j}) is the mass-consumption rate of fuel j during the steady-state window;
- (LHV_j) is the as-fired lower/net calorific value of fuel j on a stated basis;
- (sum P_{aux,k}) is measured external auxiliary electrical power for every active load k inside the declared boundary;
- (dot Q_ext) is the measured external thermal-energy input rate crossing the boundary, set to zero only when no externally supplied heat crosses it.

**Fuel heating-value basis:** Use the lower/net calorific value of the conditioned WCO on an as-fired (as-received at the burner) mass basis. A candidate transparent conversion in UK CHPQA Guidance Note 29 v3 (2026), GN29.12, is:

```text
NCV_dry = GCV_dry - (2.442 × 8.936 × H_dry) / 100
NCV_ar  = NCV_dry × (100 - m_ar) / 100 - 2.442 × m_ar / 100
GCV_dry = GCV_ar × 100 / (100 - m_ar)   [if GCV is reported as-received]
```

`GCV`/`NCV` are in MJ/kg; `H_dry` and `m_ar` are hydrogen and moisture mass percentages on dry and as-received bases, respectively. The 2.442 MJ/kg term is water vaporization enthalpy at 25 °C; 8.936 kg water is formed per kg of hydrogen. If the laboratory reports a dry-ash-free value, convert to dry basis using measured `Ash_dry`: `NCV_dry = NCV_daf × (100 − Ash_dry)/100` and `H_dry = H_daf × (100 − Ash_dry)/100`. If hydrogen is reported as-received, first confirm whether the laboratory value includes hydrogen in moisture. For total as-received hydrogen, use `H_dry = (H_ar,total − 0.1119 × m_ar) × 100/(100 − m_ar)`, where `0.1119 = 2.016/18.015` is the hydrogen mass fraction in water. If the laboratory has already corrected as-received hydrogen to exclude moisture-bound hydrogen, use `H_dry = H_ar,comb × 100/(100 − m_ar)`. For an air-dried/as-analysed result, use the moisture content of that analytical sample in the correction, not automatically the feedstock's as-received moisture. If GCV and hydrogen are already dry basis including ash, do not apply an ash correction. GN29.13 uses as-fired GCV for CHPQA energy-input accounting; the proposed study uses as-fired NCV/LHV as its declared efficiency convention and does not claim CHPQA compliance. This is a candidate conversion framework for alternative solid/liquid fuels, not a WCO-specific test standard. Obtain the laboratory's written confirmation of raw-WCO method suitability and reporting basis before applying it. Do not mix bases or correct moisture twice. Use measured hydrogen and moisture from the conditioned batch and propagate their uncertainties (plus ash if a daf-to-dry conversion is required) into `NCV_ar`. During pilot operation, verify whether the preheater changes moisture or causes measurable mass loss between the conditioned-fuel reservoir and the atomizer inlet. The mass-flow rate and NCV/LHV used together must refer to the same fuel stream and measurement plane: use the conditioned-batch basis with reservoir mass loss only if paired moisture checks and downstream gravimetric verification show equivalence within measurement uncertainty; otherwise use a representative atomizer-inlet sample and matched post-preheater mass flow or a reconciled mass balance. Do not pair reservoir mass loss with a different downstream fuel basis without correction. Count the electrical preheater input once in `ΣP_aux`. Source: https://assets.publishing.service.gov.uk/media/699f53dd6457311dafbbcd17/chpqa-guidance-note-29-alternative-fuels-energy-inputs.pdf (GN29.12, pp. 3–4).

Include the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition, control electronics, cooling-water pump, and any atomizing-air compressor/booster inside the declared electrical boundary. If an external facility compressed-air utility supplies an air-assisted atomizer, quantify and allocate its energy input using a utility meter or documented compressor energy per delivered volume paired with measured atomizing-air flow; if it cannot be metered/allocated, disclose the exclusion and do not call the metric a complete system-input-to-shaft result. Use a true-power analyzer; do not substitute nameplate ratings. If recovered combustion heat is used for preheating, define the boundary to avoid double counting. **Current system-efficiency measure:** use steady-state system-input-to-shaft efficiency as the secondary research outcome and primary system-efficiency measure, consistent with the researcher-selected shaft-output contract in issue #13 and the configuration-specific performance map in issue #28. Facility-specific implementation remains conditional on measuring every fuel, external electrical auxiliary, and external thermal input crossing the declared boundary. Define one documented steady-state integration window and use it for brake power, every fuel mass-consumption rate, measured auxiliary electrical energy, and any external thermal-energy input. Where practical, begin the window after startup-only pilot fuel has ended and a stable WCO-only condition has been reached. If any pilot or co-fuel continues during steady state, include its measured energy rate and hold its rate/composition fixed across trials; do not omit an input because it is not WCO. If external thermal energy is absent, label the result WCO-to-shaft only when WCO is the sole steady-state fuel; if another fuel continues, use mixed-fuel fuel-to-shaft. If external thermal energy is supplied, include it in the denominator and use total-input-to-shaft regardless of fuel mix. Record startup/pilot fuel and startup-only electrical or thermal inputs separately for each independent run; exclude those inputs from the steady-state denominator only when they have ended before the selected window. A start-to-stop cycle efficiency may be reported only if every fuel, auxiliary electrical input, and external thermal input is measured and integrated over the complete cycle. Do not describe the steady-state metric as whole-cycle or unqualified “overall” efficiency. The metric and its energy-boundary definition are selected; the actual ignition/startup sequence, active inputs, and measurement implementation must be documented during facility and pilot planning, and adviser/institutional approval remains a governance gate.

A supporting steam-to-shaft expander efficiency may be reported only if steam mass flow and inlet thermodynamic state are measured defensibly. If expander-inlet steam may be wet, determine quality from a representative sample at or immediately upstream of the expander inlet, downstream of any state-changing pressure-reducing/control component; document the sampling plane and intervening heat loss or pressure drop. Separately, if a boiler-only water-side balance is reported and boiler-outlet steam may be wet, determine quality from a representative sample at or as close as practicable to the boiler steam-outlet plane, upstream of intervening steam-line state changes, so it defines h_bo,out. Where the planes coincide, one valid sample may serve both; otherwise, do not substitute expander-inlet quality for boiler-outlet quality or the reverse. Use a separating/throttling calorimeter only when a qualified facility/PME confirms that the sampling arrangement is representative and appropriate at the respective plane. If the required quality cannot be established at a plane, omit the corresponding enthalpy-based calculation.

\(\eta_{expander} = \frac{P_b}{\dot m_s(h_{in}-h_{exhaust})}\times100\%\)

This expression requires the correct exhaust state/enthalpy and a complete mass/energy boundary. Do not use it if wet-steam quality, exhaust condition, or mass flow is not known.

**Critical distinction:** Alit, Rahman, and Ibrahim (2022) at PNJ calculate a peak turbine power of 421.011 W from steam mass flow and inlet/outlet enthalpy; the associated thesis abstract separately reports 37 W actual power. The accessible proceedings paper does not explain the direct measurement behind the 37 W. This illustrates why ṁ(h_in−h_out) must be treated as a steam-side thermodynamic power estimate, not measured shaft output. The project's primary result must come from measured shaft torque and speed; report the steam-side estimate separately and compare them only after defining the expander efficiency and measurement boundaries.



### 5.1 Covariance-aware uncertainty model

For a measurement model $y=f(x)$, use the JCGM covariance form $u_c^2(y)=J Sigma_x J^T$, where $J$ contains the sensitivity coefficients and $Sigma_x$ contains input variances and covariances. For a reaction arm, $tau=F r_perp$ and:

```text
u_c²(tau) = r_perp² u²(F) + F² u²(r_perp)
            + 2 F r_perp cov(F, r_perp)
```

For a rope brake, propagate both force channels and the effective radius through $tau=(F_1-F_2)r_eff$. Include calibration, resolution, repeatability, drift, hysteresis, alignment, geometry, and common-reference covariance as applicable.

Calculate synchronized instantaneous shaft power as $P_b(t)=tau(t)2 pi N(t)/60$ and average the product over the accepted window. Do not use the product of separate mean torque and mean speed unless their covariance is shown negligible. Propagate torque/speed uncertainty through the product, including covariance.

For each fuel, $dot(E)_(f,j)=dot(m)_(f,j)LHV_j$. Propagate mass-flow and as-fired LHV/NCV uncertainty, including shared-balance and sample/basis-conversion covariance. Build the total input rate from every included fuel, auxiliary electrical input, and external thermal input, then propagate the complete sum using the covariance matrix.

For $eta=P_b/dot(E)_(in)$, first-order propagation is:

```text
u²(eta) = u²(P_b)/E_in² + P_b² u²(E_in)/E_in⁴
          − 2 P_b cov(P_b, E_in)/E_in³
```

Multiply the standard uncertainty by 100 for percentage reporting. Use Monte Carlo propagation or the higher-order JCGM treatment when the ratio or LHV conversion is materially nonlinear. Report input distributions, correlations, convergence, and coverage interval for Monte Carlo results. Report expanded uncertainty only with a justified coverage factor and stated coverage probability; do not assume $k=2$ automatically gives 95% coverage.

For treatment differences, include covariance between results, especially shared calibration components. Report uncertainty for every candidate load point. If neighboring candidate maxima overlap materially within their uncertainty, report the maximum as unresolved between those points rather than claiming a unique optimum. Do not extrapolate beyond tested loads or the approved operating envelope.

## 6. Experimental control

- Keep WCO source/batch, preparation, burner/atomizer, combustion-air supply, feedwater inlet condition, expander exhaust/backpressure, and the same predeclared brake-load sequence/control rule consistent across all three WCO-temperature treatments. Use absolute pressure for steam-property calculations; if gauge pressure is measured, record simultaneous local atmospheric pressure and convert to absolute pressure. If a condenser produces subatmospheric exhaust pressure, use an absolute-pressure or suitably ranged vacuum transducer. If a condenser is used, hold and record cooling-water inlet temperature and flow; if atmospheric exhaust is used, document the fixed unobstructed discharge arrangement. If the atomizer is air-assisted, separately hold and record atomizing-air pressure/flow; do not treat atomizing air as combustion air. Include compressor/booster power or allocated facility compressed-air energy in the energy boundary. The load sequence identifies the highest valid sustained power among tested points; it is not a second independent variable. Select treatment temperatures only after measuring the conditioned WCO's apparent dynamic-viscosity flow curves versus shear rate at multiple temperatures, moisture, insoluble solids, and flash point, and after checking the pump/nozzle and heater ratings. The researcher selected the mechanically relevant property in issue #32: apparent dynamic viscosity as a function of shear rate and temperature. Use a temperature-controlled rotational rheometer in steady-shear controlled-rate mode, with **coaxial-cylinder (concentric-cylinder/cup-and-bob) geometry** as the selected measuring geometry under ISO 3219-2:2021 and ISO 3219-3:2026. This geometry is selected for liquid oil; the provider must confirm bob/cup dimensions and gap against instrument torque range, filtered particle size, sample volume, temperature range, wall-slip/end-effect/evaporation controls, and the upper validated laminar shear-rate limit before inertial/secondary-flow onset at each temperature. If onset falls inside the required circuit range, use a validated narrower-gap or double-gap coaxial-cylinder system and re-establish torque/rate coverage; never treat post-onset values as absolute viscosity. If the provider cannot supply this geometry over the required range, it is not suitable for the selected protocol; do not accept an unvalidated substitution. At each temperature, equilibrate the sample, apply a consistent documented pre-shear/rest sequence, and run log-spaced increasing/decreasing shear-rate sweeps. Record torque, shear stress, rpm, calculated shear rate, geometry dimensions/gap, actual sample temperature, sample conditioning, repeatability, and calibration. Do not accept one arbitrary spindle speed as a material property.

Calculate shear-rate ranges in circular fuel lines from geometry and flow. For steady, fully developed laminar tube flow, the nominal apparent wall shear rate is $dot(gamma)_("app") = 8V/D = 32Q/(pi D^3)$; apply the Rabinowitsch–Mooney correction $dot(gamma)_w = ((3n' + 1)/(4n')) dot(gamma)_("app")$, with $n' = d ln(tau)/d ln(dot(gamma)_("app"))$ taken from the measured flow curve (Chhabra & Richardson, 1999). This correction assumes an incompressible, time-independent fluid with no wall slip in steady, fully developed, laminar, axisymmetric tube flow; if increasing/decreasing sweeps differ beyond the method's repeatability/measurement uncertainty, do not treat the curve as time-independent. For a Newtonian plateau, $n'\approx1$ and the correction reduces to $8V/D$. Use this only within the fully developed laminar tube-flow regime. Obtain pump-clearance, filter, and nozzle shear/pressure-loss ranges from their actual geometry, suitable component analysis, or pressure–flow characterization; do not apply the circular-tube equation to them. If the atomizer's expected shear range exceeds the rheometer's validated range, do not extrapolate: use an appropriate high-shear method or characterize the actual pump/filter/line/nozzle circuit by pressure drop and independently verified gravimetric mass flow at each relevant temperature. Fit a Cross or Carreau–Yasuda generalized-Newtonian model only if the measured data support it; otherwise interpolate only within the measured range. Use these data for pump selection and non-Newtonian pressure-loss calculations, then validate the assembled circuit. Hagen–Poiseuille is quantitative only where WCO is demonstrably Newtonian and laminar. D445/Cannon-Fenske is not the selected default; the published ITDI Brookfield fee with ASTM D2564/1084 is not a validated WCO rheology method. Obtain ITDI's capability statement and itemized quote for the selected geometry, shear-rate coverage, sample handling, calibration, and temperature range. Measure WCO density at the actual pump-inlet temperature and every candidate treatment temperature with a calibrated pycnometer in a temperature-controlled bath or validated temperature-controlled density meter; if the pump-inlet temperature coincides with a treatment temperature, do not duplicate the point. Convert gravimetric mass flow to volumetric flow using $Q=dot(m)/rho(T)$ for tube shear-rate, Reynolds-number, and hydraulic calculations; ambient-temperature density is not a substitute. If converting dynamic to kinematic viscosity, use density at that same temperature and propagate conversion uncertainty. Do not finalize T1–T3 or assume any published fee is a validated WCO method. Thillen's patent discloses a 120–160 °C liquid-fuel preheater, but that is a design disclosure—not a verified safe or optimal setpoint for this WCO, atomizer, or apparatus; do not copy it without independent characterization and qualified safety review. The measured factor is the actual bulk WCO temperature immediately upstream of the atomizer, not heater-wall or controller setpoint. Place and calibrate the sensor close to the nozzle inlet. Do not copy the 350–390 °C setpoints reported in Wirawan et al. (2017) as safe design values; verify that paper's sensor location and the thermal-stability/flash/coking implications before using it as a comparison.
- Maintain and independently verify WCO mass flow. Temperature-dependent density/viscosity makes fixed volumetric delivery inadequate as proof of constant mass flow.
- Select a feasible expander operating envelope and predeclared brake-load sequence/control rule during preliminary testing. Do not select treatment temperatures before feedstock characterization and qualified safety review.
- Define steady-state criteria for boiler pressure, steam state, fuel temperature, fuel mass flow, shaft speed/torque, and auxiliary loads.

### 6.1 WCO fuel-delivery circuit characterization (required before firing)

The rheometer flow curve is the material-property input; it does not replace a test of the selected pump/filter/line/nozzle assembly. Before combustion trials, characterize the actual fuel circuit at each candidate WCO temperature in an approved enclosed non-ignition arrangement. Use the same pump, filter, line, fittings, and atomizer intended for the burner. Record nozzle-inlet WCO temperature, pump speed, pump-discharge pressure, nozzle-inlet pressure, filter differential pressure, and WCO mass flow. Determine mass flow gravimetrically over a timed interval from feed-reservoir mass loss or a collection vessel; reconcile any return flow, leakage, or bypass so the result represents fuel delivered to the nozzle. Measure WCO density at each actual test temperature with a calibrated pycnometer in a temperature-controlled bath (or validated temperature-controlled density meter), and convert mass flow to volumetric flow using $Q = dot(m)/rho(T)$ for shear-rate, Reynolds-number, and hydraulic calculations. Do not use ambient-temperature density for heated WCO.

Use one predeclared pump-speed control rule to maintain the same target WCO mass flow within the experimental tolerance. Record the pump speed and pressures required to maintain that target as process responses; do not silently treat them as fixed when viscosity changes. If air-assisted atomization is used, hold and record atomizing-air pressure/flow separately from combustion air. This establishes the actual pump operating point and pressure-loss behavior and checks whether the measured rheology/model is representative of the hardware. Do not use the hot-oil spray arrangement without qualified enclosure, ventilation, fire protection, and PME/institutional safety approval. This is an apparatus-validation cost and must be included in the hardware/instrumentation budget; it is not automatically covered by the external rheology quote.

- Define an independent run as a full startup–steady-state–shutdown cycle after return to the specified starting state. Randomize treatment order and block by day/batch where needed.
- Record raw time-series torque, speed, steam conditions, fuel mass, and auxiliary power; calculate run-level averages only after predeclared stability criteria are met.

## 7. Expander-type decision still open

| Type | Potential fit | Main design burden |
|---|---|---|
| Small reciprocating steam engine | Lower speed and potentially higher shaft torque; easier to apply a brake load at modest RPM. | Cylinder, piston/seals, valve timing, lubrication, condensate handling, flywheel/overspeed protection, and fabrication tolerances. |
| Small impulse turbine | Compact rotating expander; aligns with existing Indonesian mini-PLTU demonstrators. | High rotational speed, nozzle/rotor design, balancing, bearings, containment, overspeed protection, and low-torque measurement. |

The final type must be selected from actual component availability, achievable shaft output, pressure/temperature rating, manufacturability, and qualified safety review—not from novelty preference.

### International steam-expander test-rig reference

Weerasinghe and Hounsham (2017), *Small Engines as Bottoming Cycle Steam Expanders for Internal Combustion Engines*, tested 5.23 cc reciprocating and 4.97 cc Wankel engines as steam expanders on a custom table-top dynamometer. The bench was adapted from a model-makers' lathe: the engine output shaft was coupled inline through a torque transducer; a 400 W DC motor could motor or absorb power; an optical encoder supplied pulse-per-revolution, direction, and crank-angle signals; and National Instruments data acquisition/LabVIEW synchronized torque, speed, pressure, temperature, and valve-control signals. Steam inlet/outlet/cylinder pressures used piezoelectric sensors; temperatures used K-type thermocouples. Condensate collected on electronic scales gave mass flow from mass versus time. Because exhaust steam was wet, the authors used an electrically powered reheater-based steam-quality analyzer; pressure and temperature alone could not identify the wet-steam state. The steam tests used a regulated industrial-boiler supply at 10 and 15 bar (15 bar was the highest test pressure); a statement that optimum supply pressure is around 30 bar is not a tested operating point and must not be adopted as a design target. The paper describes reciprocating expanders as high-torque and relatively simple, with low operating speeds, and notes small-engine endurance/reliability concerns. The test engines were under 6 cc, so the rig is a method precedent, not a directly scalable power specification.

**Method implication:** The preferred measurement is direct inline torque plus encoder/tachometer. A reaction-arm brake with a calibrated load cell is a lower-cost alternative if its uncertainty is adequate. The study supports the need to distinguish actual shaft power from steam-side enthalpy-drop estimates and to avoid calculating engine efficiency unless exhaust steam state/quality is known. Keep rotational-speed units explicit: use (P=2\pi NT) when (N) is revolutions per second, or (P=2\pi NT/60) when (N) is rpm. Do not copy the paper's equation typography without checking the speed unit.

Source: Weerasinghe, R., and Hounsham, S. (2017), Journal of Combustion, Article ID 1742138, https://doi.org/10.1155/2017/1742138 (full open-access article).



### Authenticated small steam-engine / rope-brake precedent — Universiti Sains Malaysia (2017)

Mark Selvan A/L Anthony Rogers Louis (2017), *Performance of Micro Steam Engine*, BEng (Mechanical Engineering) project report, School of Mechanical Engineering, Universiti Sains Malaysia. Official institutional repository record: https://eprints.usm.my/53848/; full 27-page report: https://eprints.usm.my/53848/1/Performance%20Of%20Micro%20Steam%20Engine_Mark%20Selvan%20%20Anthony%20Rogers%20Louis_M4_2017.pdf. The report describes an LPG-fired 7.5 L vertical fire-tube boiler (stated maximum operating pressure 10 bar), a Yoshitake GD-45P pressure regulator, a two-stroke Micro Wobbler reciprocating steam engine, and a leather rope-brake dynamometer with two weighing scales. It varies engine inlet pressure (3.0–4.5 bar) and applied load (about 0.15–0.30 N), uses a tachometer to hold approximately 1000 rpm, calculates brake torque from the difference between the two scale forces times the effective radius, and calculates brake power from torque and rpm. The report states a highest brake power of 4.35 W at 4.5 bar and 0.2942 N; it estimates steam flow from boiler-water-level change and reports about 6 kg/h maximum. The source demonstrates a small reciprocating steam expander with a rope-brake/load measurement chain, but it is LPG-fired and does not test WCO, WCO preheating, controlled burner-inlet temperature, or an auxiliary-inclusive WCO-to-shaft boundary. It is a methodology precedent only, not a core RRL row or a design/pressure rating to copy. The report does not establish traceable calibration, a measurement uncertainty budget, independent-run repeatability, or a complete auxiliary-energy boundary; do not reuse its numerical efficiency claims or treat 4.35 W as a target.

**Engineering implication:** This is a closer mechanical test-rig precedent than a generic steam-plant catalogue: it demonstrates a small reciprocating steam engine loaded by a rope brake, with torque inferred from two force readings and an effective radius and brake power calculated from torque and speed. It supports keeping a reaction-arm/rope-brake arrangement in the candidate design set. It does not validate the proposed low-range load-cell chain; the present study must specify a calibrated force sensor, measured perpendicular arm, alignment, tare/zero procedure, uncertainty, brake heat rejection, and repeatable load-control rule. Its 10 bar boiler rating and 3–4.5 bar test points are source-specific and must not be copied as project design pressures. Its 4.35 W output is a reported result, not a target or scalable design basis.

### Preliminary preferred architecture (not yet frozen)

A **single-cylinder reciprocating steam engine with a mechanical brake dynamometer** is the leading candidate over an impulse turbine for this project. Reasons: the shaft speed is lower than a typical small impulse rotor, the torque is more amenable to direct brake measurement, and commercial educational rigs already demonstrate a spring-balance/weight brake arrangement. The ESSOM TH120 specification reports approximately 7 W mechanical output at about 2000 rpm with a mechanical brake dynamometer; the Kinetics TH23 reports a 5 W double-acting reciprocating engine. These are feasibility references only, not target specifications.

The 7 W / 2000 rpm reference corresponds to only about 0.033 N·m. A reaction-arm brake with a short, accurately measured lever arm and a low-range calibrated load cell may be more practical than a general-purpose in-line torque transducer. A reduction stage may be considered only if direct low-range torque measurement proves impractical. In that case, place torque and speed sensors on the expander side of the reduction or independently characterize the transmission efficiency and report brake-side delivered power separately. Do not label power measured after an uncharacterized reduction as expander-shaft power. A pilot sizing calculation must establish whether the chosen output is large enough for reliable measurement and the intended mechanical demonstration.

For a **50 mm effective reaction arm**, the corresponding load-cell force is approximately 0.48 N at 5 W/2000 rpm, 0.67 N at 7 W/2000 rpm, 2.39 N at 25 W/2000 rpm, and 4.77 N at 50 W/2000 rpm. A 5 W engine at 1200 rpm gives about 0.040 N·m and 0.80 N on the same arm. These are sizing examples, not a target output. The load cell should be selected so its calibrated force range covers the maximum brake reaction with overload margin and its resolution/uncertainty is small relative to the minimum expected reaction force. A generic 50–100 N load cell would likely be unnecessarily insensitive for a 5–7 W engine; a low-range 0–5 N or 0–10 N sensor may be more appropriate, subject to actual accuracy, creep, temperature, and calibration data.

**Preliminary recommendation:** use a reciprocating engine and a reaction-arm brake/dynamometer as the default design path; retain an impulse turbine only if a verified available unit offers a materially better output/measurement/safety envelope. Do not copy the 4 bar or 5 kg/cm² reference operating pressures. The actual pressure must be derived from the selected engine and a qualified pressure-vessel design review.

**Superseded preliminary target recommendation — retained for provenance only:**

The earlier 50 W minimum / 50–90 W envelope was a preliminary recommendation based on commercial educational-engine and institutional-trainer comparisons. The researcher has since replaced that fixed target with a different optimization objective: **maximize the highest defensible sustained brake/shaft power permitted by the complete budget, verified equipment, and safe operating envelope**. Do not use 50 W as a minimum, 90 W as a target, or linear steam-consumption extrapolations as a sizing basis.

### Current optimization constraints (issue #16)

- Absolute all-in project ceiling: **₱40,000**.
- Budget safety factor: **2×**.
- Conservative interpretation pending clarification: complete base-case all-in estimate ≤**₱20,000**, so the 2× risk-adjusted estimate remains ≤₱40,000.
- Count fuel characterization, calibration, transport, fabrication, consumables, inspection, safety services, and all other project costs inside the base-case estimate before applying the factor.
- Maximize power only among configurations that meet pressure-equipment/legal safety, burner/combustion safety, shaft guarding, overspeed protection, brake heat rejection, calibrated measurement, and institutional permission constraints.
- No unverified EARIST asset, unapproved burner retrofit, or unpriced pressure component may be treated as free.

### Formal constrained power objective

The researcher's instruction is an optimization objective, not a predetermined wattage:

\[
\max_{e,\,u\in\mathcal{U}_e}\; \overline{P_b}(e,u)
\qquad
P_b(t)=\frac{2\pi N(t)T(t)}{60}
\]

where \(e\) is a verified expander candidate, \(u\) is its controlled operating/load condition, and \(\mathcal{U}_e\) is the candidate's safe continuous operating envelope. The selected point is the highest defensible **sustained** measured shaft power, not a transient peak or nameplate maximum.

The optimization is subject to all of the following hard constraints:

1. **Cost:** complete base-case all-in cost \(C_{base}\leq ₱20{,}000\), with risk-adjusted cost \(2C_{base}\leq ₱40{,}000\). Count facility/service fees, characterization, calibration, transport, fabrication, consumables, inspection, safety services, and all other project costs. A resource is zero-cost only after written/recorded in-kind access is confirmed.
2. **Expander envelope:** speed, torque, inlet pressure/temperature, exhaust condition, steam demand, lubrication, and duty duration remain within verified continuous ratings or a qualified approved pilot envelope. Vendor educational ratings are not substituted for a map of the actual unit.
3. **Boiler/steam supply:** the boiler's verified capacity and approved operating envelope must sustain the selected expander point without unmeasured or uncontrolled pressure/level excursions. The required steam-consumption map must come from manufacturer data or qualified measurement.
4. **Brake/load:** the brake can continuously absorb the selected power with engineered heat rejection, guarding, coupling/shaft containment, and overspeed protection. A nominal brake rating alone is insufficient.
5. **Measurement:** torque and speed ranges, calibration, resolution, sampling/synchronization, and combined uncertainty must support the intended treatment comparison. The minimum resolvable treatment effect must be considered before choosing the operating point.
6. **Experiment control:** the same declared brake-control rule is applied across WCO-temperature treatments; WCO mass flow and other controlled conditions remain within predeclared tolerances. Auxiliary electrical loads inside the boundary are measured.
7. **Permission and safety:** institutional authorization, licensed PME design responsibility, and applicable DOLE/code/inspection/permit requirements are satisfied before fabrication or operation.

For synchronized time-series data, calculate instantaneous brake power \(P_b(t_i)=2\pi N(t_i)T(t_i)/60\) at each matched sample and then calculate the steady-state run mean. Do not automatically multiply separately averaged torque and speed when both fluctuate, because \(\overline{NT}\) need not equal \(\overline{N}\,\overline{T}\). If the acquisition system cannot synchronize the channels, document the resulting approximation and its effect on uncertainty.

**Current result:** No numerical maximum can be stated until issue #15 verifies an accessible expander/boiler/brake chain and its continuous torque-speed/steam-consumption envelope. The current cost evidence also does not demonstrate that any purchased-apparatus configuration fits the ≤₱20,000 base-case limit. If the feasible set is empty, the correct optimization result is **infeasible under current constraints**, followed by a documented facility/scope pivot—not a relaxed safety or measurement constraint.

### Required derivation sequence

1. Obtain the actual EARIST facility inventory/access response (issue #15) and verify any trainer's model, operating condition, permitted fuels/retrofits, pressure/temperature envelope, expander type, steam-flow/consumption data, brake/load system, instruments, calibration status, and booking conditions.
2. Identify which safe, permitted system components are genuinely available in-kind. Do not infer delivery or access from the FY2023 procurement plan.
3. Build a complete bill of materials and service-cost estimate using dated quotes. Apply the 2× factor to the complete base estimate, not only the purchased hardware.
4. For each viable expander/load candidate, establish its verified continuous torque-speed envelope and steam-consumption map. If the map is unavailable, use only a qualified, approved pilot measurement; do not scale the 5 W/7 W trainer data linearly.
5. Calculate brake power from directly measured torque and speed, P = 2πNT/60. Select the highest continuous operating point that retains measurement resolution/uncertainty, safe brake heat rejection, and the complete budget margin.
6. If no configuration achieves a defensible, safe shaft output under the ≤₱20,000 base-case / ≤₱40,000 risk-adjusted limit, report the concept as infeasible under the current constraints and propose a documented facility/scope pivot. Do not compromise safety or data validity.

The selected rotational rheology service is currently unpriced. Known-price non-rheology services plus three M-145 paired atomizer-inlet moisture checks are provisionally ₱11,250 before reserve / ₱12,937.50 with a 15% reserve; this excludes the required WCO rheology quote and is not a complete test or project budget. The previous D445-based three-point, trimmed, and expanded estimates are superseded. ITDI must confirm a WCO-suitable multi-speed protocol, geometry/spindle, temperature control, shear-rate coverage, sample conditioning/quantity, calibration, reporting basis, fee, and turnaround. The ₱450/sample moisture-check allowance also remains provisional pending confirmation of method suitability and per-sample pricing. These are planning allowances, not mandatory service bundles: determine the minimum valid characterization/calibration package with the laboratory and use verified in-kind calibrated instruments where available. The earlier 50 W / 50–90 W recommendation is therefore **superseded**, not approved.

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
- **PNS/BAFS 397:2024**, internal-combustion engine methods of test, requires regular calibration/physical checks of test instruments and describes stabilized dynamometer-based testing with torque and speed readings. It does not prescribe torque or speed accuracy values. Its scope is agricultural/biosystems reciprocating internal-combustion engines up to 20 kW, not a steam expander. Use it as a procedure-level adjacent reference only. Source: https://amtec.uplb.edu.ph/wp-content/uploads/2025/01/PNS-BAFS-397-2024-Internal-Combustion-Engine-%E2%80%94-Methods-of-Test.pdf

**Provisional instrument-performance target:** use a scale/accuracy of 1% of measured value or better for torque and rotational speed, informed by PNS/BAFS PABES 302:2020. This is an adapted project target, not a direct requirement for a steam expander. Do not conflate instrument accuracy with combined measurement uncertainty: calculate the latter separately from calibration, resolution, repeatability, drift, alignment, effective-arm geometry, synchronization, and other material contributors. If the target is not achievable at the selected low torque/speed range, report actual instrument performance and uncertainty, then assess whether the smallest practically meaningful treatment effect remains resolvable before finalizing the design.

## 8. Safety and regulatory hold points

- The boiler/steam vessel and all pressurized lines, valves, fittings, and instruments require a qualified design/code determination and the applicable DOLE/PME review before fabrication or operation.
- Select pressure and temperature from the expander's verified operating envelope and a professionally reviewed boiler design. No numerical operating pressure is assumed in this plan.
- Provide independent overpressure protection, pressure indication, an independent high-pressure limit/shutdown device separate from the normal pressure controller, pressure-rated boiler water-level indication, an independent low-water cutoff with fail-safe fuel shutdown, safe feedwater control, flame supervision, emergency fuel shutoff, and documented shutdown procedure. Do not rely solely on the feedwater pump or PLC for low-water protection. Route boiler safety-valve discharge, steam-expander atmospheric exhaust, blowdown, and vents to safe locations away from personnel; have the responsible PME/manufacturer review discharge-line sizing, supports, drainage, termination, and any backpressure imposed on relief devices. Prevent discharge restrictions and scald hazards from hot steam/condensate. Provide independent preheater overtemperature protection and a fail-safe fuel shutoff; do not rely on the controller setpoint alone.
- Guard the shaft, coupling, flywheel, brake, and all rotating parts. Provide overspeed protection and a containment plan for rotor/flywheel failure.
- Manage brake heat and any cooling-water circuit; protect against hot condensate and live-steam discharge.
- Capture combustion gases, vapors, and mists at source and route exhaust to a safe discharge location that does not expose occupied work areas or air intakes. If the selected burner/boiler requires controlled or negative furnace draft, maintain and record the manufacturer/PME-approved pressure band with a suitable low-range differential-pressure instrument; stop on loss/reversal of required draft. Include the real power of any separate induced-draft/exhaust fan or powered draft-control device in the steady-state auxiliary boundary; do not double-count a fan already included as the combustion-air blower. For indoor or near-occupied testing, obtain OSH-professional approval of general/local ventilation and workplace-exposure monitoring; use calibrated CO/other contaminant measurements where warranted and define stop/evacuation criteria against applicable limits. Do not operate if exhaust capture or ventilation fails.
- No pressure-vessel fabrication, pressure test, or firing test before the regulatory and professional hold points are cleared.

## 9. Acceptance criteria before the manuscript is revised

1. Expander type and actual candidate unit are selected and its pressure/temperature/speed envelope is documented.
2. A mechanically controllable shaft load is selected and its torque/speed measurement ranges are suitable.
3. Torque and speed instruments have a traceable calibration/verification method and an uncertainty budget.
4. The same predeclared brake-load sequence, stabilization criteria, and control rule can be reproduced at every WCO-temperature treatment.
5. The system boundary includes every external auxiliary load and the steam/condensate mass balance is defensible.
6. The revised research gap survives comparison with Saputra (2015), the WCO boiler/power-generation patent records, and Indonesian mini-PLTU/steam-engine projects.
7. PME/DOLE and adviser/statistician review gates are documented.

Until these criteria are met, this file is a candidate plan—not a final apparatus specification or evidence of validated shaft-power capability.


### Recent wet-steam expander test-stand comparator — Zima et al. (2026), not a design target

**Zima, W., Cebula, A., Morański, K., and Cisek, J. (2026).** “Simulation and Experimental Testing of Waste Heat Utilisation for Electricity Generation Using a Rotary Blower Driven by Wet Steam.” *Energies*, 19(20), 4799. Published 11 October 2026. DOI: https://doi.org/10.3390/en19204799. [Full open-access article](https://www.mdpi.com/1996-1073/19/20/4799).

The paper builds a wet-steam test stand around a 700 kg/h, 1 MPa nominal oil-fired boiler and a commercial Roots blower operated in reverse as an expander. It injects feedwater into saturated steam and reports expander-inlet conditions of approximately 2–2.8 bar(g), 425–500 kg/h wet-steam flow, and quality 0.70–0.83. The measured generator-terminal output is approximately 70–130 W. For a representative point, the authors estimate about 19 W of auxiliary electrical demand (injection-water, condensate, and cooling-water pumps), reducing 71.5 W gross electrical output to about 52.5 W net; the reported boiler thermal input is 228.3 kW. The test stand reaches steady state after roughly 30 minutes of measurement following a longer warm-up.

**Critical measurement limitation:** The study does not directly measure expander shaft torque. It measures generator speed and terminal electrical power, then calculates generator-shaft power using a generator-efficiency curve and calculates expander performance using an assumed 80% mechanical efficiency. The authors explicitly list adding a torque-measurement system as future work. Auxiliary pump consumption is estimated rather than directly metered. Thus its shaft-power values are indirect estimates, not a brake/dynamometer measurement. Its steam-quality method is also an indirect mass/energy calculation using saturated-steam flow, injection-water flow, and calculated condensate; it is not a direct calorimeter result.

**Disposition:** Retain as a recent internal methods/feasibility comparator, not a WCO prior-art source or core RRL entry. It reinforces the need for direct torque × speed measurement and measured auxiliary power in the present project. Do not transfer its 700 kg/h boiler, 2–2.8 bar(g), wet-steam flow/quality, or 70–130 W generator output as design targets; the rig is much larger, uses fuel oil, and employs an indirect generator-based measurement chain. No manuscript or bibliography change is made.


**M-160 steam-side balance correction (3 December 2026):** The expression ṁ_s(h_s−h_fw) is only a conditional enthalpy-rise indicator, not a general boiler heat-transfer rate. Where blowdown, vents, drains, leaks, or inventory changes are material, use the full boiler water/steam control-volume balance; omit the derived rate if mass balance does not close. Direct shaft power remains torque × speed.
