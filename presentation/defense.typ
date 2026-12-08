// Twelve-slide, 10:00 four-member Project Study 1 proposal-defense deck.
// Four uninterrupted speaker blocks; 2:30 per member. Q&A follows the prepared talk.
// Reusable page-frame and rule primitives; slide-specific rhythm remains in semantic tokens.
#let page-geometry = (
  width: 13.333in,
  height: 7.5in,
  margin-x: 0.62in,
  margin-y: 0.42in,
)
#let rule-strokes = (
  primary: 0.8pt,
  footer: 0.45pt,
)

#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative

#set page(
  width: page-geometry.width,
  height: page-geometry.height,
  margin: (x: page-geometry.margin-x, y: page-geometry.margin-y),
  fill: rgb("#000000"),
)
// Heading and paragraph behavior is governed by the shared semantic tokens below.
#set heading(numbering: none)

// Design tokens: change the visual system here, not slide-by-slide geometry.
#let palette = (
  ink: rgb("#FFFFFF"),
  muted: rgb("#858585"),
  faint: rgb("#BDBDBD"),
)
#let type-scale = (
  // Fibonacci hierarchy: the section slide title returns to 21 pt.
  hero: 55pt,
  title: 21pt,
  card-title: 21pt,
  body: 13pt,
  supporting: 13pt,
  kicker: 8pt,
  metadata: 8pt,
  symbol: 13pt,
  equation: 21pt,
)
// Match the manuscript's owner-supplied Arial Narrow text face. Keep equations
// in New Computer Modern Math so changing the prose face does not alter math.
#set text(font: "Arial", size: type-scale.body, fill: rgb("#FFFFFF"), lang: "en")
#show math.equation: set text(font: "New Computer Modern Math", size: type-scale.equation)
#let spacing = (
  // Layout distances are calibrated against visible glyph gaps, not treated as glyph gaps.
  micro: 13pt,
  compact: 13pt,
  standard: 13pt,
  large: 13pt,
  section: 13pt,
  page-title: 15.5pt,
  panel-label: 15.5pt,
  panel-title: 4.5pt,
  paragraph: 13pt,
  body-paragraph: 16pt,
  flow-stage: 17.5pt,
  flow-arrow-track: 13pt,
  flow-turn-optical-y: -4.7pt,
  line: 10.5pt,
  columns: 13pt,
  flow: 13pt,
  section-bottom: 13pt,
  flow-turn-top: 13pt,
  flow-turn-bottom: 13pt,
  flow-turn-row-height: spacing.flow-turn-row-height,
  hero-line-gap: 8pt,
)
// Calibrated against rendered glyph ink: 10.5 pt additional Typst leading
// produces an 8 pt visible body-line gap; 3.5 pt paragraph spacing produces
// a 13 pt visible paragraph-to-paragraph gap in the pinned font/compiler.
#set par(leading: spacing.line, spacing: spacing.paragraph)
#let ink = palette.ink
#let muted = palette.muted
#let faint = palette.faint
#let kicker(value) = text(size: type-scale.kicker, weight: "bold", fill: palette.muted)[#value]
#let slide-title(value) = text(size: type-scale.title, weight: "bold", fill: ink)[#value]
#let card-title(value) = text(size: type-scale.card-title, weight: "bold", fill: ink)[#value]
#let paragraph-stack(value, size, color) = {
  let parts = value.split("\n\n")
  stack(
    dir: ttb,
    spacing: spacing.body-paragraph,
    ..parts.map(part => block[
      #set par(leading: spacing.line)
      #text(size: size, fill: color)[#part]
    ]),
  )
}
#let body(value) = paragraph-stack(value, type-scale.body, ink)
#let small(value) = paragraph-stack(value, type-scale.supporting, palette.faint)
#let rule() = line(length: 100%, stroke: rule-strokes.primary + muted)
#let foot(n, speaker) = [
  #line(length: 100%, stroke: rule-strokes.footer + muted)
  #v(spacing.micro)
  #grid(
    columns: (1fr, auto),
    gutter: spacing.standard,
    [ #text(size: type-scale.metadata, fill: muted)[PRESENTER · #speaker]],
    [#align(right)[ #text(size: type-scale.metadata, fill: muted)[PROJECT STUDY 1  ·  10-MINUTE PROPOSAL DEFENSE  ·  #n / 12]]],
  )
]
#let head(section, title) = [
  #kicker(section)
  #v(spacing.page-title)
  #slide-title(title)
]
#let slide(section, title, content, n, speaker) = block(
  width: 100%,
  height: 100%,
)[
  #grid(
    columns: 1fr,
    rows: (auto, 1fr, auto),
    head(section, title),
    align(horizon)[#content],
    foot(n, speaker),
  )
]
#let title-slide(content, n, speaker) = block(
  width: 100%,
  height: 100%,
)[
  #grid(
    columns: 1fr,
    rows: (1fr, auto),
    align(center + horizon)[#content],
    foot(n, speaker),
  )
]
#let panel(label, title, detail) = [
  #kicker(label)
  #v(spacing.panel-label)
  #card-title(title)
  #v(spacing.panel-title)
  #body(detail)
]

