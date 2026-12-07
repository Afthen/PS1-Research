<!-- authored-by:assistant -->

# Five-minute defense presentation — presenter notes

**Presentation source:** `presentation/defense.typ`  
**Shared research definitions:** `research/research-contract.typ` (imported by both the manuscript and deck)  
**Defense:** 9 December 2026  
**Hard ceiling:** 5:00. Planned delivery: approximately 4:55, leaving a small transition margin.  
**Audience:** Project Study 1 proposal-defense panel.  
**Use:** Presenter cues and challenge navigation; do not read verbatim or claim author comprehension on behalf of the team.

**Visual direction:** The revised deck is white-on-black with minimal text. Slides are visual anchors, not a script; the presenter supplies the explanation. Keep the full technical reasoning and caveats in these notes.

## Source synchronization

The manuscript and presentation import the same canonical Typst definitions from `research/research-contract.typ` for the proposal-level facts that must not drift: feedstock scope, independent variable, primary/secondary outcomes, energy-input boundary, expander candidate wording, and budget bounds. Change those shared definitions when the approved research contract changes; both PDFs then recompile from the same commit. Narrative explanations, citations, slide layout, and presenter cues remain separately authored and still require editorial review. Editing an arbitrary manuscript paragraph does not automatically rewrite slide narrative.

## Speaker sequence, timing, and handoffs

All four members speak. The sequence follows the proposal's argument: problem → prior art/gap → system → experiment → measurement → limits. These are first-response speaking roles, not knowledge silos; every member must understand and defend the whole paper.

| Slide | Time | Cumulative | Speaker | Speaking responsibility |
|---|---:|---:|---|---|
| 1. From WCO to shaft power | 0:25 | 0:25 | Iman — Member 1 | State the problem and exact question |
| 2. The bounded gap | 0:40 | 1:05 | Neil — Member 2 | Establish prior art and narrow contribution |
| 3. Proposed system | 0:55 | 2:00 | Ernest — Member 3 | Explain the energy-conversion chain and candidate status |
| 4. Experimental logic | 1:00 | 3:00 | Malgapo — Member 4 | Explain the one-factor design, controls, and outcomes |
| 5. Measurement boundary | 1:00 | 4:00 | Ernest 0:25 → Malgapo 0:35 | Explain direct shaft measurement, then complete input accounting |
| 6. Open gates | 0:40 | 4:40 | Iman — Member 1 | State limitations, approvals, and unresolved feasibility |
| 7. Questions | 0:15 | 4:55 | Iman — Member 1 | Hand the floor to the panel |

Planned delivery is 4:55, leaving five seconds of margin. Do not fill the margin. If interrupted, answer the question and let the chair manage the remaining sequence. Do not rush or read the slides verbatim.

## Slide-by-slide speaking cues and exact handoffs

### 1 — Iman, Member 1: From waste cooking oil to measured shaft power (0:25)

**Core points:** The study asks whether changing measured WCO temperature immediately before the atomizer changes the directly measured shaft-power performance of a proposed WCO-fired boiler/steam-expander system. The useful output is mechanical shaft power, not generated electricity. The study is a proposal; no performance result is claimed.

**Handoff to Neil:** “Neil will explain what prior work has already established—and what this study still needs to measure.”

### 2 — Neil, Member 2: The gap is narrower than “can WCO burn?” (0:40)

**Core points:** Prior work already covers WCO preheating, atomization, waste-oil boilers, and steam-power architectures. The project does not claim the general architecture is novel. Its bounded contribution is a controlled raw-WCO atomizer-inlet-temperature / directly measured shaft-power relationship in the proposed external-combustion steam-expander system, with synchronized all-input energy accounting. Do not claim first-ever, national absence, or novelty of the integrated architecture. Distinguish experimental studies, patents, and method precedents.

**Handoff to Ernest:** “That leaves a specific system whose output must be measured. Ernest will walk through the proposed energy path and its engineering interfaces.”

### 3 — Ernest, Member 3: Follow the energy conversion to the shaft (0:55)

**Core points:** Explain the six functional stages: one traceable WCO batch and conditioning; preheating and controlled delivery; burner/atomizer with combustion air; boiler/steam generation; steam expander; and brake/dynamometer. Fuel energy becomes heat, heat generates steam, steam drives the expander, and the brake measures mechanical shaft output. The reciprocating expander and reaction-arm brake are provisional candidates, not selected or available equipment; the turbine and other measurement arrangements remain conditional. The system schematic is an original synthesis informed by published method precedents, not a copied apparatus drawing.

**Handoff to Malgapo:** “The system shows where the energy goes. Malgapo will explain how the experiment changes only one factor and measures the response.”

### 4 — Malgapo, Member 4: Change one factor; map the response (1:00)

**Core points:** The sole independent variable is measured bulk WCO temperature immediately upstream of the atomizer. T1–T3 are not numerical setpoints yet; they follow feedstock characterization, rheology, non-ignition circuit validation, uncertainty review, and safety approval. Keep the same traceable batch, target mass flow, combustion-air condition, burner/atomizer configuration, approved expander-inlet state target, common brake-load sequence, and measurement rules. The load sweep is an operating sequence, not a second independent variable. Primary outcome: maximum sustained shaft power. Secondary outcome: complete system-input-to-shaft efficiency.

**Handoff to Ernest:** “The experiment is defined. Ernest will show how we measure the useful mechanical output before I explain how every energy input is counted.”

### 5 — Ernest then Malgapo: Measure output; account for every input (1:00 total)

**Ernest — first 0:25:** Torque is measured using the final calibrated arrangement selected after equipment verification; rotational speed is measured with an encoder or tachometer. Shaft power is the synchronized torque–angular-speed product. Do not present a provisional reaction arm or rope brake as installed.

**Handoff to Malgapo:** “That gives the measured shaft output. Malgapo will explain the denominator and the energy boundary.”

**Malgapo — final 0:35:** The efficiency denominator includes every fuel that continues during the accepted steady-state interval, all included auxiliary electrical real power, and any external thermal input crossing the boundary. Count an electric heater once as electrical input, not again as delivered heat. Use the same synchronized interval for output and inputs. Reservoir mass loss is not automatically atomizer-inlet mass flow; delivery must be reconciled. If a material input cannot be quantified, do not claim complete system-input-to-shaft efficiency.

**Handoff to Iman:** “The measurement plan is defined, but feasibility and safety gates remain. Iman will close with what must be verified before any build or operation.”

### 6 — Iman, Member 1: Not yet established (0:40)

**Core points:** Host/facility access, expander and brake availability, WCO properties, fuel circuit and atomizer, calibration, and total cost remain open. The budget ceiling and conservative base-case target are planning limits, not proof of feasibility. No fabrication, pressure testing, or firing before qualified review, required approvals, inspection, protection, and approved commissioning. Conclusions remain limited to one characterized batch and the tested apparatus; there is no generator and no emissions/commercial-readiness claim.

**Handoff to panel:** “That is the proposal and its limits. We welcome the panel's questions.”

### 7 — Iman, Member 1: Questions (0:15)

Stop presenting. Invite questions and allow the panel to direct them to any member. The domain lead answers first, but another member may add evidence or correct an incomplete explanation.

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
