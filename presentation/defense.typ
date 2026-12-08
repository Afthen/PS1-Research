// Twelve-slide, 10:00 four-member Project Study 1 proposal-defense deck.
// Four uninterrupted speaker blocks; 2:30 per member. Q&A follows the prepared talk.
#let slide-page-width = 13.333in
#let slide-page-height = 7.5in
#let slide-page-margin-x = 0.72in
#let slide-page-margin-y = 0.52in
#let slide-body-font-size = 14pt
#let slide-body-leading = 0.92em
#let slide-paragraph-spacing = 0.25em
#let slide-equation-font-size = 24pt
#let slide-kicker-font-size = 9pt
#let slide-title-font-size = 29pt
#let slide-card-title-font-size = 16pt
#let slide-body-font-size-compact = 12pt
#let slide-equation-detail-font-size = 18pt
#let slide-small-font-size = 10pt
#let slide-footer-font-size = 8pt
#let slide-cover-title-font-size = 38pt
#let slide-cover-subtitle-font-size = 19pt
#let slide-cover-author-font-size = 12pt
#let slide-emphasis-font-size = 21pt
#let slide-flow-label-font-size = 22pt
#let slide-flow-conclusion-font-size = 24pt
#let slide-output-equation-font-size = 28pt
#let slide-treatment-font-size = 26pt
#let slide-system-summary-font-size = 17pt
#let slide-closing-font-size = 15pt
#let slide-gap-5 = 5pt
#let slide-gap-7 = 7pt
#let slide-gap-8 = 8pt
#let slide-gap-9 = 9pt
#let slide-gap-10 = 10pt
#let slide-gap-12 = 12pt
#let slide-gap-14 = 14pt
#let slide-gap-15 = 15pt
#let slide-gap-16 = 16pt
#let slide-gap-17 = 17pt
#let slide-gap-18 = 18pt
#let slide-gap-20 = 20pt
#let slide-gap-22 = 22pt
#let slide-gap-24 = 24pt
#let slide-gap-26 = 26pt
#let slide-gap-27 = 27pt
#let slide-gap-30 = 30pt
#let slide-gap-46 = 46pt
#let slide-grid-gutter-10 = 10pt
#let slide-grid-gutter-12 = 12pt
#let slide-grid-gutter-15 = 15pt
#let slide-grid-gutter-18 = 18pt
#let slide-grid-gutter-20 = 20pt
#let slide-grid-gutter-22 = 22pt
#let slide-grid-gutter-24 = 24pt
#let slide-grid-gutter-26 = 26pt
#let slide-primary-rule-weight = 1
#let slide-secondary-rule-weight = 0.5

#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative

#set page(
  width: slide-page-width,
  height: slide-page-height,
  margin: (x: slide-page-margin-x, y: slide-page-margin-y),
  fill: rgb("#000000"),
)
#set text(font: "Libertinus Serif", size: slide-body-font-size, fill: rgb("#FFFFFF"), lang: "en")
#set par(leading: slide-body-leading, spacing: slide-paragraph-spacing)
#set heading(numbering: none)
#show math.equation: set text(size: slide-equation-font-size)

#let ink = rgb("#FFFFFF")
#let muted = rgb("#858585")
#let faint = rgb("#BDBDBD")
#let kicker(value) = text(size: slide-kicker-font-size, weight: "bold", fill: muted)[#value]
#let slide-title(value) = text(size: slide-title-font-size, weight: "bold", fill: ink)[#value]
#let card-title(value) = text(size: slide-card-title-font-size, weight: "bold", fill: ink)[#value]
#let body(value) = text(size: slide-body-font-size-compact, fill: ink)[#value]
#let small(value) = text(size: slide-small-font-size, fill: faint)[#value]
#let rule(weight: 1) = context {
  let cap-height = measure({
    set text(font: "Libertinus Serif", size: slide-body-font-size, top-edge: "bounds", bottom-edge: "bounds")
    [M]
  }).height
  let stroke-width = cap-height * float(sys.inputs.at("presentation-rule-stem-ratio")) * weight
  line(length: 100%, stroke: stroke-width + muted)
}
#let foot(n, speaker) = [
  #v(1fr)
  #rule(weight: slide-secondary-rule-weight)
  #v(slide-gap-5)
  #grid(
    columns: (1fr, auto),
    gutter: slide-grid-gutter-12,
    [#text(size: slide-footer-font-size, fill: muted)[PRESENTER · #speaker]],
    [#align(right)[#text(size: slide-footer-font-size, fill: muted)[PROJECT STUDY 1  ·  10-MINUTE PROPOSAL DEFENSE  ·  #n / 12]]],
  )
]
#let head(section, title) = [
  #kicker(section)
  #v(slide-gap-12)
  #slide-title(title)
  #v(slide-gap-16)
]
#let panel(label, title, detail) = [
  #kicker(label)
  #v(slide-gap-8)
  #card-title(title)
  #v(slide-gap-7)
  #body(detail)
]