#let two-col(left, right, columns: (1fr, 1fr)) = grid(
  columns: columns,
  gutter: spacing.columns,
  left,
  right,
)
#let weighted-two-col(left, right) = grid(
  columns: (1.05fr, 0.95fr),
  gutter: spacing.columns,
  left,
  right,
)
#let three-col(left, middle, right) = grid(
  columns: (1fr, 1fr, 1fr),
  gutter: spacing.columns,
  left,
  middle,
  right,
)
#let flow-stage(title, detail) = align(center)[
  #stack(
    dir: ttb,
    spacing: spacing.flow-stage,
    block[#card-title(title)],
    block[#small(detail)],
  )
]
#let flow-row(left, left-arrow, middle, right-arrow, right) = grid(
  columns: (1fr, spacing.flow-arrow-track, 1fr, spacing.flow-arrow-track, 1fr),
  gutter: spacing.flow,
  left,
  left-arrow,
  middle,
  right-arrow,
  right,
)
#let flow-turn() = block(
  width: 100%,
  height: 39pt,
)[
  // Reserve a real inter-row track; center the turn on the third stage column.
  #align(center + horizon)[
    #grid(
      // Match the exact column and gutter geometry of the two flow rows.
      columns: (1fr, spacing.flow-arrow-track, 1fr, spacing.flow-arrow-track, 1fr),
      gutter: spacing.flow,
      [],
      [],
      [],
      [],
      align(center + horizon)[#move(dy: spacing.flow-turn-optical-y)[#text(size: type-scale.symbol, weight: "bold")[↓]]],
    )
  ]
]

// 01 — 0:15 — IMAN
#title-slide([
#align(center)[
  #kicker("PROJECT STUDY 1  ·  9 DECEMBER 2026")
  #v(spacing.section)
  // Reserve each 55 pt display line's measured glyph envelope, then add
  // the requested 8 pt inter-line gap as a separate layout interval.
  #stack(
    dir: ttb,
    spacing: spacing.hero-line-gap,
    block(width: 100%, height: type-scale.hero * 1.3)[#align(center)[#text(size: type-scale.hero, weight: "bold", fill: ink)[From waste cooking oil]]],
    block(width: 100%, height: type-scale.hero * 1.3)[#align(center)[#text(size: type-scale.hero, weight: "bold", fill: ink)[to measured shaft power]]],
  )
  #v(spacing.large)
  #rule()
  #v(spacing.large)
   #text(size: type-scale.supporting, fill: ink)[Effect of atomizer-inlet WCO temperature#linebreak()in a proposed boiler–steam-expander system]
  #v(spacing.section)
  #text(size: type-scale.supporting)[Barotilla  ·  Dangka  ·  Enriquez  ·  Malgapo]
]
], "01", "IMAN")
#pagebreak()

// 02 — 1:00 — IMAN
#slide("01  /  PROBLEM & ENGINEERING RATIONALE", "The fuel condition affects the whole conversion chain.", [
#three-col(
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
#v(spacing.large)
#rule()
#v(spacing.large)
#align(center)[
  #text(size: type-scale.card-title, weight: "bold")[Does atomizer-inlet WCO temperature change shaft-power performance?]
  #v(spacing.standard)
  #small("The net effect must be measured; improved atomization or hotter fuel does not automatically mean higher useful output.")
]
], "02", "IMAN")
#pagebreak()

