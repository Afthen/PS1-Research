<!-- authored-by:assistant -->

# Ten-minute defense presentation — presenter script and notes

**Presentation source:** `presentation/defense.typ`  
**Shared research definitions:** `research/research-contract.typ`  
**Defense:** 9 December 2026  
**Prepared-talk target:** **10:00**. Questions begin after the final handoff and are not included in this timing.

## 1. Speaker sequence and exact time budget

Four uninterrupted speaking blocks remain in the established order. Each member receives 2:30. No shared slides, intra-slide handoffs, or returns to the prepared presentation.

| Slides | Slide times | Speaker | Responsibility | Block time | Cumulative |
|---|---|---|---|---:|---:|
| 1–3 | 0:15 + 1:00 + 1:15 | **Iman — Member 1** | Problem, rationale, objectives, significance, scope and limitations | **2:30** | 2:30 |
| 4–6 | 0:55 + 0:55 + 0:40 | **Neil — Member 2** | Literature synthesis, conceptual logic and bounded gap | **2:30** | 5:00 |
| 7–9 | 0:55 + 0:55 + 0:40 | **Ernest — Member 3** | Proposed system, engineering basis and shaft-power measurement | **2:30** | 7:30 |
| 10–12 | 0:55 + 0:55 + 0:40 | **Malgapo — Member 4** | Experimental design, procedure, data quality and performance evaluation | **2:30** | **10:00** |

The timing is a planned delivery budget, not evidence of a completed natural-pace rehearsal. The script is written for explanation, not word-for-word memorization. Each presenter should use their own natural phrasing while preserving the technical meaning and time allocation.

---

## 2. Complete slide-by-slide script

### Slide 1 — Iman: Title and framing (0:15)

Good day. We are presenting our proposal on the effect of waste cooking oil temperature immediately before atomization on the shaft-power performance of a proposed boiler and steam-expander system.

### Slide 2 — Iman: Problem and engineering rationale (1:00)

Waste cooking oil is not a uniform fuel. Its viscosity, density, moisture and residual solids can vary depending on its source and previous use. These properties affect how the oil is stored, conditioned, delivered and atomized.

Temperature is particularly relevant because heating changes both viscosity and density. A lower viscosity may improve pumping or spray formation, but a change in density can also change the mass of fuel delivered at the same volumetric setting. We therefore cannot assume that changing the heater setting alone creates a fair fuel comparison.

The effect also extends beyond the burner. Fuel delivery and atomization influence combustion. Combustion affects heat transferred to the boiler, which determines the steam available to the expander. The expander then produces torque and rotational speed under a mechanical load.

For that reason, our central question is not simply whether waste cooking oil can burn or whether preheating is possible. We want to determine whether the actual oil temperature immediately before the atomizer changes the useful mechanical output of the complete proposed system.

### Slide 3 — Iman: Objectives, significance and boundaries (1:15)

Our objectives follow a sequence. First, we will characterize one traceable batch of raw waste cooking oil. Second, we will compare the system's shaft-power-versus-load response at three feasible atomizer-inlet temperatures. Third, we will evaluate the corresponding system-input-to-shaft efficiency and supporting operating responses. Finally, we will identify which tested temperature produces the greatest valid sustained shaft power and report the efficiency at that operating point.

The significance is an experimentally grounded understanding of how one controllable fuel condition relates to the mechanical performance of this type of proposed system. It can also identify whether fuel preheating introduces measurement or delivery issues that must be addressed in the design.

Our scope is deliberately narrow: one characterized batch, one independent variable, and the tested apparatus and safe operating envelope. We are not comparing multiple feedstocks, generating electricity, or claiming emissions reduction or commercial readiness. Facility access, equipment selection, calibration, cost and regulatory requirements remain to be verified. No fabrication, pressure testing or firing should proceed before qualified review, applicable approvals, inspection and approved commissioning.

**Handoff to Neil:** “With the problem and research boundaries established, Neil will discuss what prior studies already show and where our specific research question fits.”

---

### Slide 4 — Neil: Literature synthesis (0:55)

The related literature already addresses several parts of this engineering problem. Studies on waste cooking oil describe variability in fuel properties and the use of conditioning or preheating. Other work investigates spray formation, atomization and combustion behavior. Additional studies and technical disclosures cover waste-oil burners, boiler heat transfer and steam-generation arrangements. Separate steam-expander studies provide precedents for measuring mechanical output under a brake or dynamometer load.

