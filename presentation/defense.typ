// Twelve-slide, 10:00 four-member Project Study 1 proposal-defense deck.
// Four uninterrupted speaker blocks; 2:30 per member. Q&A follows the prepared talk.
#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative

#set page(
  width: 13.333in,
  height: 7.5in,
  margin: (x: 0.72in, y: 0.52in),
  fill: rgb("#000000"),
)
#set text(font: "Libertinus Serif", size: 14pt, fill: rgb("#FFFFFF"), lang: "en")
#set par(leading: 0.92em, spacing: 0.25em)
#set heading(numbering: none)
#show math.equation: set text(size: 24pt)

#let ink = rgb("#FFFFFF")
#let muted = rgb("#858585")
#let faint = rgb("#BDBDBD")
#let kicker(value) = text(size: 9pt, weight: "bold", fill: muted)[#value]
#let slide-title(value) = text(size: 29pt, weight: "bold", fill: ink)[#value]
#let card-title(value) = text(size: 16pt, weight: "bold", fill: ink)[#value]
#let body(value) = text(size: 12pt, fill: ink)[#value]
#let small(value) = text(size: 10pt, fill: faint)[#value]
#let presentation-rule-stroke(size: 14pt) = context {
  let cap-height = measure({
    set text(font: "Libertinus Serif", size: size, top-edge: "bounds", bottom-edge: "bounds")
    [M]
  }).height
  cap-height * float(sys.inputs.at("presentation-rule-stem-ratio"))
}
#let rule() = line(length: 100%, stroke: presentation-rule-stroke() + muted)
#let foot(n, speaker) = [
  #v(1fr)
  #line(length: 100%, stroke: presentation-rule-stroke() / 2 + muted)
  #v(5pt)
  #grid(
    columns: (1fr, auto),
    gutter: 12pt,
    [#text(size: 8pt, fill: muted)[PRESENTER · #speaker]],
    [#align(right)[#text(size: 8pt, fill: muted)[PROJECT STUDY 1  ·  10-MINUTE PROPOSAL DEFENSE  ·  #n / 12]]],
  )
]
#let head(section, title) = [
  #kicker(section)
  #v(12pt)
  #slide-title(title)
  #v(16pt)
]
#let panel(label, title, detail) = [
  #kicker(label)
  #v(8pt)
  #card-title(title)
  #v(7pt)
  #body(detail)
]

// 01 — 0:15 — IMAN
#align(center)[
  #v(46pt)
  #kicker("PROJECT STUDY 1  ·  9 DECEMBER 2026")
  #v(27pt)
  #text(size: 38pt, weight: "bold", fill: ink)[From waste cooking oil#linebreak()to measured shaft power]
  #v(20pt)
  #rule()
  #v(18pt)
  #text(size: 19pt, fill: ink)[Effect of atomizer-inlet WCO temperature#linebreak()in a proposed boiler–steam-expander system]
  #v(30pt)
  #text(size: 12pt)[Barotilla  ·  Dangka  ·  Enriquez  ·  Malgapo]
]
#foot("01", "IMAN")
#pagebreak()

// 02 — 1:00 — IMAN
#head("01  /  PROBLEM & ENGINEERING RATIONALE", "The fuel condition affects the whole conversion chain.")
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 20pt,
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
#v(22pt)
#rule()
#v(18pt)
#align(center)[
  #text(size: 21pt, weight: "bold")[Does atomizer-inlet WCO temperature change shaft-power performance?]
  #v(12pt)
  #small("The net effect must be measured; improved atomization or hotter fuel does not automatically mean higher useful output.")
]
#foot("02", "IMAN")
#pagebreak()