// 03 — 1:15 — IMAN
#slide("02  /  OBJECTIVES & BOUNDARIES", "A focused question, not a broad fuel comparison.", [
#weighted-two-col(
  [
    #kicker("WHAT THE STUDY WILL DETERMINE")
    #v(spacing.compact)
    #card-title("Characterize → compare → evaluate")
    #v(spacing.compact)
    #body("1. Characterize one traceable WCO batch.\n2. Compare shaft-power-versus-load maps at three feasible atomizer-inlet temperatures.\n3. Evaluate system-input-to-shaft efficiency and supporting operating responses.\n4. Identify the best valid tested temperature condition.")
    #v(spacing.standard)
    #small("The best tested condition is selected from the measured maps; it is not a fourth treatment.")
  ],
  [
    #kicker("WHAT THE STUDY DOES NOT CLAIM")
    #v(spacing.compact)
    #card-title("Bounded scope")
    #v(spacing.compact)
    #body("One characterized raw-WCO batch · one independent variable · the tested apparatus and safe operating envelope.\n\nNo generator, multi-feedstock comparison, emissions-performance claim, commercial-readiness claim or population-wide conclusion.")
    #v(spacing.standard)
    #small("Facility access, equipment, calibration, costs and regulatory approvals remain to be verified.")
  ],
)
#v(spacing.standard)
#rule()
#v(spacing.standard)
#align(center)[#text(size: type-scale.supporting, weight: "bold")[No fabrication, pressure testing or firing before qualified review, applicable approvals, inspection and approved commissioning.]]
], "03", "IMAN")
#pagebreak()

// 04 — 0:55 — NEIL
#slide("03  /  LITERATURE SYNTHESIS", "The building blocks already exist in prior research.", [
#two-col(
  [
    #panel("FUEL & COMBUSTION", "WCO properties and preheating", "Studies address waste-oil variability, fuel conditioning, preheating, viscosity and combustion behavior. These establish why feedstock characterization and controlled delivery matter.")
    #v(spacing.large)
    #panel("ATOMIZATION", "Spray formation", "Research on spray and atomization shows that fuel properties and operating conditions influence how liquid fuel is dispersed and prepared for combustion.")
  ],
  [
    #panel("THERMAL SYSTEMS", "Boilers and steam", "Prior work and technical disclosures cover waste-oil combustion, boiler heat transfer and steam-generation arrangements.")
    #v(spacing.large)
    #panel("MECHANICAL OUTPUT", "Steam expanders", "Steam-engine and expander precedents support the use of a mechanical load and torque/speed measurement to characterize shaft output.")
  ],
)
#v(spacing.standard)
#rule()
#v(spacing.compact)
#small("The review includes experimental studies, method precedents, patents and standards. These source types are not interchangeable; patent disclosures do not prove tested performance.")
], "04", "NEIL")
#pagebreak()

// 05 — 0:55 — NEIL
#slide("04  /  THEORETICAL & CONCEPTUAL LOGIC", "Trace the effect from fuel temperature to shaft output.", [
#flow-row(
  flow-stage("WCO temperature", "Measured before atomizer"),
  [#align(center)[ #text(size: type-scale.symbol, weight: "bold")[→]]],
  flow-stage("Fuel properties", "Viscosity + density"),
  [#align(center)[ #text(size: type-scale.symbol, weight: "bold")[→]]],
  flow-stage("Delivery + spray", "Mass flow + atomization"),
)
#flow-turn()
#flow-row(
  flow-stage("Shaft output", "Torque × speed"),
  [#align(center)[ #text(size: type-scale.symbol, weight: "bold")[←]]],
  flow-stage("Steam generation", "Boiler heat transfer"),
  [#align(center)[ #text(size: type-scale.symbol, weight: "bold")[←]]],
  flow-stage("Combustion", "Heat release"),
)
#v(spacing.large)
#rule()
#v(spacing.standard)
#align(center)[#text(size: type-scale.supporting)[The study tests the system-level response while holding the other declared operating conditions as consistent as practicable.]]
], "05", "NEIL")
#pagebreak()