// 01 — 0:15 — IMAN
#align(center)[
  #v(slide-gap-46)
  #kicker("PROJECT STUDY 1  ·  9 DECEMBER 2026")
  #v(slide-gap-27)
  #text(size: slide-cover-title-font-size, weight: "bold", fill: ink)[From waste cooking oil#linebreak()to measured shaft power]
  #v(slide-gap-20)
  #rule(weight: slide-primary-rule-weight)
  #v(slide-gap-18)
  #text(size: slide-cover-subtitle-font-size, fill: ink)[Effect of atomizer-inlet WCO temperature#linebreak()in a proposed boiler–steam-expander system]
  #v(slide-gap-30)
  #text(size: slide-cover-author-font-size)[Barotilla  ·  Dangka  ·  Enriquez  ·  Malgapo]
]
#foot("01", "IMAN")
#pagebreak()

// 02 — 1:00 — IMAN
#head("01  /  PROBLEM & ENGINEERING RATIONALE", "The fuel condition affects the whole conversion chain.")
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: slide-grid-gutter-20,
  [
    #panel("FEEDSTOCK", "Variable WCO", "Used cooking oil can vary in viscosity, density, moisture and residual solids. Its actual batch properties must be characterized.")
  ],
  [
    #panel("FUEL DELIVERY", "Temperature matters", "Heating changes viscosity and density. That can change pumping, metering and the spray formed at the atomizer.")
  ],
  [
    #panel("SYSTEM RESPONSE", "Output is coupled", "Atomization and combustion affect heat transfer to the boiler, steam expansion and ultimately mechanical shaft output.")
  ],
)
#v(slide-gap-22)
#rule()
#v(slide-gap-18)
#align(center)[
  #text(size: slide-emphasis-font-size, weight: "bold")[Does atomizer-inlet WCO temperature change shaft-power performance?]
  #v(slide-gap-12)
  #small("The net effect must be measured; improved atomization or hotter fuel does not automatically mean higher useful output.")
]
#foot("02", "IMAN")
#pagebreak()

// 03 — 1:15 — IMAN
#head("02  /  OBJECTIVES & BOUNDARIES", "A focused question, not a broad fuel comparison.")
#grid(
  columns: (1.05fr, 0.95fr),
  gutter: slide-grid-gutter-26,
  [
    #kicker("WHAT THE STUDY WILL DETERMINE")
    #v(slide-gap-10)
    #card-title("Characterize → compare → evaluate")
    #v(slide-gap-10)
    #body("1. Characterize one traceable WCO batch.\n2. Compare shaft-power-versus-load maps at three feasible atomizer-inlet temperatures.\n3. Evaluate system-input-to-shaft efficiency and supporting operating responses.\n4. Identify the best valid tested temperature condition.")
    #v(slide-gap-12)
    #small("The best tested condition is selected from the measured maps; it is not a fourth treatment.")
  ],
  [
    #kicker("WHAT THE STUDY DOES NOT CLAIM")
    #v(slide-gap-10)
    #card-title("Bounded scope")
    #v(slide-gap-10)
    #body("One characterized raw-WCO batch · one independent variable · the tested apparatus and safe operating envelope.\n\nNo generator, multi-feedstock comparison, emissions-performance claim, commercial-readiness claim or population-wide conclusion.")
    #v(slide-gap-12)
    #small("Facility access, equipment, calibration, costs and regulatory approvals remain to be verified.")
  ],
)
#v(slide-gap-16)
#rule()
#v(slide-gap-12)
#align(center)[#text(size: slide-body-font-size-compact, weight: "bold")[No fabrication, pressure testing or firing before qualified review, applicable approvals, inspection and approved commissioning.]]
#foot("03", "IMAN")
#pagebreak()

