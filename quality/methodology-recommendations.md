# Methodology hardening recommendations

**Status:** Candidate methods only. These recommendations are not approved design specifications. The researcher has selected measured mechanical shaft power as the useful output and excluded an electrical generator; see `engineering/shaft-power-measurement-plan.md`. Confirm feasibility, standards applicability, and safety with the adviser, laboratory, DOLE Regional Office, and a licensed Professional Mechanical Engineer (PME) before incorporating them into the formal methodology.

## 1. Fuel mass-flow control

Burner-inlet WCO temperature is the sole independent variable. Fuel **mass-flow rate** must therefore remain at a defined target across all temperature treatments. Measuring total fuel consumed after a run does not prove that flow was controlled during the run.

A practical candidate for a small prototype is a WCO-compatible positive-displacement metering pump with variable-speed drive, a reservoir mounted on a calibrated load cell, and PLC/PID feedback based on the rate of reservoir mass loss. Independently verify average mass flow gravimetrically over each steady-state interval. Calibrate the pump/controller at the actual treatment temperatures and operating pressures because viscosity and volumetric efficiency change with conditions.

A Coriolis mass-flow meter is a more direct option if available and suitable for the flow, viscosity, temperature, and pressure, but cost may make it impractical. Do not substitute timed solenoid pulsing for continuous mass-flow control without validating its time-averaged delivery and combustion stability. Asmoro et al. (2025) used timed solenoid dosing; that is a comparator, not proof of constant flow.

Set the allowable mass-flow deviation before testing, based on instrument uncertainty and the smallest practically meaningful treatment effect.

## 2. Steam mass flow and thermodynamic state

### Candidate steam-quality measurement: combined separating and throttling calorimeter

A pressure-temperature pair identifies the steam state only when the state is single-phase or superheated. In the two-phase region, pressure and temperature are linked by saturation and do not identify dryness fraction. Do not assume dry saturated steam.

If wet steam is possible, the candidate method is a representative steam sample through a **separating calorimeter followed by a throttling calorimeter**:

1. Extract a representative sample through a properly designed sampling probe from the steam line. The sample branch, valves, fittings, separator, throttle, pressure instruments, and drains must be rated for the maximum design pressure and temperature, and reviewed by the responsible PME. Insulate the sample path to limit heat loss.
2. The separator removes a portion of entrained liquid. Collect and weigh the separated liquid mass, $m_l$.
3. Pass the remaining sample through an insulated throttling restriction. Measure absolute pressure immediately upstream of the throttle, $p_s$, and downstream pressure and temperature, $p_t$ and $T_t$. The throttling process is treated as approximately isenthalpic only when heat/work and kinetic/potential-energy changes are negligible.
4. Confirm that the downstream state is measurably superheated. A technical ENEA report recommends at least 5 °C superheat for confidence in a throttling-calorimeter reading; the project's acceptance margin must be set from the actual sensor uncertainty and operating range. If the downstream sample remains saturated or wet, its enthalpy is not identifiable from pressure and temperature and the throttling result is invalid.
5. Obtain $h(p_t,T_t)$, $h_f(p_s)$, and $h_{fg}(p_s)$ from IAPWS-IF97. The quality of the partially dried stream is:
   \\[x_t = \\frac{h(p_t,T_t)-h_f(p_s)}{h_{fg}(p_s)}\\]
6. Condense and weigh the vapor stream leaving the separator, $m_v$. Reconstruct the quality of the original sample:
   \\[x_{main}=\\frac{m_v}{m_v+m_l}x_t\\]
7. Repeat representative samples and include separator carryover, sample representativeness, heat loss, mass measurement, pressure, temperature, and steam-property uncertainty in the quality uncertainty budget.

A throttling calorimeter alone is acceptable only if the outlet is demonstrably superheated. A separating calorimeter alone can be biased by incomplete droplet separation. If the combined arrangement is impractical or cannot meet its uncertainty requirement, select another validated calorimetric method or redesign the steam outlet to a verified superheated state. Do not infer quality from boiler pressure alone. This candidate method is based on the ENEA technical report's discussion of separating, throttling, and combined calorimeters (Rozzia et al., 2011, pp. 89–93).


Steam mass flow may be measured with a calibrated steam meter suitable for the expected pressure, temperature, and quality, or by complete condensate collection. If condensate collection is used, demonstrate that all steam is captured and condensed, and quantify losses and collection delay.