// 06 — 0:40 — NEIL
#slide("05  /  BOUNDED RESEARCH GAP", "The contribution is the controlled measurement.", [
#two-col(
  [
    #kicker("ALREADY COVERED")
    #v(spacing.compact)
    #body("WCO preheating\nAtomization and spray\nWaste-oil combustion\nBoiler and steam systems\nExternal-combustion power concepts")
  ],
  [
    #kicker("WHAT THIS STUDY WILL TEST")
    #v(spacing.standard)
    #text(size: type-scale.card-title, weight: "bold")[Measured raw-WCO atomizer-inlet temperature]
    #v(spacing.panel-title)
    #body("↓\nDirect shaft-power-versus-load response")
    #v(spacing.panel-title)
    #text(size: type-scale.supporting)[With synchronized all-input energy accounting]
  ],
)
#v(spacing.large)
#rule()
#v(spacing.standard)
#align(center)[#text(size: type-scale.supporting, weight: "bold")[No claim that the architecture, WCO preheating or individual components are new.]]
#v(spacing.micro)
#align(center)[#small("Contribution is limited to one characterized batch, the selected apparatus and the tested safe operating range.")]
], "06", "NEIL")
#pagebreak()

// 07 — 0:55 — ERNEST
#slide("06  /  PROPOSED SYSTEM", "Follow the energy from the feedstock to the brake.", [
#three-col(
  [
    #panel("01", "WCO storage", "One traceable, characterized batch")
    #v(spacing.standard)
    #panel("02", "Condition + deliver", "Prepare, heat and meter fuel")
  ],
  [
    #panel("03", "Burner + atomizer", "Mix fuel spray with combustion air")
    #v(spacing.standard)
    #panel("04", "Boiler", "Transfer heat to water and generate steam")
  ],
  [
    #panel("05", "Steam expander", "Convert steam energy to shaft work")
    #v(spacing.standard)
    #panel("06", "Brake / dynamometer", "Apply load and measure mechanical output")
  ],
)
#v(spacing.large)
#rule()
#v(spacing.standard)
#align(center)[#text(size: type-scale.body, weight: "bold")[Fuel chemical energy → heat → steam energy → mechanical shaft output]]
#v(spacing.compact)
#align(center)[#small("Original proposed functional arrangement · not an as-built drawing · no generator included")]
], "07", "ERNEST")
#pagebreak()

// 08 — 0:55 — ERNEST
#slide("07  /  ENGINEERING BASIS", "Each stage has to match the next stage.", [
#two-col(
  [
    #panel("FUEL SIDE", "Condition and atomize", "Measured WCO properties guide filtration, heating, pump and atomizer selection. Temperature affects density and viscosity, so volumetric settings alone cannot establish equal fuel mass flow.")
    #v(spacing.large)
    #panel("THERMAL SIDE", "Combustion and steam", "The burner supplies heat to the boiler. Steam state and flow must be measured at defined physical planes; pressure and temperature alone do not establish quality in a two-phase region.")
  ],
  [
    #panel("MECHANICAL SIDE", "Expander and load", "The expander converts steam energy into rotation. A brake/dynamometer applies a controlled load while torque and rotational speed are measured.")
    #v(spacing.large)
    #panel("DESIGN STATUS", "Selection remains conditional", "The small reciprocating steam engine is a candidate; an impulse turbine is an alternative. Ratings, pressure, flow and setpoints depend on verified equipment, facility capability, calculations and qualified review.")
  ],
)
#v(spacing.standard)
#rule()
#v(spacing.compact)
#align(center)[#small("The system is a proposal. No component is represented as procured, fabricated, commissioned or safety-approved.")]
], "08", "ERNEST")
#pagebreak()

// 09 — 0:40 — ERNEST
#slide("08  /  DIRECT OUTPUT MEASUREMENT", "Measure torque and speed at the shaft.", [
#align(center)[
  #v(spacing.standard)
   #text(size: type-scale.equation, weight: "bold")[$P_b = tau omega$]
  #v(spacing.compact)
  #text(size: type-scale.supporting)[$omega = (2 pi N) / 60$]
]
#v(spacing.standard)
#three-col(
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
#v(spacing.standard)
#rule()
#v(spacing.compact)
#align(center)[#small("Useful output is mechanical shaft power—not inferred steam power and not generator-terminal electricity.")]
], "09", "ERNEST")
#pagebreak()

