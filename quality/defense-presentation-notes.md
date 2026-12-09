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

**Paper reference:** Cover page; manuscript title and study framing.

**Deck reference:** Page 1 of 12 · Title slide — “From waste cooking oil to measured shaft power”.

Good day. Our proposal examines whether waste cooking oil temperature immediately before atomization affects the shaft-power performance of a proposed boiler and steam-expander system.

### Slide 2 — Iman: Problem and engineering rationale (1:00)

**Paper reference:** Chapter I — *Introduction*; Chapter I — *Theoretical Framework*, especially “Temperature-Dependent Viscosity and Fuel Delivery” and “Atomization and Spray Formation.”

**Deck reference:** Page 2 of 12 · Section 01, “Problem & Engineering Rationale”.

Waste cooking oil is not a uniform fuel. Its viscosity, density, moisture and residual solids vary with its source and use, so the batch must be characterized before testing.

Temperature matters because heating changes viscosity and density. That affects pumping, metering and atomization. A fixed pump speed or volumetric setting therefore cannot guarantee that the same fuel mass reaches the burner at each temperature.

The effect continues through the system: fuel delivery and spray formation affect combustion; combustion supplies heat to the boiler; the boiler generates steam; and the expander converts steam energy into mechanical output.

Our question is not simply whether WCO can burn or whether it can be preheated. We want to measure whether the actual bulk oil temperature immediately upstream of the atomizer changes the useful shaft output of the complete proposed system.

### Slide 3 — Iman: Objectives, significance and boundaries (1:15)

**Paper reference:** Chapter I — “Statement of the Problem,” “Research Questions,” “Objectives of the Study,” “Scope and Delimitations,” and “Significance of the Study.”

**Deck reference:** Page 3 of 12 · Section 02, “Objectives & Boundaries”.

We will first characterize one traceable batch of raw WCO. We will then compare shaft-power-versus-load maps at three feasible atomizer-inlet temperatures, evaluate system-input-to-shaft efficiency and supporting operating responses, and identify the tested temperature that produces the greatest valid sustained shaft power.

This study can provide measured evidence about how one controllable fuel condition relates to mechanical performance. It can also reveal whether preheating creates fuel-delivery or measurement issues that must be addressed in the design.

The scope is one characterized batch, one independent variable and the tested apparatus and safe operating range. We are not comparing multiple feedstocks, generating electricity, or claiming emissions reduction or commercial readiness. Facility access, equipment, calibration, cost and regulatory requirements remain unverified. No fabrication or firing should occur before qualified review, applicable approvals, inspection and approved commissioning.

**Handoff to Neil:** “With the problem and boundaries established, Neil will explain what prior research already covers and the specific gap we are addressing.”

---

### Slide 4 — Neil: Literature synthesis (0:55)

**Paper reference:** Chapter II — “Philippine Literature and Studies” and “International Literature and Studies.”

**Deck reference:** Page 4 of 12 · Section 03, “Literature Synthesis”.

Prior research addresses several parts of this system. Studies examine WCO properties, conditioning and preheating; others investigate spray formation, atomization and combustion. Related work and technical disclosures cover waste-oil burners, boilers and steam generation. Separate steam-expander studies provide precedents for applying a mechanical load and measuring torque and speed.

These sources support the relevance of our components and methods, but their evidence types differ. Experimental studies report tested conditions. Patents disclose designs but do not prove performance. Standards and engineering references establish methods or requirements, not that our proposed apparatus will work.

### Slide 5 — Neil: Conceptual framework (0:55)

**Paper reference:** Chapter I — “Theoretical Framework” and “Conceptual Framework”; Chapter III — “Variables and Operational Measurements.”

**Deck reference:** Page 5 of 12 · Section 04, “Theoretical & Conceptual Logic”.

Our framework follows the physical conversion chain. WCO temperature can change viscosity and density. Those properties influence fuel delivery and atomization. The spray and delivered mass flow affect combustion, which affects heat transfer to the boiler and the steam supplied to the expander. The expander response is observed through shaft torque and rotational speed.

We therefore treat the machine as a coupled system while changing only the measured WCO temperature immediately upstream of the atomizer. Target fuel mass flow, combustion air, equipment configuration and the common brake-load sequence must remain consistent within the approved operating envelope.

For the comparison, we will also keep the target fuel mass flow, combustion-air condition, burner and atomizer configuration, approved expander-inlet state target, common brake-load sequence and steady-state acceptance rules consistent within the approved operating envelope. This is the causal basis for our experiment, not a claim that every intermediate effect has already been demonstrated on our apparatus.

### Slide 6 — Neil: Bounded research gap (0:40)

**Paper reference:** Chapter II — “Comparative Synthesis” and its “Research Gap” subsection; also Chapter I — “Introduction” for the explicit novelty boundary.

**Deck reference:** Page 6 of 12 · Section 05, “Bounded Research Gap”.