The useful steam-energy rate is:

```
Q̇_s = ṁ_s (h_s − h_fw)
```

The steam enthalpy must correspond to the measured state:

- For verified superheated steam, use measured pressure and temperature with IAPWS-IF97.
- For saturated wet steam, pressure and temperature alone do not determine quality. Use a suitable validated calorimeter (for example, a separating/throttling arrangement where appropriate to expected quality and pressure) or another accepted steam-quality method.
- If quality or superheat cannot be established, do not calculate a steam-energy numerator or claim boiler/expander subsystem efficiency from pressure and temperature alone. The primary fuel-to-shaft efficiency remains calculable from measured brake power, WCO mass flow, LHV, and auxiliary electrical power; steam-side efficiency is a separate optional secondary result.

Choose the calorimeter only after the target pressure and expected steam condition are defined.

## 3. Overall system energy boundary

The primary system boundary is now fuel-to-shaft:

```
η_fuel-to-shaft = P_brake / (ṁ_f LHV_WCO + ΣP_aux)
```

where brake power is measured from shaft torque and speed. Steam-energy rate may be reported as a supporting boiler/expander input only when steam flow and thermodynamic state are measured defensibly. Do not call the steam enthalpy rate the final useful output.

Include all external electrical loads inside the declared boundary: WCO preheater (if electrically heated), fuel pump, combustion-air blower, feedwater pump, ignition, PLC, and material control electronics. Use a true-power analyzer during each steady-state trial; do not substitute nameplate ratings or infer AC power from current alone without accounting for power factor and waveform.

Draw a system-boundary diagram and identify all energy inputs, useful outputs, losses, blowdown, and accumulation. Define steady-state acceptance so transient heat stored in the boiler and metalwork is not misreported as steady output. Do not double-count recovered exhaust heat as an external input.

Asmoro et al. (2025) is a useful comparator: it reports WCO-stove electrical consumption separately from its fuel-only thermal-efficiency calculation. The proposed study's distinction must be a clearly defined net system boundary, not merely collecting an electrical-power reading.

## 4. WCO characterization: candidate tests and applicability

Use one traceable WCO source and characterize the actual batch used. Candidate tests:

| Property | Candidate method | Applicability caution |
|---|---|---|
| Density / relative density | ISO 6883 or AOCS Cc 10c-95 | Measure at a stated reference temperature; if volumetric pumping is used, characterize density over the operating temperature range. |
| Viscosity | Calibrated capillary or rotational viscometer over the actual treatment-temperature range | ASTM D445 is scoped to liquid petroleum products and primarily Newtonian behavior. Do not claim direct compliance for raw WCO without confirming suitability. Report instrument, temperature, shear rate where relevant, and repeatability. |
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

Do not copy the 350–390 °C settings used in Wirawan et al. (2017). That paper cites a flash-point value below its preheater test range, and that value is not a characterization of the present WCO batch.

Select T1–T3 only after measuring viscosity as a function of temperature, characterizing moisture/solids/acid value/HHV-LHV/flash point, confirming the safe operating envelope with a licensed PME, and checking that the preheater, pump, seals, hoses, nozzle, sensors, and pressure equipment are rated for the conditions. Run preliminary tests to establish stable combustion and temperature control.

Flash point alone is not a complete safety limit. Assess hot surfaces, vapor spaces, atomized droplets, leakage, ignition sources, and pressure. Set an engineering safety margin and stop conditions before assigning treatment levels.

## 6. Experimental design and statistical plan

- Use pilot data to estimate variance for brake/shaft power and fuel-to-shaft efficiency.
- Define the smallest practically meaningful treatment difference before calculating sample size.
- Select replicate count using power analysis; do not assume three runs are sufficient.
- Randomize treatment order. If test day, WCO batch, or apparatus startup varies materially, consider blocking and include the block in the analysis.
- Define steady-state acceptance criteria before each trial.
- Keep feedwater inlet condition, boiler pressure/setpoint, water level, air supply, and fuel mass-flow target controlled or measured.
- Pre-specify the two primary outcomes, statistical model, assumption checks, multiple-comparison correction, and treatment of failed runs.
- Report effect sizes and confidence intervals alongside p-values, plus individual trial data.

## 6A. Sample-size sensitivity for two primary outcomes (illustrative only)

