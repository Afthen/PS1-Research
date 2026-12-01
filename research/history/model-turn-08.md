Worked for 1m 31s

Committed. We will use fuel preheating temperature as the sole independent experimental variable. We'll remove the other competing variables from the experiment and make the entire methodology revolve around this one controlled investigation.

I also want to make two technical corrections now, before we rewrite the chapters: measure temperature at the burner inlet, not merely in the storage tank; and account for the energy consumed by the preheater when calculating overall system efficiency.

### 1\. Locked research direction

Decision locked

Working title

> Design, Fabrication, and Experimental Evaluation of an Integrated Waste Cooking Oil Combustion–Steam Generation System: Effect of Fuel Preheating Temperature

Central research question

> How does the temperature of pretreated waste cooking oil immediately before entering the burner affect the operational stability and thermal performance of an integrated small-scale combustion and steam-generation system?

This makes the actual investigation quite clear:

* We have one integrated machine.

* We have one defined WCO feedstock.

* We deliberately change one operating parameter.

* We measure the resulting combustion and steam-generation performance.

We are not researching whether waste cooking oil can burn. We are investigating how controlled fuel conditioning affects the performance of a system that converts that fuel into useful steam.

### 2\. The experimental design

### Independent variable

WCO temperature immediately upstream of the burner atomizer.

We will test three temperature levels:

| Treatment | Fuel inlet temperature             |
| --------- | ---------------------------------- |
| T1        | Lower operating temperature        |
| T2        | Intermediate operating temperature |
| T3        | Higher operating temperature       |

We will not assign arbitrary temperatures yet.

First, the selected WCO must be characterized, particularly its viscosity at different temperatures. A preliminary operating test will establish the practical temperature range. The upper limit must also respect the measured fuel flash point and the safety limits of the equipment.

This matters because published studies use different fuels and burner configurations. For instance, a 2005 waste-frying-oil diesel-engine study tested 75°C and 135°C, while a 2026 sludge-palm-oil burner study selected 100°C after testing 80°C, 90°C and 100°C. Neither set of temperatures should simply be copied into your system. ScienceDirect +1

### Dependent variables

I would distinguish primary performance outcomes from supporting observations.

| Category   | Measurement                                 |
| ---------- | ------------------------------------------- |
| Primary    | Steam generation rate (kg/h)                |
| Primary    | Overall system energy efficiency (%)        |
| Supporting | Fuel consumption rate (kg/h)                |
| Supporting | Specific fuel consumption (kg WCO/kg steam) |
| Supporting | Combustion stability                        |
| Supporting | Exhaust gas temperature                     |

For combustion stability, we should use measurable criteria: uninterrupted operating duration, flameouts, fuel-feed interruptions and nozzle clogging events. Merely describing the flame as visually stable is too subjective.

### Controlled variables

These must remain as consistent as possible:

* WCO source, batch and preparation procedure.

* Burner geometry and atomizer.

* Fuel mass-flow rate.

* Combustion-air supply.

* Feedwater inlet temperature.

* Boiler pressure setpoint.

* Operating duration and steady-state measurement period.

One particularly important detail: control and measure fuel mass flow, not merely volumetric flow. Oil density and viscosity change with temperature. A fuel pump that delivers the same volume per minute does not necessarily deliver the same mass per minute.

### 3\. The experimental procedure

* Characterize the feedstock

    Obtain one traceable commercial WCO source. Collect enough oil for the entire experiment, ideally as one homogenized batch. Determine density, viscosity, moisture content and lower heating value where laboratory facilities permit.

* Standardize fuel preparation

    Apply the same settling, filtration and dehydration procedure to the entire batch. Avoid introducing different feedstock batches between temperature treatments.

* Establish the operating range

    Conduct preliminary tests to establish three feasible burner-inlet temperatures. Confirm that the fuel delivery system works reliably at each temperature.

* Calibrate the measurement system

    Verify fuel mass flow, air supply, temperature measurements, feedwater measurements and pressure instrumentation.

* Conduct the experimental trials

    Test T1, T2 and T3 under the same controlled conditions. Perform at least three independent trials per temperature, preferably five if resources permit. Randomize the testing order where practical.

* Analyze the results

    Compare steam production, energy efficiency, fuel consumption and combustion stability. Use one-way ANOVA if the independent-trial data and statistical assumptions support it.

### 4\. Correct the thermodynamic calculations

Your existing manuscript already has the right general idea of comparing useful steam energy against WCO energy input. However, there is an important issue with an externally powered preheater.

The useful steam output is:

\\dot Q_s=\\dot m_s(h_s-h_{fw})

The overall system efficiency should account for external energy inputs:

\\boxed{
\\eta_{\\mathrm{system}}=
\\frac{\\dot m_s(h_s-h_{fw})}
{\\dot m_f LHV_{WCO}+\\dot E_{\\mathrm{aux}}}
\\times100\\%
}

Where:

* : steam mass flow rate

* : steam specific enthalpy at measured conditions

* : feedwater specific enthalpy

* : WCO mass consumption rate

* : measured lower heating value

* : external auxiliary power input, expressed in compatible energy-rate units

The auxiliary input includes electrical energy for the preheater, blower and fuel pump, where applicable.

If the preheater uses recovered heat from the combustion system rather than external electricity, the energy boundary must be defined accordingly to avoid double-counting.

We should also verify the steam condition before selecting its enthalpy. Do not automatically assume dry saturated steam just because the pressure gauge indicates a particular pressure.

This will make the efficiency results more defensible than simply measuring steam output and dividing it by the fuel's heating value. Boiler efficiency calculations using steam enthalpy and fuel energy are consistent with established energy-audit methodology. National Environment Agency +1

### 5\. Rewritten research objectives

These are the objectives I recommend locking into Chapter I.

General objective

To design, fabricate, and experimentally evaluate an integrated small-scale waste cooking oil combustion and steam-generation system by investigating the effects of fuel preheating temperature on its operational stability and thermal performance.

Specific objectives

* To characterize the relevant physical and thermal properties of the selected waste cooking oil.

* To design and fabricate an integrated system incorporating WCO conditioning, fuel delivery, controlled combustion and steam generation.

* To determine the effects of selected fuel preheating temperatures on the steam generation rate, fuel consumption and combustion stability of the system.

* To evaluate the system's overall energy efficiency and specific fuel consumption at each tested preheating temperature.

* To identify the most favorable preheating temperature among the tested conditions based on the measured performance indicators.

The corresponding research questions should follow those five objectives. The hypotheses should test whether the different temperature levels produce significant differences in steam generation rate and overall energy efficiency.

### 6\. What happens to the research gap?

We need to be careful here.

Preheating waste oil to reduce viscosity is not new. Neither is integrating waste-oil combustion with steam-generation equipment. A 2026 study has already investigated preheating and air-pressure effects on a sludge-palm-oil burner. Okayama University Another 2026 study has examined a waste-oil stove integrated with a steam boiler, although its objective is to generate a high-velocity combustion flow using the steam. Indonesian Journal of Innovation Studies

So our paper must not claim novelty in any of those individual concepts.

Our provisional research contribution is more specific:

> The controlled experimental evaluation of how WCO preheating temperature influences the operational stability and useful steam-generation performance of a small-scale integrated waste cooking oil combustion and steam-generation system, using a characterized local commercial WCO feedstock.

That is the claim we should investigate and substantiate through the literature review. We cannot yet claim that no previous study has performed the exact same experiment.

### 7\. What we remove from the existing manuscript

Your current Chapter III treats WCO type, preheating temperature and fuel-air ratio as independent variables. It also proposes varying fuel flow during testing.

Those should be removed as independent experimental factors.

| Existing element            | Decision                                      |
| --------------------------- | --------------------------------------------- |
| Multiple WCO types          | Remove from current experiment                |
| WCO viscosity               | Characterize and use as supporting data       |
| Preheating temperature      | Keep as the sole independent variable         |
| Fuel-air ratio              | Hold constant                                 |
| Fuel mass-flow rate         | Control and measure                           |
| Steam production            | Keep as primary outcome                       |
| Thermal efficiency          | Keep, with corrected energy accounting        |
| Flame stability             | Keep, with objective measurements             |
| Toxic-emission reduction    | Remove unless emissions are actually measured |
| Mechanical power generation | Remove; steam is the final useful output      |

The physical machine can still have adjustable fuel delivery, air supply and filtration so that it can accommodate a broader range of feedstock properties in future development. But the paper will only claim experimental validation for the feedstock and operating conditions actually tested.

And one non-negotiable: the pressurized steam-generation equipment must be designed, inspected and tested under qualified engineering supervision and applicable pressure-vessel requirements.

### The result

We now have a much cleaner research identity:

Research subject

Integrated WCO combustion-to-steam system

Experimental variable

Fuel temperature at the burner inlet

Primary evidence

Steam-generation rate and overall energy efficiency

Engineering contribution

Integration of fuel conditioning, combustion and useful steam generation, evaluated under controlled conditions

This is the framework I would use to rebuild Chapters 1–3. The next priority is to rewrite the Statement of the Problem, objectives, hypotheses, scope and delimitations, and Chapter III methodology so that every section describes exactly this same experiment.
