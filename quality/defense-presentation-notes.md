<!-- authored-by:assistant -->

# Five-minute defense presentation — presenter notes

**Presentation source:** `presentation/defense.typ`  
**Shared research definitions:** `research/research-contract.typ` (imported by both the manuscript and deck)  
**Defense:** 9 December 2026  
**Hard ceiling:** 5:00. Planned delivery: approximately 4:55, leaving a small transition margin.  
**Audience:** Project Study 1 proposal-defense panel.  
**Use:** Presenter cues and challenge navigation; do not read verbatim or claim author comprehension on behalf of the team.

**Visual direction:** The revised deck is black-on-white with minimal text. Slides are visual anchors, not a script; the presenter supplies the explanation. Keep the full technical reasoning and caveats in these notes.

## Source synchronization

The manuscript and presentation import the same canonical Typst definitions from `research/research-contract.typ` for the proposal-level facts that must not drift: feedstock scope, independent variable, primary/secondary outcomes, energy-input boundary, expander candidate wording, and budget bounds. Change those shared definitions when the approved research contract changes; both PDFs then recompile from the same commit. Narrative explanations, citations, slide layout, and presenter cues remain separately authored and still require editorial review. Editing an arbitrary manuscript paragraph does not automatically rewrite slide narrative.

## Timing and delivery

| Slide | Time | Cumulative | Purpose |
|---|---:|---:|---|
| 1. From WCO to shaft power | 0:25 | 0:25 | State the project and outcome |
| 2. The bounded gap | 0:40 | 1:05 | Acknowledge prior art; narrow the contribution |
| 3. Proposed system | 0:55 | 2:00 | Explain the energy-conversion chain |
| 4. Experimental logic | 1:00 | 3:00 | Identify the one independent variable and controls |
| 5. Measurement boundary | 1:00 | 4:00 | Explain direct shaft measurement and complete efficiency |
| 6. Open gates | 0:40 | 4:40 | State what is not yet established |
| 7. Questions | 0:15 | 4:55 | Stop presenting and hand over |

Do not fill the remaining five seconds. If the panel interrupts, skip detail and answer the question; the presentation is an opening frame, not a script that must be completed.

## Slide-by-slide cues

### 1 — From waste cooking oil to measured shaft power (0:25)
Say that the project asks whether the actual WCO temperature immediately before the atomizer changes the shaft-power performance of a proposed WCO-fired boiler/steam-expander system. Emphasize that the useful output is mechanical shaft power, not generated electricity. Do not introduce assumed boiler pressure, steam rate, power rating, or selected components.

### 2 — The gap is narrower than “can WCO burn?” (0:40)
Acknowledge that WCO preheating, atomization, waste-oil boiler operation, and steam-power architectures are prior art. The contribution is the controlled raw-WCO atomizer-inlet-temperature / directly measured shaft-power relationship in the specific proposed configuration, with synchronized all-input energy accounting. Do not claim first-ever, national absence, or novelty of the integrated architecture. Restricted or inaccessible prior-art records remain limitations, not proof of absence.

### 3 — Follow the energy conversion to the shaft (0:55)
Walk through the six-stage sequence shown on the slide: WCO → fuel conditioning/metering → burner/atomization → boiler → expander → mechanical shaft. Clarify that this is a functional proposal, not a purchased or available apparatus. A small single-cylinder reciprocating steam engine with reaction-arm brake/dynamometer is the leading candidate in the proposal; an impulse turbine remains conditional. Do not freeze a model or rating.

### 4 — Change one factor; map the response (1:00)
The sole independent variable is measured bulk WCO temperature immediately upstream of the atomizer. T1–T3 are not numerical setpoints yet: select feasible levels after characterization, non-ignition circuit validation, sensor uncertainty, and safety review. Keep the same traceable batch, target mass flow, combustion-air condition, burner/atomizer arrangement, approved expander-inlet state target, common brake-load sequence, and steady-state rules. The brake-load sequence is a common operating map, not a second independent factor. Independent runs are separate startup–steady-state–shutdown cycles after documented reset; time samples within a run are not replicates.

### 5 — Useful output is measured at the shaft (1:00)
Explain the reaction-arm torque relation and direct shaft power from synchronized torque and rotational speed. The primary outcome is maximum sustained shaft power over the valid common load sweep. The secondary outcome is system-input-to-shaft efficiency, evaluated across the map and at the corresponding maximum-power point. Its denominator includes all steady-state fuels, included auxiliary electrical real power, and external thermal input crossing the declared boundary. Count an electric heater once as electricity, not again as heat. Reservoir mass loss alone is not automatically atomizer-inlet mass flow; the fuel measurement plane and preheater losses must be reconciled. If a utility input cannot be quantified, do not claim complete efficiency.

## Likely panel challenges — answer route, not memorized script

| Challenge | Defensible response | What remains unresolved |
|---|---|---|
| Why preheat WCO? | Temperature changes viscosity and density, affecting pumping and atomization; the experiment measures the net system response rather than assuming improvement. | Actual batch rheology, circuit response, and safe treatment range |
| How will fuel flow remain comparable? | Gravimetric mass-flow feedback and measurement-plane reconciliation; pump speed alone is not mass flow. | Selected pump/nozzle and validated non-ignition circuit |
| Why direct shaft power? | It is the useful mechanical output; calculate from measured torque and speed, not inferred steam enthalpy or generator terminals. | Actual expander/brake and calibrated torque/speed chain |
| Why all-input efficiency? | Fuel-only efficiency omits electrical auxiliaries and external heat; all concurrent inputs crossing the boundary must be synchronized and counted once. | Final utility inventory and instrument channels |
| What about steam quality? | Measure the state at the physical plane needed for each balance; pressure and temperature alone do not establish quality in the two-phase region. | Actual facility, sampling method, and qualified instrument arrangement |
| Is the system safe? | The proposal does not claim that it is. No fabrication, pressure testing, or firing before qualified PME responsibility, applicable DOLE/host approvals, inspection, protection, and commissioning. | All site-specific approvals and physical acceptance |
| Can it fit the budget? | The ceiling is ₱40,000; the conservative base-case target is ≤₱20,000. Feasibility is not yet established. | Facility, apparatus, rheology, calibration, fabrication, inspection, and service costs |
| Why only one WCO batch? | It bounds feedstock variability so the study can investigate one controlled temperature variable. | Results generalize only to the characterized batch and tested apparatus |

## Delivery checks for the researchers

- Each presenter must personally verify their name, assigned speaking sections, and actual contribution.
- Every researcher must be able to draw the fuel-to-shaft chain and explain the independent variable, outcomes, torque × speed, and all-input boundary without reading.
- Do not state that a facility, apparatus, instrument, WCO source, quote, calibration, approval, or test result is confirmed unless documentary evidence exists.
- Do not invent T1–T3, pressure, steam flow, expander rating, output power, run count, or uncertainty values.
- Do not promise emissions reduction, environmental superiority, industrial deployment, or population-level significance.
- The slide deck is a proposal-defense aid. It does not establish researcher comprehension, institutional acceptance, manuscript lock, or physical feasibility.