The revised study has two primary outcomes: brake/shaft power and overall fuel-to-shaft efficiency. For conservative planning, use a Bonferroni per-outcome significance level of $\\alpha=0.025$ to keep the family-wise Type I error at or below 0.05 across the two primary hypotheses. The final analysis may apply the less-conservative Holm step-down adjustment, but the power calculation should not assume that both outcomes will be powered at the unadjusted 0.05 level.

For a balanced one-way fixed-effects ANOVA with three independent groups, the following approximate per-group sample sizes achieve at least 80% power at $\\alpha=0.025$ for the stated Cohen's $f$ values:

| Cohen's $f$ | Independent runs per group for 80% power | Power at 3 runs/group | Power at 5 runs/group |
|---:|---:|---:|---:|
| 0.25 (medium) | 63 | 0.041 | 0.062 |
| 0.40 | 26 | 0.068 | 0.133 |
| 0.50 | 17 | 0.097 | 0.209 |
| 0.60 | 12 | 0.134 | 0.307 |
| 0.80 (large) | 8 | 0.238 | 0.548 |

These values use the noncentral-$F$ distribution with numerator degrees of freedom 2, denominator degrees of freedom $3(n-1)$, and noncentrality parameter $3nf^2$. They assume independent observations, balanced group sizes, approximately normal residuals, and a common within-group variance. They are planning sensitivities, not a sample-size prescription.

Use pilot data to estimate the variance of each primary outcome and define a practically meaningful difference before selecting the final replicate count. Calculate the required sample size separately for brake/shaft power and overall fuel-to-shaft efficiency; the final per-group count must satisfy the more demanding of the two calculations. If blocking, unequal variance, repeated measures, or a different statistical model is required, recalculate power for that design rather than reusing this table.

Three to five runs per temperature are suitable for apparatus shakedown, not as a default confirmatory sample. If resources cannot support the powered sample, explicitly classify the work as exploratory and emphasize estimates, confidence intervals, and limitations rather than treating a nonsignificant result as evidence of no effect. The adviser/statistician must approve the final sample-size and multiplicity plan before definitive data collection.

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


