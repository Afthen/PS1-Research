<!-- authored-by:assistant -->

# Five-minute defense presentation — presenter notes

**Presentation source:** `presentation/defense.typ`  
**Shared research definitions:** `research/research-contract.typ`  
**Defense:** 9 December 2026  
**Hard ceiling:** 5:00. Planned delivery: 4:55, leaving five seconds of margin.  
**Use:** Presenter cues and challenge navigation; do not read verbatim or claim author comprehension on behalf of the team.

**Visual direction:** White-on-black, minimal text. Slides are visual anchors; the presenter supplies the explanation.

## Speaker sequence and timing

All four members have a distinct content segment. Slide 6 is deliberately shared: Ernest explains the measured mechanical output; Malgapo explains the complete input boundary. These are first-response speaking roles, not knowledge silos. Every member must understand and defend the whole paper.

| Slide | Time | Cumulative | Speaker | Speaking responsibility |
|---|---:|---:|---|---|
| 1. Title and study question | 0:10 | 0:10 | Iman — Member 1 | Frame the proposal and state the question |
| 2. Problem and purpose | 0:35 | 0:45 | Iman — Member 1 | Explain why WCO temperature is a meaningful engineering variable and why output must be measured |
| 3. Prior art and bounded gap | 0:45 | 1:30 | Neil — Member 2 | Establish what prior work covers and the narrow contribution |
| 4. Proposed system | 0:50 | 2:20 | Ernest — Member 3 | Explain the energy-conversion chain and provisional equipment status |
| 5. Experimental logic | 0:55 | 3:15 | Malgapo — Member 4 | Explain the single factor, controls, outcomes, and treatment-level holdpoints |
| 6. Measurement boundary | 0:55 | 4:10 | Ernest 0:25 → Malgapo 0:30 | Explain direct shaft measurement, then all-input accounting |
| 7. Limits and holdpoints | 0:30 | 4:40 | Iman — Member 1 | State unresolved feasibility and safety gates |
| 8. Questions | 0:15 | 4:55 | Iman — Member 1 | Invite panel questions and direct them to any member |

Do not fill the five-second margin. If interrupted, answer the question and let the chair manage the remaining sequence. Do not rush or read slides verbatim.

## Slide-by-slide speaking cues

### 1 — Iman: Frame the study (0:10)

State the title and identify this as a proposal investigating measured atomizer-inlet WCO temperature in a proposed boiler–steam-expander system. Do not imply the machine has been built or tested.

**Handoff:** “I will first explain the problem this study is designed to investigate.”

### 2 — Iman: Problem and purpose (0:35)

WCO properties vary and must be characterized. Temperature changes viscosity and density, which affect fuel handling and atomization. It is not enough to show that WCO can burn or that preheating is possible: the net effect of controlled upstream temperature on useful mechanical shaft output must be measured. The study therefore isolates one temperature variable using one characterized batch and does not assume that hotter is automatically better.

**Core line:** “We are not assuming preheating improves performance; we are measuring how the controlled atomizer-inlet temperature relates to shaft-power performance.”

**Handoff to Neil:** “Neil will show what prior research already establishes and where our narrower measurement question sits.”

### 3 — Neil: Prior art and bounded gap (0:45)

Prior work already covers WCO preheating, atomization, waste-oil boilers, and steam-power architectures. The project does not claim that these components or their integration are novel. Its bounded contribution is the controlled raw-WCO atomizer-inlet-temperature/direct shaft-power relationship in the proposed external-combustion steam-expander system, with synchronized all-input energy accounting. Distinguish experimental studies, patents, and method precedents. Do not claim first-ever or national absence.

**Handoff to Ernest:** “That is the specific question. Ernest will explain the proposed machine and how energy reaches the shaft.”

### 4 — Ernest: Proposed engineering system (0:50)

Trace the six functional stages: one characterized WCO batch; conditioning and fuel delivery; burner/atomizer with combustion air; boiler; steam expander; and brake/dynamometer. Explain the conversion: fuel chemical energy → heat → steam energy → mechanical shaft output. The brake measures useful mechanical output. The small reciprocating expander and reaction-arm brake are provisional candidates, not selected or available equipment; alternatives remain conditional. The schematic is an original proposed synthesis, not an as-built drawing.

**Handoff to Malgapo:** “The system shows the energy path. Malgapo will explain how the experiment changes one factor and measures the response.”

### 5 — Malgapo: Experimental logic (0:55)