These sources support the relevance of our system components and methods, but they do not all provide the same kind of evidence. Experimental studies report tested conditions. Patents describe disclosed designs, not necessarily verified performance. Standards and engineering references provide requirements or methods, not experimental proof that our proposed apparatus will work.

### Slide 5 — Neil: Conceptual framework (0:55)

Our conceptual logic follows the physical conversion chain. The measured WCO temperature can change the fuel's viscosity and density. Those properties influence delivery and atomization. Fuel delivery and spray behavior affect combustion, which affects heat transfer to the boiler and the steam supplied to the expander. The expander's response is then observed through measured shaft torque and rotational speed.

This is why we treat the system as a coupled engineering process. We will vary only the measured bulk WCO temperature immediately upstream of the atomizer. Other operating conditions, including target fuel mass flow, combustion air, equipment configuration and the brake-load sequence, must remain consistent within the approved operating envelope.

The framework is a causal basis for the experiment, not a claim that every intermediate effect has already been measured or proven for our apparatus.

### Slide 6 — Neil: Bounded research gap (0:40)

We are not claiming that WCO preheating, atomization, waste-oil boilers or external-combustion steam-power systems are new. The contribution we are proposing is narrower: measuring how the actual temperature of one characterized raw-WCO batch at the atomizer inlet relates to the shaft-power-versus-load performance of this proposed boiler and steam-expander arrangement, while accounting for all concurrent energy inputs.

The result will apply only to the characterized batch, selected apparatus and tested safe operating range. We will not generalize beyond that evidence.

**Handoff to Ernest:** “That establishes the research question. Ernest will now explain how the proposed system converts fuel energy into mechanical shaft output and how that output is measured.”

---

### Slide 7 — Ernest: Proposed system (0:55)

The proposed system has six functional stages. First is storage of one traceable and characterized WCO batch. Second is fuel conditioning and controlled delivery. Third is the burner and atomizer, operating with combustion air. Fourth is the boiler, where heat is transferred to water to generate steam. Fifth is the steam expander, which converts part of the steam energy into mechanical work. Sixth is the brake or dynamometer, which applies load and allows us to measure the resulting shaft output.

The overall energy path is fuel chemical energy, converted through combustion heat and steam energy, into mechanical shaft output. The diagram is a functional proposal, not an as-built equipment layout. The expander, burner, boiler, pump and brake have not been finalized or confirmed as available.

### Slide 8 — Ernest: Engineering basis and design dependencies (0:55)

The components must be selected as a connected system. On the fuel side, measured WCO properties guide filtration, heating, pump and atomizer selection. Because temperature affects density as well as viscosity, pump speed or a fixed volumetric setting cannot by itself prove that mass flow is equal between treatments.

On the thermal side, the burner must provide the heat required by the selected boiler and expander operating conditions. Steam pressure, temperature, flow and, where relevant, quality must be measured at defined physical locations. Pressure and temperature alone do not establish steam quality in a two-phase region.

On the mechanical side, the expander must be matched to the available steam conditions and the brake must safely absorb the load. A small reciprocating steam engine is the leading candidate, while an impulse turbine remains an alternative. Final ratings and operating values depend on equipment verification, facility capability, calculations, cost and qualified safety review. We will not invent those values in the proposal.

### Slide 9 — Ernest: Direct shaft-power measurement (0:40)

Our useful output is mechanical shaft power. It is determined from torque multiplied by angular speed. Torque may be measured using a verified force-and-reaction-arm arrangement or a calibrated torque transducer. Rotational speed is measured using a suitable tachometer or encoder.

The measurements must be synchronized. We calculate the torque-speed product for the accepted data interval, rather than estimating shaft output from steam enthalpy or reporting generator-terminal electricity. No generator is included in our proposed system.

**Handoff to Malgapo:** “The proposed conversion system and direct output measurement are now defined. Malgapo will explain how the temperature treatments are compared and how performance is evaluated.”

---

### Slide 10 — Malgapo: Experimental design (0:55)

The experiment has one independent variable: the measured bulk temperature of the WCO immediately upstream of the atomizer. We will compare three feasible levels, labelled T1, T2 and T3. These labels do not represent selected numerical setpoints. The actual levels will be determined only after characterizing the batch, evaluating its rheology, validating the fuel circuit without ignition, reviewing measurement uncertainty and obtaining the required safety approval.