// 10 — 0:55 — MALGAPO
#slide("09  /  EXPERIMENTAL DESIGN", "Change one factor. Keep the comparison fair.", [
#align(center)[
  #kicker("SOLE INDEPENDENT VARIABLE · MEASURED IMMEDIATELY BEFORE THE ATOMIZER")
  #v(spacing.large)
   #text(size: type-scale.card-title, weight: "bold")[#independent_variable]
]
#v(spacing.large)
#three-col(
  [
    #align(center)[ #text(size: type-scale.card-title, weight: "bold")[T1] #v(spacing.micro) #small("Lower feasible level")]
  ],
  [
    #align(center)[ #text(size: type-scale.card-title, weight: "bold")[T2] #v(spacing.micro) #small("Intermediate level")]
  ],
  [
    #align(center)[ #text(size: type-scale.card-title, weight: "bold")[T3] #v(spacing.micro) #small("Higher feasible level")]
  ],
)
#v(spacing.large)
#rule()
#v(spacing.standard)
#two-col(
  [
    #kicker("HOLD CONSISTENT")
    #v(spacing.compact)
    #body("Same characterized batch\nTarget fuel mass flow\nCombustion-air condition\nBurner/atomizer configuration")
  ],
  [
    #kicker("REPEAT THE SAME SEQUENCE")
    #v(spacing.compact)
    #body("Approved expander-inlet state target\nCommon brake-load sweep\nSame steady-state acceptance rules")
  ],
)
#v(spacing.compact)
#align(center)[#small("T1–T3 are labels, not selected numerical setpoints. Feasible levels follow characterization, circuit validation, uncertainty review and safety approval.")]
], "10", "MALGAPO")
#pagebreak()

// 11 — 0:55 — MALGAPO
#slide("10  /  TEST SEQUENCE & DATA QUALITY", "A valid comparison depends on valid measurements.", [
#two-col(
  [
    #kicker("PROPOSED RUN")
    #v(spacing.compact)
    #body("1. Characterize and prepare one batch.\n2. Validate the fuel circuit without ignition.\n3. Establish the approved treatment temperature.\n4. Operate through the same brake-load sequence.\n5. Record synchronized steady-state data.\n6. Shut down; restore documented starting conditions for the next independent run.")
  ],
  [
    #kicker("MEASUREMENT INTEGRITY")
    #v(spacing.compact)
    #body("Measure fuel mass flow at the relevant delivery plane; pump speed is not mass flow.\n\nSynchronize torque, speed, fuel input and auxiliary inputs over the same accepted interval.\n\nA new independent run requires a separate startup–steady-state–shutdown cycle. Multiple time samples within one run are not independent replicates.")
  ],
)
#v(spacing.standard)
#rule()
#v(spacing.standard)
#align(center)[#text(size: type-scale.supporting, weight: "bold")[Calibration, repeatability, uncertainty and deviations must be documented before interpreting differences.]]
], "11", "MALGAPO")
#pagebreak()

// 12 — 0:40 — MALGAPO
#slide("11  /  PERFORMANCE EVALUATION", "Count every input once. Compare synchronized output.", [
#align(center)[
   #text(size: type-scale.equation, weight: "bold")[$eta_"sys" = P_b / dot(E)_"in" times 100%$]
  #v(spacing.compact)
  #text(size: type-scale.supporting)[Fuel energy + auxiliary electrical real power + external thermal input]
]
#v(spacing.large)
#two-col(
  [
    #kicker("PRIMARY OUTCOME")
    #v(spacing.standard)
    #card-title(primary_outcome_label)
    #v(spacing.compact)
    #body("Maximum valid sustained shaft power over the common load sweep.")
  ],
  [
    #kicker("SECONDARY OUTCOME")
    #v(spacing.standard)
    #card-title(secondary_outcome_label)
    #v(spacing.compact)
    #body("System-input-to-shaft efficiency at synchronized operating conditions.")
  ],
)
#v(spacing.standard)
#rule()
#v(spacing.compact)
#align(center)[#text(size: type-scale.body, weight: "bold")[One characterized batch · one controlled temperature variable · measured mechanical output]]
#v(spacing.large)
#align(center)[#text(size: type-scale.body, weight: "bold")[Thank you. We welcome your questions.]]
], "12", "MALGAPO")