The sole independent variable is measured bulk WCO temperature immediately upstream of the atomizer. T1–T3 are labels, not numerical setpoints; feasible levels depend on feedstock characterization, rheology, non-ignition circuit validation, uncertainty review, and safety approval. Keep one traceable batch, target mass flow, combustion-air condition, burner/atomizer configuration, approved expander-inlet state target, common brake-load sequence, and measurement rules. The load sweep is an operating sequence, not a second factor. Primary outcome: maximum sustained shaft power. Secondary outcome: synchronized system-input-to-shaft efficiency.

**Handoff to Ernest:** “The experimental comparison is defined. Ernest will explain how useful mechanical output is measured.”

### 6 — Ernest then Malgapo: Measurement and energy boundary (0:55 total)

**Ernest — first 0:25:** Torque is measured with the final calibrated arrangement selected after equipment verification; rotational speed is measured with an encoder or tachometer. Shaft power is the synchronized torque–angular-speed product. Do not present a provisional reaction arm or rope brake as installed.

**Handoff:** “That gives the measured shaft output. Malgapo will explain every energy input included in the efficiency calculation.”

**Malgapo — final 0:30:** The denominator includes every fuel continuing during the accepted steady-state interval, all included auxiliary electrical real power, and external thermal input crossing the boundary. Count an electric heater once as electrical input, not again as delivered heat. Synchronize output and inputs over the same interval. Reservoir mass loss is not automatically atomizer-inlet mass flow; delivery must be reconciled. If a material input cannot be quantified, do not claim complete system-input-to-shaft efficiency.

**Handoff to Iman:** “The measurement method is defined, but the physical feasibility and safety gates remain.”

### 7 — Iman: Limits and holdpoints (0:30)

Host/facility access, expander and brake availability, WCO properties, fuel circuit and atomizer, calibration, and total cost remain open. Budget figures are planning limits, not proof of feasibility. No fabrication, pressure testing, or firing before qualified review, required approvals, inspection, protection, and approved commissioning. Conclusions remain limited to one characterized batch and the tested apparatus. There is no generator and no emissions or commercial-readiness claim.

**Handoff to panel:** “That is our proposed study, its measurement plan, and its current limits. We welcome your questions.”

### 8 — Iman: Questions (0:15)

Stop presenting. Invite questions and allow the panel to direct them to any member. The domain lead answers first, but another member may add evidence or correct an incomplete explanation.

## Likely panel challenges — answer route

| Challenge | Defensible response | Still unresolved |
|---|---|---|
| Why preheat WCO? | Temperature changes viscosity and density, affecting pumping and atomization; measure the net system response rather than assuming improvement. | Batch rheology, circuit response, safe treatment range |
| How will fuel flow remain comparable? | Gravimetric mass-flow feedback and measurement-plane reconciliation; pump speed alone is not mass flow. | Selected pump/nozzle and validated non-ignition circuit |
| Why direct shaft power? | It is the useful mechanical output; calculate from measured torque and speed, not inferred steam enthalpy or generator terminals. | Actual expander/brake and calibrated measurement chain |
| Why all-input efficiency? | Fuel-only efficiency omits electrical auxiliaries and external heat; all concurrent inputs crossing the boundary must be synchronized and counted once. | Final utility inventory and instrument channels |
| What about steam quality? | Measure the state at the physical plane needed for each balance; pressure and temperature alone do not establish quality in the two-phase region. | Facility, sampling method, qualified instrument arrangement |
| Is the system safe? | The proposal does not claim that it is. No fabrication, pressure testing, or firing before qualified PME responsibility, applicable DOLE/host approvals, inspection, protection, and commissioning. | Site-specific approvals and physical acceptance |
| Can it fit the budget? | The ceiling is ₱40,000; the conservative base-case target is ≤₱20,000. Feasibility is not yet established. | Facility, apparatus, rheology, calibration, fabrication, inspection, service costs |
| Why only one WCO batch? | It bounds feedstock variability so the study can investigate one controlled temperature variable. | Results generalize only to the characterized batch and tested apparatus |

## Delivery checks

- Each presenter personally verifies their name, assigned speaking sections, and actual contribution.
- Every researcher can explain the entire problem-to-shaft chain, independent variable, outcomes, torque × speed, and all-input boundary without reading.
- Do not state that a facility, apparatus, instrument, WCO source, quote, calibration, approval, or test result is confirmed without evidence.
- Do not invent T1–T3, pressure, steam flow, expander rating, output power, run count, or uncertainty values.
- Do not promise emissions reduction, environmental superiority, industrial deployment, or population-level significance.
- This deck does not establish researcher comprehension, institutional acceptance, or physical feasibility. Record actual rehearsal observations separately in issue #59.