For a fair comparison, we will use the same characterized batch and maintain the target fuel mass flow, combustion-air condition, burner and atomizer configuration, approved expander-inlet state target, and common brake-load sequence. The load sweep is the operating sequence used to map performance; it is not a second independent research factor.

### Slide 11 — Malgapo: Procedure and data quality (0:55)

The proposed sequence is to characterize and prepare the batch, validate the fuel circuit without ignition, establish an approved treatment temperature, and then operate the system through the same brake-load sequence. At each accepted load condition, we will record synchronized measurements of shaft torque, rotational speed, fuel input and relevant auxiliary inputs. The system will then be shut down and returned to documented starting conditions before another independent run.

Fuel mass flow must be measured at the relevant delivery plane. Reservoir mass loss alone may not represent the mass reaching the atomizer if fuel is retained in the circuit or moisture changes during heating. We must also distinguish independent runs from repeated sensor readings. A separate startup, steady-state and shutdown cycle after returning to the starting condition constitutes an independent run; multiple samples during one run do not.

Calibration, repeatability, uncertainty and deviations must be documented before differences between temperature levels can be interpreted.

### Slide 12 — Malgapo: Performance evaluation and close (0:40)

Our primary outcome is maximum sustained shaft power over the common brake-load sweep. Our secondary outcome is system-input-to-shaft efficiency. The numerator is measured mechanical shaft power. The denominator includes all fuel-energy inputs, auxiliary electrical real power and external thermal input crossing the declared boundary during the same accepted interval. Each input is counted once. For example, an electric heater is counted as electrical input; its delivered heat must not be added again.

Ultimately, we are not assuming that higher WCO temperature will improve performance. We are proposing a controlled experiment to measure its actual relationship with shaft power and total system efficiency, within a clearly defined and safe operating range.

Thank you. We are now open to your questions.

---

## 3. Likely panel challenges and answer routes

| Challenge | Defensible response | Still unresolved |
|---|---|---|
| Why preheat WCO? | Temperature changes viscosity and density, which affect fuel delivery and atomization. The net system response must be measured rather than assumed. | Batch rheology, circuit response and safe treatment range |
| How will fuel flow remain comparable? | Use gravimetric mass-flow measurement and reconcile the measurement plane with fuel delivered at the atomizer. Pump speed alone is not mass flow. | Selected pump/nozzle and validated non-ignition circuit |
| Why only one WCO batch? | It bounds feedstock variability so the experiment can isolate one temperature variable. | Generalization is limited to the characterized batch and tested apparatus |
| Why direct shaft power? | Torque and rotational speed measure useful mechanical output directly. Steam-side calculations are not a substitute for the shaft measurement. | Final expander/brake and calibrated measurement chain |
| Why all-input efficiency? | Fuel-only efficiency omits electrical auxiliaries and external heat. Concurrent inputs crossing the declared boundary must be synchronized and counted once. | Final utility inventory and instrument channels |
| What about steam quality? | Measure the state at the physical plane needed for each balance. Pressure and temperature alone do not establish quality in a two-phase region. | Facility, sampling method and qualified instrument arrangement |
| Is the system safe? | The proposal does not claim that it is. Qualified PME responsibility, applicable DOLE/host approvals, inspection, protective devices and approved commissioning are required before operation. | Site-specific approvals and physical acceptance |
| Can it fit the budget? | The planning ceiling is ₱40,000, with a conservative base-case target of no more than ₱20,000. Feasibility is not established until quotes and facility requirements are verified. | Facility, apparatus, characterization, calibration, fabrication and inspection costs |

## 4. Delivery and rehearsal checks

- Each presenter confirms their own name, assigned slides and actual contribution.
- Each member understands the entire proposal, including the independent variable, outcomes, shaft-power equation and complete energy boundary.
- Keep the prepared presentation to four contiguous blocks; do not return to speak after handing off.
- During Q&A, any member may answer when invited. The no-return rule applies only to the prepared talk.
- Do not state that a facility, apparatus, instrument, WCO source, quote, calibration, approval or test result is confirmed without evidence.
- Do not invent T1–T3, pressure, steam flow, expander rating, output power, run count or uncertainty values.
- Do not promise emissions reduction, environmental superiority, industrial deployment or population-level significance.
- Rehearse with a timer at natural speaking pace. If a speaker consistently exceeds their 2:30 block, shorten wording without removing a necessary technical qualification.
- Record actual rehearsal date, attendees, elapsed time, missed/unclear points, panel-style questions and agreed corrections in issue #59. Do not mark rehearsal complete before it occurs.