// 03 — 1:15 — IMAN
#head("02  /  OBJECTIVES & BOUNDARIES", "A focused question, not a broad fuel comparison.")
#grid(
  columns: (1.05fr, 0.95fr),
  gutter: 26pt,
  [
    #kicker("WHAT THE STUDY WILL DETERMINE")
    #v(10pt)
    #card-title("Characterize → compare → evaluate")
    #v(10pt)
    #body("1. Characterize one traceable WCO batch.\n2. Compare shaft-power-versus-load maps at three feasible atomizer-inlet temperatures.\n3. Evaluate system-input-to-shaft efficiency and supporting operating responses.\n4. Identify the best valid tested temperature condition.")
    #v(12pt)
    #small("The best tested condition is selected from the measured maps; it is not a fourth treatment.")
  ],
  [
    #kicker("WHAT THE STUDY DOES NOT CLAIM")
    #v(10pt)
    #card-title("Bounded scope")
    #v(10pt)
    #body("One characterized raw-WCO batch · one independent variable · the tested apparatus and safe operating envelope.\n\nNo generator, multi-feedstock comparison, emissions-performance claim, commercial-readiness claim or population-wide conclusion.")
    #v(12pt)
    #small("Facility access, equipment, calibration, costs and regulatory approvals remain to be verified.")
  ],
)
#v(16pt)
#rule()
#v(12pt)
#align(center)[#text(size: 12pt, weight: "bold")[No fabrication, pressure testing or firing before qualified review, applicable approvals, inspection and approved commissioning.]]
#foot("03", "IMAN")
#pagebreak()

// 04 — 0:55 — NEIL
#head("03  /  LITERATURE SYNTHESIS", "The building blocks already exist in prior research.")
#grid(
  columns: (1fr, 1fr),
  gutter: 22pt,
  [
    #panel("FUEL & COMBUSTION", "WCO properties and preheating", "Studies address waste-oil variability, fuel conditioning, preheating, viscosity and combustion behavior. These establish why feedstock characterization and controlled delivery matter.")
    #v(18pt)
    #panel("ATOMIZATION", "Spray formation", "Research on spray and atomization shows that fuel properties and operating conditions influence how liquid fuel is dispersed and prepared for combustion.")
  ],
  [
    #panel("THERMAL SYSTEMS", "Boilers and steam", "Prior work and technical disclosures cover waste-oil combustion, boiler heat transfer and steam-generation arrangements.")
    #v(18pt)
    #panel("MECHANICAL OUTPUT", "Steam expanders", "Steam-engine and expander precedents support the use of a mechanical load and torque/speed measurement to characterize shaft output.")
  ],
)
#v(16pt)
#rule()
#v(10pt)
#small("The review includes experimental studies, method precedents, patents and standards. These source types are not interchangeable; patent disclosures do not prove tested performance.")
#foot("04", "NEIL")
#pagebreak()

// 05 — 0:55 — NEIL
#head("04  /  THEORETICAL & CONCEPTUAL LOGIC", "Trace the effect from fuel temperature to shaft output.")
#grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  gutter: 10pt,
  [
    #align(center)[#card-title("WCO temperature") #v(8pt) #small("Measured before atomizer")]
  ],
  [#align(center)[#text(size: 22pt, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Fuel properties") #v(8pt) #small("Viscosity + density")]
  ],
  [#align(center)[#text(size: 22pt, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Delivery + spray") #v(8pt) #small("Mass flow + atomization")]
  ],
)
#align(center)[#text(size: 24pt, weight: "bold")[↓]]
#grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  gutter: 10pt,
  [
    #align(center)[#card-title("Combustion") #v(8pt) #small("Heat release")]
  ],
  [#align(center)[#text(size: 22pt, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Steam generation") #v(8pt) #small("Boiler heat transfer")]
  ],
  [#align(center)[#text(size: 22pt, weight: "bold")[→]]],
  [
    #align(center)[#card-title("Shaft output") #v(8pt) #small("Torque × speed")]
  ],
)
#v(18pt)
#rule()
#v(12pt)
#align(center)[#text(size: 12pt)[The study tests the system-level response while holding the other declared operating conditions as consistent as practicable.]]
#foot("05", "NEIL")
#pagebreak()