The uncertainty framework is [JCGM 100:2008](https://doi.org/10.59161/JCGM100-2008E) and its [2026 amendment on nonlinearity in measurement models](https://doi.org/10.59161/PPDI3267), both published by the BIPM/JCGM. The framework does not replace an instrument-specific uncertainty budget.

## 10A. Trial independence and water mass balance

Define an independent trial as a separate startup–steady-state–shutdown cycle after the apparatus returns to a documented starting condition (boiler water inventory, thermal condition, fuel-line state, and control settings). Randomize treatment order. If test day, batch, or startup sequence creates systematic variation, use blocking or an appropriate mixed model rather than assuming all observations are independent.

For each run, close the water/steam mass balance:

```
m_feedwater = m_condensate/steam + m_blowdown + m_vented/leaked + Δm_boiler_inventory
```

This is a measurement check, not a claim that every term is useful output. Blowdown, venting, leakage, and inventory changes must be measured or bounded. Condensate mass equals generated steam mass only when capture and condensation are demonstrably complete and other water exits are accounted for.


## Regulatory clearance gate — pressurized steam vessel

The proposed system's intended closed-vessel generation of steam above atmospheric pressure by combustion appears to meet the definition of a steam boiler in DOLE Rule 1161(1). Rule 1162(1) states that no boiler may be installed or operated without a permit; Rule 1162(3) sets an application route for locally fabricated boilers, and Rule 1162.01 adopts the latest revision of the listed construction/inspection standards, including ASME BPVC. Rule 1162.02 inspection/testing provisions were amended by DOLE Department Order No. 74-05. The exact category and approval route for the student prototype remain for DOLE and a licensed PME to determine.

**Mandatory hold point:** Before fabricating or operating any pressure-containing steam vessel, obtain written guidance from the DOLE Regional Office and professional determination of the applicable code, design category, permit, inspection, and test requirements. Do not presume an exemption based on small scale, low pressure, or academic use. A homemade pressure vessel or a successful informal leak test is not an acceptable substitute for regulatory clearance and code-compliant engineering review.


## Steam quality and LHV measurement requirements

- Pressure and temperature at saturation do not determine wet-steam quality. The protocol must use a suitable calorimeter or validated mass/energy method if wet steam is possible; do not assume dryness fraction $x=1$.
- If the facility cannot determine steam quality, the researchers must revise the measurement/energy-balance method or explicitly limit the efficiency claim.
- Deriving LHV from HHV requires measured elemental hydrogen content and moisture on a consistent basis. Add CHNS/O analysis (or another validated hydrogen-content method) to feedstock characterization; do not calculate LHV from an assumed literature hydrogen fraction.


## Flash-point interpretation and preheat limit

Flash point is a flammability indicator under a specified test method; it is not by itself a safe maximum WCO operating temperature. Set the three burner-inlet treatment temperatures only after the feedstock's closed-cup flash point, vapor-generation risk, hot-surface/ignition exposure, oxygen ingress, pressure, pump/seal/line material compatibility, and the qualified PME/process-safety review have been considered. Do not define the maximum setpoint as simply “below flash point.”


## 11. Shaft-power measurement for the revised mechanical end-use

The researcher has selected mechanical shaft output under an applied load as the useful end-use and excluded a generator. The candidate architecture and measurement equations are maintained in `engineering/shaft-power-measurement-plan.md`.

Measure torque directly with a calibrated in-line torque transducer, or measure the reaction force of a brake/dynamometer using a calibrated load cell and a known perpendicular arm length:

```
T = F r_perp
P_brake = 2*pi*N*T/60
```

where (F) is reaction force, (r_perp) is the effective moment arm, (N) is shaft speed in rpm, and (T) is torque in N·m. The load-setting/control rule must be the same across WCO-temperature treatments. Select a single feasible load point during pilot testing; a full load-speed map would introduce another experimental dimension and is not part of the current one-factor design. Size the torque transducer or reaction-arm load cell from the expected torque range, not from generic laboratory availability. Commercial teaching engines are only about 5–7 W at roughly 1200–2000 rpm (approximately 0.03–0.04 N·m); at a 50 mm reaction arm this produces only about 0.5–0.8 N. A standard 50–100 N load cell may therefore be too coarse. Verify range, resolution, accuracy, creep, temperature sensitivity, calibration, and overload margin against the actual expander output.

Overall fuel-to-shaft efficiency is:

```
eta_fuel-to-shaft = P_brake / (m_dot_f * LHV_WCO + sum(P_aux)) * 100%
```

The external auxiliary boundary must include the preheater, blower, fuel/feedwater pumps, ignition, controls, cooling-water pump, and any other included load. Steam enthalpy flow is a supporting intermediate-energy measurement, not the final useful output. A separate expander efficiency must not be claimed unless steam mass flow, inlet/exhaust state, and mass/energy boundary are all measured defensibly. Weerasinghe and Hounsham (2017, DOI 10.1155/2017/1742138) provide a directly relevant small-steam-expander test-rig precedent using an inline torque transducer, optical encoder, pressure/temperature sensors, and condensate weighing. They also show that wet exhaust requires a steam-quality method beyond pressure/temperature alone. Use this as a method reference, not as a source for WCO fuel or a pressure design target.

The engine type, brake/dynamometer type, rated pressure, speed, and torque range remain open. Do not select pressure from the research gap; derive it from the chosen expander and a qualified design/code review. Shaft guarding, brake heat rejection, overspeed protection, and condensate/live-steam hazards are mandatory design considerations.


## Philippine standards as measurement-quality benchmarks (not direct compliance)

PNS/BAFS PABES 302:2020 (four-wheel tractor methods of test) lists Prony brake as a dynamometer option, requires instruments to be checked/calibrated by the official testing agency, and specifies 1% of measured value for torque and rotational speed plus 1 °C for temperature in its accuracy table. PNS/BAFS 397:2024 (internal-combustion engine methods of test) specifies torque accuracy ±1% and speed ±0.5% of measured value. Neither standard covers a steam expander; cite them only as Philippine measurement-quality benchmarks, not as applicable certification or proof of compliance.

For the prototype, target torque uncertainty ≤±1% and speed uncertainty ≤±1% only if the chosen low-range brake/load cell and speed sensor can achieve it. Calibrate the complete measurement chain, report resolution and traceability, and calculate combined uncertainty. If the target cannot be achieved at the selected expander's low torque/speed, report the actual uncertainty and redesign the measurement range rather than claiming compliance.