We do not claim that WCO preheating, atomization, waste-oil boilers or steam-power systems are new. Our narrower contribution is to measure how the temperature of one characterized raw-WCO batch at the atomizer inlet relates to the shaft-power-versus-load performance of this proposed boiler and steam-expander arrangement, with all concurrent energy inputs accounted for.

The findings will apply only to the characterized batch, selected apparatus and tested safe operating range.

**Handoff to Ernest:** “Ernest will now explain the proposed engineering system and how its useful mechanical output will be measured.”

---

### Slide 7 — Ernest: Proposed system (0:55)

**Paper reference:** Chapter III — “System Description and Experimental Boundary”; **Figure 1, printed page 21**.

**Deck reference:** Page 7 of 12 · Section 06, “Proposed System”.

The slide shows the paper's actual Figure 1, arranged left to right so the six functional stages can be followed across the page: WCO conditioning; preheating and delivery; burner and atomizer; boiler/steam generator; steam expander; and brake/dynamometer. The lower part of the same figure retains the process streams, measurement planes, synchronized data record and system-input-to-shaft energy boundary.

Read it as the proposed prototype's design representation. It is a conceptual system schematic, not a photograph, fabrication drawing or evidence that the apparatus has been built. The final equipment, ratings and operating limits remain subject to verification and qualified review.

### Slide 8 — Ernest: Engineering basis and design inputs (0:55)

**Paper reference:** Chapter I — “Theoretical Framework,” particularly “Steam Expansion and Brake-Shaft Power” and “System-Input-to-Shaft Energy Boundary”; Chapter III — “Feedstock Properties to Be Characterized,” “System Description and Experimental Boundary,” “Research Instruments,” and “Research Design.”

**Deck reference:** Page 8 of 12 · Section 07, “Engineering Basis”.

Our design inputs fall into five connected groups. First are the feedstock inputs: the WCO batch and its measured density, viscosity, moisture and heating value. Second are the fuel-delivery inputs: the target fuel mass flow, atomizer-inlet temperature and the fuel circuit's pressure and flow capability. Third are the combustion and boiler inputs: atomizer and burner requirements, combustion-air condition, feedwater condition, and the steam-generation duty and operating conditions. Fourth are the expander and load inputs: the selected expander's required steam-inlet state, its operating limits, and the brake-load and shaft-measurement requirements. Finally, the whole design is constrained by available facilities, verified component ratings, measurement capability, budget and qualified safety approval.

These inputs guide equipment selection and sizing; they are not all numerical values already fixed in the proposal. A small reciprocating steam engine is the leading expander candidate, while an impulse turbine remains an alternative. Final ratings, pressure, flow and setpoints depend on verified equipment, facility capability, calculations, cost and qualified review. We will not invent those values.

### Slide 9 — Ernest: Direct shaft-power measurement (0:40)

**Paper reference:** Chapter III — “Data Reduction and Calculations,” especially “Shaft Torque and Rotational Speed” and “Brake/Shaft Power”; supporting instrument details in “Research Instruments.”

**Deck reference:** Page 9 of 12 · Section 08, “Direct Output Measurement”.

Our useful output is mechanical shaft power, calculated as torque multiplied by angular speed: the brake power is torque times angular speed. The deck also expresses angular speed as two pi times rotational speed in revolutions per minute, divided by sixty, giving radians per second. Torque may be measured using a verified force-and-reaction-arm arrangement or a calibrated torque transducer. A tachometer or encoder measures rotational speed.

These measurements must be synchronized over the accepted interval. We measure shaft output directly rather than infer it from steam enthalpy. No electrical generator is included.

**Handoff to Malgapo:** “The proposed system and its output measurement are defined. Malgapo will explain the controlled comparison and performance evaluation.”

---

### Slide 10 — Malgapo: Experimental design (0:55)

**Paper reference:** Chapter III — “Research Design” and “Variables and Operational Measurements.”

**Deck reference:** Page 10 of 12 · Section 09, “Experimental Design”.

The sole independent variable is the measured bulk WCO temperature immediately upstream of the atomizer. We will compare three feasible levels, labelled T1, T2 and T3. These are labels, not selected setpoints. Numerical temperatures will be chosen only after batch characterization, rheology review, non-ignition circuit validation, uncertainty assessment and safety approval.

For a fair comparison, we will use the same batch and maintain target fuel mass flow, combustion-air condition, burner and atomizer configuration, approved expander-inlet state target and common brake-load sequence. The load sweep maps performance; it is not a second independent factor.

### Slide 11 — Malgapo: Procedure and data quality (0:55)

**Paper reference:** Chapter III — “Experimental Procedure,” “Research Instruments,” “Reliability, Validity, and Quality Control,” and “Safety Considerations.”

**Deck reference:** Page 11 of 12 · Section 10, “Test Sequence & Data Quality”.

The proposed procedure is to characterize and prepare the batch, validate the fuel circuit without ignition, establish an approved temperature, and operate through the same brake-load sequence. We will record synchronized shaft torque, speed, fuel input and relevant auxiliary inputs, then shut down and return the system to documented starting conditions before another independent run.