// 06 — 0:40 — NEIL
#head("05  /  BOUNDED RESEARCH GAP", "The contribution is the controlled measurement.")
#grid(
  columns: (1fr, 1fr),
  gutter: 26pt,
  [
    #kicker("ALREADY COVERED")
    #v(10pt)
    #body("WCO preheating\nAtomization and spray\nWaste-oil combustion\nBoiler and steam systems\nExternal-combustion power concepts")
  ],
  [
    #kicker("WHAT THIS STUDY WILL TEST")
    #v(10pt)
    #text(size: 21pt, weight: "bold")[Measured raw-WCO atomizer-inlet temperature]
    #v(8pt)
    #body("↓\nDirect shaft-power-versus-load response")
    #v(8pt)
    #text(size: 12pt)[With synchronized all-input energy accounting]
  ],
)
#v(18pt)
#rule()
#v(12pt)
#align(center)[#text(size: 12pt, weight: "bold")[No claim that the architecture, WCO preheating or individual components are new.]]
#v(7pt)
#align(center)[#small("Contribution is limited to one characterized batch, the selected apparatus and the tested safe operating range.")]
#foot("06", "NEIL")
#pagebreak()

// 07 — 0:55 — ERNEST
#head("06  /  PROPOSED SYSTEM", "Follow the energy from the feedstock to the brake.")
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 15pt,
  [
    #panel("01", "WCO storage", "One traceable, characterized batch")
    #v(15pt)
    #panel("02", "Condition + deliver", "Prepare, heat and meter fuel")
  ],
  [
    #panel("03", "Burner + atomizer", "Mix fuel spray with combustion air")
    #v(15pt)
    #panel("04", "Boiler", "Transfer heat to water and generate steam")
  ],
  [
    #panel("05", "Steam expander", "Convert steam energy to shaft work")
    #v(15pt)
    #panel("06", "Brake / dynamometer", "Apply load and measure mechanical output")
  ],
)
#v(18pt)
#rule()
#v(14pt)
#align(center)[#text(size: 17pt, weight: "bold")[Fuel chemical energy → heat → steam energy → mechanical shaft output]]
#v(10pt)
#align(center)[#small("Original proposed functional arrangement · not an as-built drawing · no generator included")]
#foot("07", "ERNEST")
#pagebreak()

// 08 — 0:55 — ERNEST
#head("07  /  ENGINEERING BASIS", "Each stage has to match the next stage.")
#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,
  [
    #panel("FUEL SIDE", "Condition and atomize", "Measured WCO properties guide filtration, heating, pump and atomizer selection. Temperature affects density and viscosity, so volumetric settings alone cannot establish equal fuel mass flow.")
    #v(18pt)
    #panel("THERMAL SIDE", "Combustion and steam", "The burner supplies heat to the boiler. Steam state and flow must be measured at defined physical planes; pressure and temperature alone do not establish quality in a two-phase region.")
  ],
  [
    #panel("MECHANICAL SIDE", "Expander and load", "The expander converts steam energy into rotation. A brake/dynamometer applies a controlled load while torque and rotational speed are measured.")
    #v(18pt)
    #panel("DESIGN STATUS", "Selection remains conditional", "The small reciprocating steam engine is a candidate; an impulse turbine is an alternative. Ratings, pressure, flow and setpoints depend on verified equipment, facility capability, calculations and qualified review.")
  ],
)
#v(15pt)
#rule()
#v(10pt)
#align(center)[#small("The system is a proposal. No component is represented as procured, fabricated, commissioned or safety-approved.")]
#foot("08", "ERNEST")
#pagebreak()

// 09 — 0:40 — ERNEST
#head("08  /  DIRECT OUTPUT MEASUREMENT", "Measure torque and speed at the shaft.")
#align(center)[
  #v(12pt)
  #text(size: 28pt, weight: "bold")[$P_b = tau omega$]
  #v(10pt)
  #text(size: 18pt)[$omega = (2 pi N) / 60$]
]
#v(16pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 18pt,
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
#v(14pt)
#rule()
#v(10pt)
#align(center)[#small("Useful output is mechanical shaft power—not inferred steam power and not generator-terminal electricity.")]
#foot("09", "ERNEST")
#pagebreak()

