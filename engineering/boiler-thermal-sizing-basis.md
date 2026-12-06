# Boiler and combustion thermal design basis

**Status:** Parametric engineering basis only. No boiler, burner, expander, pressure, steam-rate, heat-duty, or dimensional selection is approved by this document.

**Research contract:** One characterized WCO batch; measured WCO temperature immediately upstream of the atomizer is the sole experimental factor; useful output is measured mechanical shaft power; no generator. The objective is the greatest sustained measured shaft power inside the verified safe continuous operating envelope and the hard budget constraints—not a predetermined wattage.

## 1. Design boundary and order of decisions

The thermal design must be closed around a real, accessible expander and approved boiler/facility, not around an arbitrary desired power output. Use this order:

1. Verify whether an existing trainer or approved test facility is available. Obtain its nameplate, manufacturer documentation, current service/inspection/permit records, permitted fuels, utilities, and access conditions. A listed or procured asset is not proof of present operation or student access.
2. Identify the expander and brake/dynamometer that can actually be used. Obtain the expander's rated inlet pressure/temperature, allowable steam quality or superheat, exhaust/backpressure limits, steam-consumption map or supplier data, continuous speed/torque envelope, and required lubrication/cooling.
3. Define the boiler-outlet and expander-inlet measurement planes. Record the feedwater inlet state, boiler-outlet state, expander-inlet state, and exhaust state separately whenever intervening piping, valves, drains, or heat losses make them different.
4. Establish the steam mass-flow range from the verified expander map or measured facility capability. Do not infer it from a nominal shaft-power target or a generic expander efficiency.
5. Calculate the boiler water/steam duty using synchronized stream flows and enthalpies at the boiler control-volume boundary. Account for blowdown, vents, drains, leakage, sample branches, and inventory changes. The simplified expression is permitted only when its equal-flow and negligible-outlet assumptions are demonstrated.
6. Determine the required WCO chemical-energy input from the measured as-fired NCV/LHV and the documented boiler/burner performance basis. Do not insert a generic boiler efficiency or literature WCO heating value as if it were measured.
7. Select a burner/atomizer, combustion-air system, and heat-transfer arrangement using manufacturer performance data and the measured WCO property envelope. Reconcile burner input, steam generation, air supply, fuel delivery, electrical auxiliaries, exhaust handling, and thermal losses.
8. Iterate the fuel pump, filter, preheater, lines, atomizer, burner, boiler, and expander as one coupled system. Freeze no numerical T1–T3, pressure, steam rate, heat duty, burner rating, or dimensions until the actual equipment and approved operating envelope are known.

## 2. Required state and measurement planes

| Plane | Required information | Why it is needed |
|---|---|---|
| Boiler feedwater inlet | Mass flow, pressure, temperature, enthalpy | Boiler control-volume inlet |
| Boiler steam outlet | Main-steam mass flow, absolute pressure, temperature, quality if wet | Boiler duty and outlet-state definition |
| Expander inlet | Steam mass flow, absolute pressure, temperature, quality if wet | Expander operating condition |
| Expander exhaust | Absolute pressure, temperature, quality/superheat as applicable, condensate or exhaust mass flow | Expander energy balance and exhaust boundary |
| WCO pump inlet | WCO temperature, density, apparent-viscosity curve, suction pressure | Pump filling, NPSH, and drive sizing |
| Atomizer inlet | WCO temperature, pressure, gravimetric mass flow | Sole experimental factor and controlled fuel-delivery boundary |
| Combustion air | Mass/volumetric flow, temperature, pressure; oxygen/excess-air evidence if measured | Burner operating condition and air–fuel control |
| External utilities | True electrical power and any external thermal flow/state | Complete system-input-to-shaft boundary |

Pressure used for steam-property calculations is absolute. Safety pressure indication, independent high-pressure shutdown, and pressure relief are separate protective functions; a thermodynamic measurement channel does not replace them.

## 3. Parametric thermal calculations

### 3.1 Expander steam-flow basis

The measured shaft output remains:

`P_b = tau omega`

When a supplier map or a validated expander model provides the relevant efficiency and inlet/exhaust states, a preliminary steam-rate relation may be used:

`m_dot_s = P_b / [eta_exp (h_in - h_exhaust)]`

This relation is a sizing estimate only. It is not a substitute for direct torque-times-speed measurement, and `eta_exp` must come from applicable supplier data or validated testing—not an assumed generic value. If the expander map is unavailable, do not manufacture a steam-flow requirement from an arbitrary efficiency.

### 3.2 Boiler water/steam duty

For a boiler control volume, use the complete steady/transient balance:

`Q_dot_water = m_dot_bo h_bo,out + sum_k(m_dot_k h_k) - m_dot_fw h_fw + dU_boiler/dt`

The sum includes every material boiler outlet, such as blowdown, vents, drains, and leakage. Use boiler-outlet enthalpy at the boiler-outlet plane. At verified steady state, the inventory term is zero. If the mass balance does not close within measurement uncertainty, omit the derived boiler water-side duty.