// 04 — 0:55 — NEIL
#head("03  /  LITERATURE SYNTHESIS", "The building blocks already exist in prior research.")
#grid(
  columns: (1fr, 1fr),
  gutter: slide-grid-gutter-22,
  [
    #panel("FUEL & COMBUSTION", "WCO properties and preheating", "Studies address waste-oil variability, fuel conditioning, preheating, viscosity and combustion behavior. These establish why feedstock characterization and controlled delivery matter.")
    #v(slide-gap-18)
    #panel("ATOMIZATION", "Spray formation", "Research on spray and atomization shows that fuel properties and operating conditions influence how liquid fuel is dispersed and prepared for combustion.")
  ],
  [
    #panel("THERMAL SYSTEMS", "Boilers and steam", "Prior work and technical disclosures cover waste-oil combustion, boiler heat transfer and steam-generation arrangements.")
    #v(slide-gap-18)
    #panel("MECHANICAL OUTPUT", "Steam expanders", "Steam-engine and expander precedents support the use of a mechanical load and torque/speed measurement to characterize shaft output.")
  ],
)
#v(slide-gap-16)
#rule()
#v(slide-gap-10)
#small("The review includes experimental studies, method precedents, patents and standards. These source types are not interchangeable; patent disclosures do not prove tested performance.")
#foot("04", "NEIL")
#pagebreak()

// 05 — 0:55 — NEIL
#head("04  /  THEORETICAL & CONCEPTUAL LOGIC", "Trace the effect from fuel temperature to shaft output.")
#grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  gutter: slide-grid-gutter-10,
  [
    #align(center)[#card-title("WCO temperature") #v(slide-gap-8) #small("Measured before atomizer")]
  ],
  [#align(center)[#text(size: slide-flow-label-font-size, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Fuel properties") #v(slide-gap-8) #small("Viscosity + density")]
  ],
  [#align(center)[#text(size: slide-flow-label-font-size, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Delivery + spray") #v(slide-gap-8) #small("Mass flow + atomization")]
  ],
)
#align(center)[#text(size: slide-flow-conclusion-font-size, weight: "bold")[↓]]
#grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  gutter: slide-grid-gutter-10,
  [
    #align(center)[#card-title("Combustion") #v(slide-gap-8) #small("Heat release")]
  ],
  [#align(center)[#text(size: slide-flow-label-font-size, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Steam generation") #v(slide-gap-8) #small("Boiler heat transfer")]
  ],
  [#align(center)[#text(size: slide-flow-label-font-size, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Shaft output") #v(slide-gap-8) #small("Torque × speed")]
  ],
)
#v(slide-gap-18)
#rule()
#v(slide-gap-12)
#align(center)[#text(size: slide-body-font-size-compact)[The study tests the system-level response while holding the other declared operating conditions as consistent as practicable.]]
#foot("05", "NEIL")
#pagebreak()

// 06 — 0:40 — NEIL
#head("05  /  BOUNDED RESEARCH GAP", "The contribution is the controlled measurement.")
#grid(
  columns: (1fr, 1fr),
  gutter: slide-grid-gutter-26,
  [
    #kicker("ALREADY COVERED")
    #v(slide-gap-10)
    #body("WCO preheating\nAtomization and spray\nWaste-oil combustion\nBoiler and steam systems\nExternal-combustion power concepts")
  ],
  [
    #kicker("WHAT THIS STUDY WILL TEST")
    #v(slide-gap-10)
    #text(size: slide-emphasis-font-size, weight: "bold")[Measured raw-WCO atomizer-inlet temperature]
    #v(slide-gap-8)
    #body("↓\nDirect shaft-power-versus-load response")
    #v(slide-gap-8)
    #text(size: slide-body-font-size-compact)[With synchronized all-input energy accounting]
  ],
)
#v(slide-gap-18)
#rule()
#v(slide-gap-12)
#align(center)[#text(size: slide-body-font-size-compact, weight: "bold")[No claim that the architecture, WCO preheating or individual components are new.]]
#v(slide-gap-7)
#align(center)[#small("Contribution is limited to one characterized batch, the selected apparatus and the tested safe operating range.")]
#foot("06", "NEIL")
#pagebreak()