// 10 — 0:55 — MALGAPO
#head("09  /  EXPERIMENTAL DESIGN", "Change one factor. Keep the comparison fair.")
#align(center)[
  #kicker("SOLE INDEPENDENT VARIABLE · MEASURED IMMEDIATELY BEFORE THE ATOMIZER")
  #v(8pt)
  #text(size: 24pt, weight: "bold")[#independent_variable]
]
#v(18pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 18pt,
  [
    #align(center)[#text(size: 26pt, weight: "bold")[T1] #v(5pt) #small("Lower feasible level")]
  ],
  [
    #align(center)[#text(size: 26pt, weight: "bold")[T2] #v(5pt) #small("Intermediate level")]
  ],
  [
    #align(center)[#text(size: 26pt, weight: "bold")[T3] #v(5pt) #small("Higher feasible level")]
  ],
)
#v(18pt)
#rule()
#v(14pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,
  [
    #kicker("HOLD CONSISTENT")
    #v(8pt)
    #body("Same characterized batch\nTarget fuel mass flow\nCombustion-air condition\nBurner/atomizer configuration")
  ],
  [
    #kicker("REPEAT THE SAME SEQUENCE")
    #v(8pt)
    #body("Approved expander-inlet state target\nCommon brake-load sweep\nSame steady-state acceptance rules")
  ],
)
#v(10pt)
#align(center)[#small("T1–T3 are labels, not selected numerical setpoints. Feasible levels follow characterization, circuit validation, uncertainty review and safety approval.")]
#foot("10", "MALGAPO")
#pagebreak()

// 11 — 0:55 — MALGAPO
#head("10  /  TEST SEQUENCE & DATA QUALITY", "A valid comparison depends on valid measurements.")
#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,
  [
    #kicker("PROPOSED RUN")
    #v(9pt)
    #body("1. Characterize and prepare one batch.\n2. Validate the fuel circuit without ignition.\n3. Establish the approved treatment temperature.\n4. Operate through the same brake-load sequence.\n5. Record synchronized steady-state data.\n6. Shut down and return to documented starting conditions before the next independent run.")
  ],
  [
    #kicker("MEASUREMENT INTEGRITY")
    #v(9pt)
    #body("Measure fuel mass flow at the relevant delivery plane; pump speed is not mass flow.\n\nSynchronize torque, speed, fuel input and auxiliary inputs over the same accepted interval.\n\nA new independent run requires a separate startup–steady-state–shutdown cycle. Multiple time samples within one run are not independent replicates.")
  ],
)
#v(17pt)
#rule()
#v(12pt)
#align(center)[#text(size: 12pt, weight: "bold")[Calibration, repeatability, uncertainty and deviations must be documented before interpreting differences.]]
#foot("11", "MALGAPO")
#pagebreak()

// 12 — 0:40 — MALGAPO
#head("11  /  PERFORMANCE EVALUATION", "Count every input once. Compare synchronized output.")
#align(center)[
  #text(size: 24pt, weight: "bold")[$eta_"sys" = P_b / dot(E)_"in" times 100%$]
  #v(10pt)
  #text(size: 12pt)[Fuel energy + auxiliary electrical real power + external thermal input]
]
#v(18pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,
  [
    #kicker("PRIMARY OUTCOME")
    #v(7pt)
    #card-title(primary_outcome_label)
    #v(8pt)
    #body("Maximum valid sustained shaft power over the common load sweep.")
  ],
  [
    #kicker("SECONDARY OUTCOME")
    #v(7pt)
    #card-title(secondary_outcome_label)
    #v(8pt)
    #body("System-input-to-shaft efficiency at synchronized operating conditions.")
  ],
)
#v(14pt)
#rule()
#v(10pt)
#align(center)[#text(size: 15pt, weight: "bold")[One characterized batch · one controlled temperature variable · measured mechanical output]]
#v(7pt)
#align(center)[#text(size: 16pt, weight: "bold")[Thank you. We welcome your questions.]]
#foot("12", "MALGAPO")