Only when feedwater flow equals the main-steam flow within uncertainty and all other outlets/inventory changes are negligible may the simplified indicator be used:

`Q_dot_water = m_dot_s (h_bo,out - h_fw)`

Do not use expander-inlet enthalpy as boiler-outlet enthalpy when the physical planes differ.

### 3.3 Fuel and burner input

For each steady-state fuel stream:

`Q_dot_fuel = sum_j(m_dot_f,j LHV_j)`

Use measured as-fired NCV/LHV on the same stream and measurement plane as the mass-flow rate. Startup-only fuel is separately reported; any co-fuel continuing during the steady-state window is included.

A preliminary burner/boiler relation may be written:

`Q_dot_water = eta_boil Q_dot_fuel`

but `eta_boil` is not a free design assumption. It must be supported by applicable manufacturer data, a documented design method, or measured validation at the relevant duty and fuel. If no defensible value exists, retain the relation symbolically and do not claim a numeric burner rating or WCO flow requirement.

### 3.4 Heat-transfer surface

Where a heat-exchanger model is appropriate to the actual gas-side and boiling-side arrangement:

`Q_dot = U A DeltaT_lm`

The overall heat-transfer coefficient, effective temperature difference, fouling allowance, gas-side pressure drop, boiling regime, circulation arrangement, and allowable heat flux must come from a validated design method and the selected equipment/materials. Do not select area from a generic U-value or assume a student-fabricated pressure boundary.

### 3.5 Combustion air and atomization

Use measured elemental/ultimate analysis when calculating theoretical oxygen demand for the characterized fuel. The generic relation for an idealized `C_x H_y O_z` fuel is:

`C_x H_y O_z + (x + y/4 - z/2) O_2 -> x CO_2 + (y/2) H_2 O`

Actual air flow and excess-air setting must follow the selected burner/atomizer's validated operating instructions and be measured or otherwise verifiably controlled. Keep atomizing air distinct from combustion air. If facility compressed air is used, allocate its energy to the system boundary. Do not infer complete combustion or emissions performance from flame appearance or exhaust temperature.

## 4. Coupled design checks

Before accepting a candidate arrangement, reconcile:

- Burner thermal-input range against the boiler's approved continuous heat-input rating and the available WCO mass-flow/atomizer-pressure envelope.
- Boiler steam-generation range against the expander's documented steam-consumption and inlet-state envelope.
- Boiler/expander inlet and exhaust state planes, pressure losses, drains, vents, sample branches, and condensate handling.
- Combustion-air and draft requirements against the actual blower/fan capability and exhaust route.
- Fuel pump, filter, preheater, tubing, fittings, nozzle, and relief protection against measured WCO rheology, density, solids, temperature, pressure, and supplier ratings.
- Brake/dynamometer load and heat rejection against the expander's continuous shaft-speed/torque envelope.
- Every active electrical auxiliary and external thermal utility against the declared energy boundary.
- Instrument range, calibration, synchronization, and uncertainty against the smallest practically meaningful difference the study intends to resolve.

## 5. Non-negotiable hold points

- No numerical pressure, boiler dimensions, wall thickness, relief sizing, or pressure-boundary fabrication is authorized by this thermal basis. A licensed PME must take the required responsible charge, determine the applicable design code and calculations, and confirm the DOLE classification, permit, inspection, and testing route.
- Do not modify an existing trainer or replace its burner without written manufacturer, facility, PME, and institutional approval.
- No pressure test, firing test, or operation before the approved design, inspection, protective devices, commissioning, and qualified supervision are in place.
- No arbitrary 50 W, 50–90 W, or other fixed shaft-power target is reinstated. The objective remains maximum valid sustained measured shaft power subject to the approved operating envelope and the complete budget.
- If no accessible, approved, measurable configuration fits the conservative base-case all-in limit of ₱20,000, document infeasibility rather than weakening safety, calibration, or measurement validity.

## 6. Acceptance evidence required to freeze the design

The thermal design is ready to freeze only when the repository contains:

1. Verified facility inventory/access and the actual boiler/expander nameplate and manufacturer data.
2. Approved pressure/temperature envelope and documented PME/DOLE pathway.
3. Expander steam-consumption/operating map and brake/load envelope.
4. Measured WCO properties, as-fired LHV/NCV basis, and validated fuel-delivery capability.
5. A closed boiler water/steam mass and energy balance with defined measurement planes.
6. Burner/atomizer and combustion-air supplier data matched to the required duty and fuel properties.
7. Heat-transfer calculations with traceable design inputs and uncertainty/limitations.
8. A complete equipment/instrument bill of materials, dated quotations or confirmed in-kind resources, and base-case total no greater than ₱20,000.

Until these exist, the manuscript must retain the equipment and operating envelope as provisional and must not imply that the apparatus is designed, built, rated, or approved.