// 07 — 0:55 — ERNEST
#head("06  /  PROPOSED SYSTEM", "Follow the energy from the feedstock to the brake.")
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: slide-grid-gutter-15,
  [
    #panel("01", "WCO storage", "One traceable, characterized batch")
    #v(slide-gap-15)
    #panel("02", "Condition + deliver", "Prepare, heat and meter fuel")
  ],
  [
    #panel("03", "Burner + atomizer", "Mix fuel spray with combustion air")
    #v(slide-gap-15)
    #panel("04", "Boiler", "Transfer heat to water and generate steam")
  ],
  [
    #panel("05", "Steam expander", "Convert steam energy to shaft work")
    #v(slide-gap-15)
    #panel("06", "Brake / dynamometer", "Apply load and measure mechanical output")
  ],
)
#v(slide-gap-18)
#rule()
#v(slide-gap-14)
#align(center)[#text(size: slide-system-summary-font-size, weight: "bold")[Fuel chemical energy → heat → steam energy → mechanical shaft output]]
#v(slide-gap-10)
#align(center)[#small("Original proposed functional arrangement · not an as-built drawing · no generator included")]
#foot("07", "ERNEST")
#pagebreak()

// 08 — 0:55 — ERNEST
#head("07  /  ENGINEERING BASIS", "Each stage has to match the next stage.")
#grid(
  columns: (1fr, 1fr),
  gutter: slide-grid-gutter-24,
  [
    #panel("FUEL SIDE", "Condition and atomize", "Measured WCO properties guide filtration, heating, pump and atomizer selection. Temperature affects density and viscosity, so volumetric settings alone cannot establish equal fuel mass flow.")
    #v(slide-gap-18)
    #panel("THERMAL SIDE", "Combustion and steam", "The burner supplies heat to the boiler. Steam state and flow must be measured at defined physical planes; pressure and temperature alone do not establish quality in a two-phase region.")
  ],
  [
    #panel("MECHANICAL SIDE", "Expander and load", "The expander converts steam energy into rotation. A brake/dynamometer applies a controlled load while torque and rotational speed are measured.")
    #v(slide-gap-18)
    #panel("DESIGN STATUS", "Selection remains conditional", "The small reciprocating steam engine is a candidate; an impulse turbine is an alternative. Ratings, pressure, flow and setpoints depend on verified equipment, facility capability, calculations and qualified review.")
  ],
)
#v(slide-gap-15)
#rule()
#v(slide-gap-10)
#align(center)[#small("The system is a proposal. No component is represented as procured, fabricated, commissioned or safety-approved.")]
#foot("08", "ERNEST")
#pagebreak()

// 09 — 0:40 — ERNEST
#head("08  /  DIRECT OUTPUT MEASUREMENT", "Measure torque and speed at the shaft.")
#align(center)[
  #v(slide-gap-12)
  #text(size: slide-output-equation-font-size, weight: "bold")[$P_b = tau omega$]
  #v(slide-gap-10)
  #text(size: slide-equation-detail-font-size)[$omega = (2 pi N) / 60$]
]
#v(slide-gap-16)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: slide-grid-gutter-18,
  [
    #panel("TORQUE", "Mechanical moment", "Measure force at a verified perpendicular arm, or use a calibrated torque transducer.")
  ],
  [
    #panel("SPEED", "Rotational rate", "Measure shaft speed using a verified tachometer or encoder.")
  ],
  [
    #panel("POWER", "Synchronized product", "Calculate power from synchronized torque and angular-speed samples over the accepted interval.")
  ],
)
#v(slide-gap-14)
#rule()
#v(slide-gap-10)
#align(center)[#small("Useful output is mechanical shaft power—not inferred steam power and not generator-terminal electricity.")]
#foot("09", "ERNEST")
#pagebreak()

