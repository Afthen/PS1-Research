<!-- authored-by:assistant -->

# Project Study 1 — Chapters I–III defense study guide

**Prepared for:** 9 December 2026 proposal defense / final examination  
**Working manuscript:** `manuscript/revised_proposal.typ` on `defense-ready-chapters-123`, source commit `b28645eda8768dcca04e081f17e131fcf47d1fda`  
**Parent plan:** [#49 — December 9 defense readiness](https://github.com/Afthen/PS1-Research/issues/49)

> This is a learning aid, not a script to memorize. The researchers must understand the reasoning, verify every author-specific statement, and explain the proposal in their own words. Do not claim any fabrication, measurement, facility access, calibration, pilot result, or approval that has not occurred.

## 1. The study in one explanation

The proposal investigates whether changing the **measured temperature of one characterized waste cooking oil (WCO) feedstock immediately before the burner atomizer** changes the mechanical shaft-power performance of an integrated WCO-fired boiler and steam-expander system.

The system would prepare and condition one traceable WCO batch, deliver it at a controlled mass-flow rate, atomize and combust it, transfer heat to water in a boiler, expand the steam through a mechanical expander, and apply a brake/dynamometer load. The useful output is **mechanical power measured directly at the expander shaft**, not generator electricity or an estimate from steam enthalpy.

At each of three feasible WCO temperature levels, the same brake-load sequence would be used to build a shaft-power-versus-load map. The primary result is the highest valid sustained shaft power in the approved continuous operating envelope. The secondary result is system-input-to-shaft efficiency at the corresponding maximum-power point. That efficiency includes every fuel still being consumed, the real electrical power of included auxiliaries, and any external thermal input crossing the system boundary.

The study does not claim that the integrated waste-oil steam-power architecture is new. The researchers establish a narrower empirical contribution: the controlled relationship between **atomizer-inlet temperature of raw WCO** and **directly measured shaft-power performance** in this external-combustion boiler/steam-expander arrangement, with a synchronized all-input energy boundary.

## 2. Why this project, and what is not being claimed

### The actual engineering problem

WCO is not a uniform, ready-to-use fuel. Its density, viscosity, moisture and residual solids affect pumping, filtration, heating, atomization and combustion. Heating can reduce viscosity, but temperature also changes density and may affect the delivered mass flow. A fixed pump-speed or volumetric setting therefore cannot simply be assumed to deliver the same fuel mass at every temperature.

The study treats the fuel circuit, burner, boiler, steam expander, mechanical load and measurement chain as one coupled engineering system. It asks whether changing one controlled fuel condition changes the measured mechanical output of that complete system.

### The research gap — say it precisely

Do **not** say:
- “No one has ever used WCO in a boiler.”
- “No one has ever preheated WCO.”
- “No one has ever built a waste-oil steam engine.”
- “Our machine is the first of its kind.”
- “There is no related Philippine research.”

The prior-art review acknowledges WCO preheating and atomization, pressurized WCO combustion, WCO-related steam production, waste-edible-oil boiler/fuel-conditioning disclosures, preheated diesel/WCO engine studies, and patents describing waste-oil/WCO external-combustion steam-power architectures.

A defensible explanation is:

> “We are not claiming novelty for the general system or for WCO preheating. Our proposed contribution is narrower: we will measure how the actual WCO temperature immediately before the atomizer affects the shaft-power-versus-load performance of a WCO-fired boiler/steam-expander system, while directly measuring shaft torque and speed and accounting for all concurrent energy inputs. The contribution is limited to one characterized WCO batch, the selected apparatus and the tested safe operating range. We also disclose the local records that we could not fully authenticate or access.”

The researchers establish this bounded gap from the documented accessible-source audit and defend it during the proposal defense. An authenticated study with the same controlled raw-WCO/atomizer-temperature/direct-steam-expander-shaft measurement arrangement would require reassessing it. Lack of access to a thesis is not evidence that the work does not exist.

### Scope boundaries

- **Fuel:** one traceable commercial WCO source and one characterized batch for the experiment. This is not a multi-feedstock comparison.
- **Fuel preparation:** settling, filtration and controlled dehydration; no biodiesel conversion is included. “Raw WCO” means it remains WCO rather than being transesterified or chemically reformed.
- **Independent variable:** measured bulk WCO temperature immediately upstream of the atomizer.
- **Primary output:** directly measured mechanical shaft power.
- **Secondary output:** system-input-to-shaft efficiency.
- **Excluded:** generator output, unsupported emissions claims, broad environmental/lifecycle claims, population-level conclusions, and performance claims for every type of WCO.

## 3. Chapter-by-chapter understanding

### Chapter I — The Problem and Its Background

You must be able to explain the chain:

1. WCO properties affect fuel handling and atomization.
2. Atomization and combustion determine the heat transferred to boiler water.
3. The boiler produces steam for an expander.
4. The expander produces shaft torque and speed under a mechanical load.
5. Direct torque and speed measurements produce the useful shaft-power response.

The five research questions form a single chain:

| Question | What it asks |
|---|---|
| RQ1 | What are the relevant measured properties of the prepared WCO batch? |
| RQ2 | How do the three achieved atomizer-inlet temperatures change the shaft-power-versus-load map and maximum sustained power? |
| RQ3 | How does system-input-to-shaft efficiency vary across the load map and at each maximum-power point? |
| RQ4 | What supporting responses change: fuel use, steam state/flow, auxiliaries, stability events and exhaust temperature? |
| RQ5 | Which tested temperature gives the greatest valid sustained shaft power, and what efficiency occurs at that point? |

RQ5 is not another experimental factor. It uses the RQ2 and RQ3 maps to identify the best valid tested condition.

### Chapter II — Review of Related Literature and Studies

The core Chapter II review contains **8 Philippine/local and 7 international studies**. The current manuscript bibliography contains **56 entries**, including core studies, standards, textbooks, legal sources, methods references and patent disclosures.

Understand the *role* of each source, not just its title:
- Some sources establish local WCO availability and disposal context.
- Some show WCO combustion, preheating, spray or atomization behavior.
- Some study WCO-related steam production or boiler operation.
- Some show auxiliary electrical consumption must be counted separately from fuel-only thermal performance.
- Some patents defeat claims that the integrated architecture itself is novel.
- Steam-expander studies support the torque/speed measurement method, but are not WCO fuel studies.

A source that is a patent, abstract, catalogue entry, or restricted thesis must not be described as a full experimental study. Numerical values from a different fuel, burner, boiler or engine are not automatically project design inputs.

### Chapter III — Methodology

The proposed experiment is a **single-factor engineering performance-mapping study**. WCO temperature is the one research factor. The same predeclared brake-load sequence is repeated at each temperature to map the system response; load is the operating sequence used to identify the maximum valid point, not a second independently optimized research treatment.

A definitive independent run is a separate startup–steady-state–shutdown cycle after the apparatus returns to documented starting conditions. Several time samples within one run improve the description of that run; they do not become several independent experimental runs.

The proposal does not set numerical T1–T3, boiler pressure, steam rate, load points or run count in advance. These depend on:
- the actual WCO's density and viscosity over the required temperature/shear-rate range;
- the selected pump/filter/line/nozzle capability and validated mass flow;
- the actual expander's verified steam-consumption and continuous operating map;
- sensor range, calibration and treatment-temperature resolution;
- qualified professional safety review and the approved operating envelope;
- pilot repeatability and the available budget.

Copying temperature or pressure values from another fuel/system would not be a defensible design decision.

## 4. The proposed apparatus — know the function of every stage

| Stage | Purpose | What must be known or measured |
|---|---|---|
| WCO storage and preparation | Establish one traceable, homogenized batch. Settle, filter and dehydrate it consistently. | Batch identity, masses, preparation, moisture/solids and measured properties. |
| Pump and fuel circuit | Deliver WCO to the atomizer at the same target mass flow at all temperatures. | Pump speed, density, viscosity, pump/filter/nozzle pressures and gravimetric mass flow. |
| Preheater | Establish the treatment condition. | Actual bulk WCO temperature immediately upstream of atomizer; heater's real electrical power if electric. |
| Burner and atomizer | Convert conditioned WCO into a controlled spray and flame. | Atomizer type, fuel/nozzle pressure, combustion-air condition, and atomizing-air condition separately if air-assisted. |
| Boiler | Transfer combustion heat to water and generate steam. | Boiler water level, pressure, feedwater state, steam outlet state/flow and independent protective devices. |
| Steam expander | Convert steam energy into shaft work. | Inlet state/flow, exhaust/backpressure, shaft speed and torque. |
| Brake/dynamometer | Apply load and measure the mechanical output. | Calibrated force/torque, known geometry, speed, heat rejection and synchronization. |

**Leading proposal candidate, not a selection:** a small single-cylinder reciprocating steam engine with a mechanical reaction-arm brake/dynamometer and calibrated force sensor. It is preferred provisionally because relatively lower shaft speed and higher torque are more convenient for direct mechanical loading and low-range measurement than a small high-speed impulse turbine. An impulse turbine remains an alternative if a verified available unit has a better steam, measurement, safety and cost envelope. No actual unit, rating, pressure, steam rate or output is established yet.

Why not design the boiler around a guessed wattage? The expander and its steam demand must be verified first. The boiler duty is then calculated from measured/verified stream states and flows, followed by fuel input and burner/heat-transfer design. This prevents an arbitrary boiler rating or generic efficiency assumption from determining the whole system.

## 5. Essential equations — derive the terms and units

### Torque

For a reaction-arm force measurement:

[
\tau = F r_{\perp}
]

- (F): calibrated force perpendicular to the reaction arm, in newtons (N).
- (r_{\perp}): measured perpendicular distance from shaft axis to line of action, in metres (m).
- (	au): torque, in newton-metres (N·m).

For a rope brake with two measured rope-side forces:

[
\tau = (F_1-F_2)r
]

Use only the relation that matches the actual brake geometry. Do not use the nominal arm length if the perpendicular force moment arm differs.

### Shaft power

[
P_b=\tau\omega=\tau\left(\frac{2\pi N}{60}\right)
]

- (N) is rotational speed in revolutions per minute (rpm).
- Dividing by 60 converts revolutions/minute to revolutions/second.
- (omega) is angular speed in rad/s.
- Torque (N·m) times angular speed (rad/s) gives watts (W).
- Divide W by 1000 to obtain kW.

Use synchronized torque and speed samples. Calculate instantaneous (\tau(t)\omega(t)) first, then average over the accepted steady-state interval. If torque and speed fluctuate together, multiplying their separate averages is not generally the same as averaging their product.

### Gravimetric WCO mass flow

[
\dot m_{WCO}=\frac{m_{initial}-m_{final}}{\Delta t}
]

Use mass in kg and time in seconds for kg/s, or mass in kg and time in hours for kg/h. The measurement must represent the fuel delivered at the atomizer inlet. Reservoir mass loss is acceptable only after checks show negligible preheater loss and downstream gravimetric verification confirms delivery equivalence.

### Specific WCO consumption

[
SFC_{WCO}=\frac{\dot m_{WCO}}{P_b}
]

For kg/kWh, express mass flow in kg/h and shaft power in kW. If mass flow is in kg/s, multiply by 3600 to obtain kg/h first. This is WCO-specific consumption, not total fuel consumption when another fuel continues.

### Fuel-energy input rate

[
\dot E_{fuel}=\sum_j \dot m_{f,j} LHV_j
]

Include every fuel that continues during the steady-state measurement window. Startup-only pilot fuel can be reported separately only if it stops before that window. The fuel mass flow and LHV must refer to the same fuel condition and measurement plane.

Unit conversion:
- kg/h × MJ/kg = MJ/h; divide by 3.6 to obtain kW.
- kg/s × MJ/kg = MJ/s = MW; multiply by 1000 to obtain kW.

Do not substitute HHV/GCV for LHV/NCV. The current manuscript consolidates the as-received conversion to:

\[
NCV_{ar}=GCV_{ar}-\frac{2.442\left(8.936H_{ar,comb}+m_{ar}\right)}{100}
\]

Use mass percentages for $H_{ar,comb}$ and $m_{ar}$, and MJ/kg for the heating values. $H_{ar,comb}$ is as-received combustible hydrogen, excluding hydrogen in sample moisture. If the laboratory reports total as-received hydrogen including moisture-bound hydrogen, calculate $H_{ar,comb}=H_{ar,total}-0.1119m_{ar}$; do not subtract it again if the laboratory has already excluded it. If GCV or hydrogen is reported on dry, air-dried, or dry-ash-free basis, convert using the applicable documented relationship and measured moisture/ash data before applying the as-received equation. Record the actual conversion path, not every possible branch. CHPQA Guidance Note 29 Version 3 (2026) is a candidate conversion reference, not a WCO-specific test standard. The laboratory must confirm method suitability and the exact reporting basis before any numerical LHV is used.

### System-input-to-shaft efficiency

[
\eta_{input\text{-}to\text{-}shaft}=
\frac{P_b}{\dot E_{fuel}+\dot E_{aux}+\dot Q_{ext}}\times100\%
]

- (P_b): measured shaft power.
- (\dot E_{fuel}): all steady-state fuel chemical-energy inputs.
- (\dot E_{aux}): measured real electrical power for included auxiliaries.
- (\dot Q_{ext}): any external thermal energy crossing the declared boundary.

An electrically powered heater is counted once as real electrical power in the auxiliary sum; do not count its same delivered process-side heat a second time. For indirect external heat, measure one side of the transfer only. If an external thermal stream cannot be quantified, do not claim a complete total-input-to-shaft efficiency.

Terminology follows the measured boundary:
- If (\dot Q_{ext}=0) and WCO is the only steady-state fuel: **WCO-to-shaft**.
- If (\dot Q_{ext}=0) and another fuel continues: **mixed-fuel fuel-to-shaft**.
- If (\dot Q_{ext}>0): **total-input-to-shaft**, regardless of fuel mix.

### Steam-side enthalpy — a supporting calculation, not shaft power

[
\dot E_{s,rel}=\dot m_s(h_s-h_{fw})
]

This is a conditional feedwater-to-expander-inlet enthalpy-rise indicator. It is not automatically boiler heat-transfer rate. A boiler-only balance requires boiler-outlet state/flow, all other material outlets (blowdown, vents, drains, leaks), and inventory change. If boiler outlet and expander inlet are different planes, do not substitute one state for the other. If wet/two-phase steam is possible, pressure and temperature alone do not establish quality; quality must be measured at the plane whose enthalpy is being calculated.

### Uncertainty

Uncertainty propagates through the measurement model. Include calibration, resolution, repeatability, geometry, drift, timing/synchronization, fuel mass flow and heating value, auxiliary power, thermal input, and covariance where material. An exact-looking formula does not guarantee a precise result. Numerical uncertainty values cannot be supplied before actual instruments, calibration records and pilot data exist.

## 6. Why the major methodological decisions make sense

**Why one WCO source/batch?** It reduces feedstock variation while the study isolates the temperature response. The result is specific to the tested WCO batch and apparatus, not every used cooking oil.

**Why raw WCO rather than biodiesel?** The proposal investigates direct combustion of WCO. Transesterification changes the fuel and adds a different process boundary.

**Why measure temperature immediately before the atomizer?** That is the fuel condition entering the spray-forming component. A reservoir or heater setpoint may not equal actual atomizer-inlet temperature because of heat loss and flow conditions.

**Why measure mass flow instead of holding pump speed or volume constant?** WCO density and viscosity change with temperature. A fixed volumetric setting may not maintain constant mass flow. The method uses a gravimetric target and records the pump speed and pressure needed to maintain it.

**Why use three temperatures?** Three feasible, resolvable achieved levels allow an engineering map of temperature response. They are chosen only after WCO characterization, circuit validation, temperature-control capability, qualified safety review and pilot operation.

**Why no numerical temperatures now?** A literature setpoint from a different WCO, atomizer, engine or burner is not an approved setpoint for this apparatus. Numerical levels must lie inside the verified safe operating envelope and be separated beyond measurement uncertainty/control variation.

**Why a brake/dynamometer?** It applies a repeatable mechanical load and allows direct measurement of torque and speed at the expander shaft. Generator output would add a separate conversion stage and would not be the chosen useful output.

**Why is steam flow measured if shaft power is primary?** It helps characterize the boiler/expander and close supporting mass/energy balances. It is not substituted for direct shaft power.

**Why no H0/H1 or p-values?** The proposal is a configuration-specific engineering performance map for one WCO batch and tested apparatus, not a population study. It reports observed load curves, independent-run observations, repeatability, practical differences and propagated measurement uncertainty.

**Why is the boiler/expander not fully dimensioned yet?** The actual expander, steam demand, permitted pressure range, available facility and supplier maps are not confirmed. A numeric boiler design made before those inputs exist would be speculative and could be unsafe. The proposal defines the sequence and criteria for sizing; next semester's verified equipment and qualified review will supply the design inputs.

**Why is safety not just a paragraph?** A pressure vessel and combustion system contain stored-energy, rupture, fire, scalding, fuel and exhaust hazards. A proposal is not permission to fabricate or operate. A licensed PME and the relevant DOLE/host authorities must establish design responsibility, legal route, inspection, protective devices and commissioning before physical work.

## 7. Likely panel questions — explain, do not recite

| Question | Core of a defensible answer |
|---|---|
| What is new if WCO burners and waste-oil steam systems already exist? | Not the architecture. The bounded empirical contribution is measured atomizer-inlet raw-WCO temperature versus direct expander shaft-power mapping plus the stated all-input energy boundary. |
| Is the system already designed and fabricated? | No. The functional system and proposal-level design basis are defined. Component selection, ratings, facility access, detailed pressure-boundary design and construction are future work after verified inputs and approvals. |
| Why did you choose a reciprocating expander? | It is the leading proposal candidate because lower speed/higher torque makes direct mechanical loading and torque measurement more practical. It is not a selected unit; verified availability, steam map, safety and cost can change the choice. |
| Why do you not specify pressure or power? | They must follow the selected expander's verified operating envelope and steam demand, not an arbitrary target or an unrelated study's rating. |
| How will you know the treatment temperature is really different? | Measure actual bulk WCO temperature immediately upstream of the atomizer, use calibrated sensors, characterize within-level stability, and require adjacent achieved temperature bands to be separated after uncertainty is considered. |
| Does increasing temperature change more than viscosity? | Yes. Density and possibly moisture/volatile loss may change too. Measure density and verify post-preheater mass flow and moisture; keep the same fuel mass-flow target. |
| Is brake load a second independent variable? | No. It is the common operating/load sequence used to map shaft performance at each temperature. |
| How many trials? | Independent run count is determined after pilot repeatability, facility time, safe operating duration, uncertainty and budget are known. Time samples within one run are not replicates. |
| Why direct torque and speed? | Shaft output is mechanical work rate at the shaft. Torque × angular speed is direct measurement; steam enthalpy and generator power are different quantities/boundaries. |
| What if the steam is wet? | Pressure and temperature alone may not determine quality in the two-phase region. Measure quality at the specific plane needed or omit the associated enthalpy calculation. |
| What goes into efficiency? | Every steady-state fuel, every included electrical auxiliary, and external thermal input if present; all synchronized with shaft power. |
| Why does the proposal have no actual results? | It is a proposal defense. The next semester is for approved build, calibration, pilot work and experiments; no results should be invented. |
| How do you know it is safe? | We do not claim the prototype is approved or safe yet. The proposal defines holdpoints: qualified PME design responsibility, DOLE determination, inspection, protective devices, host permission and approved commissioning. |
| What if no facility fits the budget? | Document infeasibility and recommend a scope/facility pivot; do not weaken safety, calibration or measurement validity to meet a target. |
| Does the study prove WCO is environmentally better? | No. The stated outputs do not establish emissions, lifecycle or community benefit. Those require separate methods and evidence. |

## 8. Questions each researcher should answer individually

Each author should prepare their own explanation, not copy another member's script:

1. Explain the study objective and the particular part of the proposal you helped develop.
2. Explain the bounded research gap and name at least two types of prior art that prevent a broad novelty claim.
3. Draw the complete fuel-to-shaft process from the WCO container to the loaded expander shaft.
4. Explain why WCO mass flow is controlled and why pump speed can vary with temperature.
5. Derive (P_b=\tau(2\pi N/60)), identify the units, and explain the measurement geometry.
6. Explain every term in the system-input-to-shaft efficiency denominator.
7. Explain why T1–T3, boiler pressure, steam flow and run count are not guessed in the proposal.
8. Identify at least three conditions that would invalidate a run or prevent a valid efficiency claim.
9. Explain the safety holdpoints and identify who has the authority to approve the actual pressure-equipment design/operation.
10. State what the project can conclude after next-semester trials—and what it still cannot generalize.

**Rehearsal rule:** One member explains; another asks “why?” or “how do you know?” The speaker must connect the answer to a chapter, equation, source or measurement. If a member cannot explain a passage, mark it for a teaching/revision session rather than memorizing words they do not understand.

## 9. Proposal statements that must remain conditional

Use phrases such as “the proposed system will,” “the candidate arrangement,” “subject to facility confirmation,” “after qualified review,” and “the operating levels will be selected from measured data.” Avoid past-tense statements that imply the work is already complete.

The proposal can be coherent and defendable while these items remain unresolved: actual facility, source restaurant, measured WCO properties, numerical temperature treatments, final pump/nozzle, final boiler/burner/expander, instrumentation models, numerical calibration/uncertainty, site-specific approvals, and pilot/run data. These are not to be filled with invented values.

**Version note:** This guide must be reconciled against the exact final Chapters I–III manuscript handed to the team. If a final manuscript change alters a question, variable, equation, source claim or apparatus statement, update the corresponding guide answer before rehearsal.