Fuel mass flow must be measured at the relevant delivery plane. Reservoir mass loss alone may not equal the mass reaching the atomizer if fuel remains in the circuit or moisture changes during heating.

A separate startup, steady-state and shutdown cycle after returning to starting conditions is an independent run. Repeated sensor samples within one run are not independent replicates. Calibration, repeatability, uncertainty and deviations must be documented before comparing treatments.

### Slide 12 — Malgapo: Performance evaluation and close (0:40)

**Paper reference:** Chapter III — “Data Reduction and Calculations,” especially “Maximum Sustained Shaft Power” and “System-Input-to-Shaft Efficiency”; also “Performance-Map Analysis and Statistical Treatment.”

**Deck reference:** Page 12 of 12 · Section 11, “Performance Evaluation”.

Our primary outcome is maximum valid sustained shaft power over the common load sweep. Our secondary outcome is system-input-to-shaft efficiency: measured shaft power divided by the sum of fuel-energy input, auxiliary electrical real power and external thermal input crossing the declared boundary during the same synchronized interval. Express the ratio as a percentage, and count each input once.

We are not assuming that hotter oil improves performance. We are proposing a controlled experiment to measure its actual relationship with shaft power and overall system efficiency.

Thank you. We welcome your questions.

---

## 3. Likely panel challenges and answer routes

| Challenge | Paper reference | Defensible response | Still unresolved |
|---|---|---|---|
| Why preheat WCO? | Chapter I — Introduction; Theoretical Framework, “Temperature-Dependent Viscosity and Fuel Delivery” | Temperature changes viscosity and density, which affect fuel delivery and atomization. The net system response must be measured rather than assumed. | Batch rheology, circuit response and safe treatment range |
| Where should the metering pump sit relative to the preheater? | Chapter III — “System Description and Experimental Boundary” and “Research Instruments” | Neither extreme should be selected by assumption. A pump before the final heater avoids the highest oil temperature but must handle cold/high-viscosity suction and startup torque. A pump after a high-temperature preheater may exceed seal/material limits and lose suction margin; residual moisture may form vapor and contribute to loss of prime or cavitation. A candidate compromise is mild reservoir conditioning before the pump, followed by final controlled inline heating downstream near the atomizer. This is only a concept to evaluate, not a selected design; mild preheating does not prove adequate NPSH or eliminate vapor risk. | **Unresolved; no placement or setpoint selected.** Verify actual WCO viscosity, density and moisture; pump inlet temperature/flow and suction pressure drop; NPSH/vapor-pressure margin; supplier-confirmed wetted-material and seal limits; relief/pressure design; and enclosed non-ignition circuit performance. |
| How will fuel flow remain comparable? | Chapter III — “Feedstock Properties to Be Characterized,” “Variables and Operational Measurements,” and “Research Instruments” | Use gravimetric mass-flow measurement and reconcile the measurement plane with fuel delivered at the atomizer. Pump speed alone is not mass flow. | Selected pump/nozzle and validated non-ignition circuit |
| Why only one WCO batch? | Chapter I — “Scope and Delimitations”; Chapter III — “Feedstock Selection and Preparation” | It bounds feedstock variability so the experiment can isolate one temperature variable. | Generalization is limited to the characterized batch and tested apparatus |
| Why direct shaft power? | Chapter I — Theoretical Framework, “Steam Expansion and Brake-Shaft Power”; Chapter III — “Data Reduction and Calculations” | Torque and rotational speed measure useful mechanical output directly. Steam-side calculations are not a substitute for the shaft measurement. | Final expander/brake and calibrated measurement chain |
| Why all-input efficiency? | Chapter I — Theoretical Framework, “System-Input-to-Shaft Energy Boundary”; Chapter III — “System Description and Experimental Boundary” and “Data Reduction and Calculations” | Fuel-only efficiency omits electrical auxiliaries and external heat. Concurrent inputs crossing the declared boundary must be synchronized and counted once. | Final utility inventory and instrument channels |
| What about steam quality? | Chapter I — Theoretical Framework, “Steam Expansion and Brake-Shaft Power”; Chapter III — “System Description and Experimental Boundary” | Measure the state at the physical plane needed for each balance. Pressure and temperature alone do not establish quality in a two-phase region. | Facility, sampling method and qualified instrument arrangement |
| Is the system safe? | Chapter III — “Safety Considerations” and “Experimental Procedure,” Phase 1: Design Review and Safety Approval | The proposal does not claim that it is. Qualified PME responsibility, applicable DOLE/host approvals, inspection, protective devices and approved commissioning are required before operation. | Site-specific approvals and physical acceptance |
| Can it fit the budget? | Chapter I — “Scope and Delimitations”; Chapter III — “Proposed Research Implementation Schedule” (cost assumptions/implementation constraints) | The planning ceiling is ₱40,000, with a conservative base-case target of no more than ₱20,000. Feasibility is not established until quotes and facility requirements are verified. | Facility, apparatus, characterization, calibration, fabrication and inspection costs |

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