// 10 — 0:55 — MALGAPO
#head("09  /  EXPERIMENTAL DESIGN", "Change one factor. Keep the comparison fair.")
#align(center)[
  #kicker("SOLE INDEPENDENT VARIABLE · MEASURED IMMEDIATELY BEFORE THE ATOMIZER")
  #v(slide-gap-8)
  #text(size: slide-flow-conclusion-font-size, weight: "bold")[#independent_variable]
]
#v(slide-gap-18)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: slide-grid-gutter-18,
  [
    #align(center)[#text(size: slide-treatment-font-size, weight: "bold")[T1] #v(slide-gap-5) #small("Lower feasible level")]
  ],
  [
    #align(center)[#text(size: slide-treatment-font-size, weight: "bold")[T2] #v(slide-gap-5) #small("Intermediate level")]
  ],
  [
    #align(center)[#text(size: slide-treatment-font-size, weight: "bold")[T3] #v(slide-gap-5) #small("Higher feasible level")]
  ],
)
#v(slide-gap-18)
#rule()
#v(slide-gap-14)
#grid(
  columns: (1fr, 1fr),
  gutter: slide-grid-gutter-24,
  [
    #kicker("HOLD CONSISTENT")
    #v(slide-gap-8)
    #body("Same characterized batch\nTarget fuel mass flow\nCombustion-air condition\nBurner/atomizer configuration")
  ],
  [
    #kicker("REPEAT THE SAME SEQUENCE")
    #v(slide-gap-8)
    #body("Approved expander-inlet state target\nCommon brake-load sweep\nSame steady-state acceptance rules")
  ],
)
#v(slide-gap-10)
#align(center)[#small("T1–T3 are labels, not selected numerical setpoints. Feasible levels follow characterization, circuit validation, uncertainty review and safety approval.")]
#foot("10", "MALGAPO")
#pagebreak()

// 11 — 0:55 — MALGAPO
#head("10  /  TEST SEQUENCE & DATA QUALITY", "A valid comparison depends on valid measurements.")
#grid(
  columns: (1fr, 1fr),
  gutter: slide-grid-gutter-24,
  [
    #kicker("PROPOSED RUN")
    #v(slide-gap-9)
    #body("1. Characterize and prepare one batch.\n2. Validate the fuel circuit without ignition.\n3. Establish the approved treatment temperature.\n4. Operate through the same brake-load sequence.\n5. Record synchronized steady-state data.\n6. Shut down and return to documented starting conditions before the next independent run.")
  ],
  [
    #kicker("MEASUREMENT INTEGRITY")
    #v(slide-gap-9)
    #body("Measure fuel mass flow at the relevant delivery plane; pump speed is not mass flow.\n\nSynchronize torque, speed, fuel input and auxiliary inputs over the same accepted interval.\n\nA new independent run requires a separate startup–steady-state–shutdown cycle. Multiple time samples within one run are not independent replicates.")
  ],
)
#v(slide-gap-17)
#rule()
#v(slide-gap-12)
#align(center)[#text(size: slide-body-font-size-compact, weight: "bold")[Calibration, repeatability, uncertainty and deviations must be documented before interpreting differences.]]
#foot("11", "MALGAPO")
#pagebreak()

// 12 — 0:40 — MALGAPO
#head("11  /  PERFORMANCE EVALUATION", "Count every input once. Compare synchronized output.")
#align(center)[
  #text(size: slide-flow-conclusion-font-size, weight: "bold")[$eta_"sys" = P_b / dot(E)_"in" times 100%$]
  #v(slide-gap-10)
  #text(size: slide-body-font-size-compact)[Fuel energy + auxiliary electrical real power + external thermal input]
]
#v(slide-gap-18)
#grid(
  columns: (1fr, 1fr),
  gutter: slide-grid-gutter-24,
  [
    #kicker("PRIMARY OUTCOME")
    #v(slide-gap-7)
    #card-title(primary_outcome_label)
    #v(slide-gap-8)
    #body("Maximum valid sustained shaft power over the common load sweep.")
  ],
  [
    #kicker("SECONDARY OUTCOME")
    #v(slide-gap-7)
    #card-title(secondary_outcome_label)
    #v(slide-gap-8)
    #body("System-input-to-shaft efficiency at synchronized operating conditions.")
  ],
)
#v(slide-gap-14)
#rule()
#v(slide-gap-10)
#align(center)[#text(size: slide-closing-font-size, weight: "bold")[One characterized batch · one controlled temperature variable · measured mechanical output]]
#v(slide-gap-7)
#align(center)[#text(size: slide-card-title-font-size, weight: "bold")[Thank you. We welcome your questions.]]
#foot("12", "MALGAPO")
