// Twelve-slide, 10:00 four-member Project Study 1 proposal-defense deck.
// Four uninterrupted speaker blocks; 2:30 per member. Q&A follows the prepared talk.
// Reusable page-frame and rule primitives; slide-specific rhythm remains in semantic tokens.
#let page-geometry = (
  width: 16in,
  height: 9in,
  margin-x: 0.62in,
  margin-y: 0.42in,
)
#let rule-strokes = (
  primary: 0.8pt,
  footer: 0.45pt,
)

#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative
#import "../manuscript/figures/proposed-system-schematic.typ": proposed-system-schematic
#import "semantic-layout.typ": fibonacci-roles, previous-fibonacci, two-back-fibonacci, semantic-object, semantic-text-object, semantic-container, rule-object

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
  // Restore the preceding Fibonacci hierarchy for presentation-scale legibility.
  hero: fibonacci-roles.hero.size,
  title: fibonacci-roles.title.size,
  card-title: fibonacci-roles.title.size,
  body: fibonacci-roles.body.size,
  supporting: fibonacci-roles.body.size,
  kicker: fibonacci-roles.metadata.size,
  metadata: fibonacci-roles.metadata.size,
  symbol: fibonacci-roles.body.size,
)
// Match the manuscript's owner-supplied Arial Narrow text face. Keep equations
// in New Computer Modern Math so changing the prose face does not alter math.
#set text(font: "Arial", size: type-scale.body, fill: rgb("#FFFFFF"), lang: "en")
// Equation font and size are set by equation-object from its connected text role.
#let spacing = (
  // Direct Typst layout distances; these are not visible-glyph targets.
  zero: 0pt,
  line: 5pt,
  standard: 13pt,
  columns: 13pt,
  flow: 13pt,
  flow-arrow-track: 13pt,
  hero-line-gap: 21pt,
  rule-gap: 13pt,
  footer-rule-gap: 13pt,
  flow-turn-row-height: 39pt,
)
#set par(leading: spacing.line, spacing: spacing.zero)
// Text-to-text rhythm uses two Fibonacci steps backward; element margins remain one step.
#let centered-object(content, size) = semantic-text-object(align(center)[
  #set par(leading: two-back-fibonacci(size), spacing: spacing.zero)
  #content
], size)
#let equation-object(content, size, weight: "regular") = centered-object([
  #show math.equation: set text(font: "New Computer Modern Math", size: size, weight: weight)
  #content
], size)
#let ink = palette.ink
#let muted = palette.muted
#let faint = palette.faint
#let kicker(value) = semantic-text-object(block(width: 100%)[
  #set par(leading: two-back-fibonacci(type-scale.kicker), spacing: spacing.zero)
  #text(size: type-scale.kicker, weight: "bold", fill: palette.muted)[#value]
], type-scale.kicker)
#let slide-title(value) = semantic-text-object(block(width: 100%)[
  #set par(leading: two-back-fibonacci(type-scale.title), spacing: spacing.zero)
  #text(size: type-scale.title, weight: "bold", fill: ink)[#value]
], type-scale.title)
#let hero-line(value) = semantic-text-object(block(width: 100%)[
  #set par(leading: two-back-fibonacci(type-scale.hero), spacing: spacing.zero)
  #align(center)[#text(size: type-scale.hero, weight: "bold", fill: ink)[#value]]
], type-scale.hero)
#let card-title(value) = semantic-text-object(block(width: 100%)[
  #set par(leading: two-back-fibonacci(type-scale.card-title), spacing: spacing.zero)
  #text(size: type-scale.card-title, weight: "bold", fill: ink)[#value]
], type-scale.card-title)
#let paragraph-stack(value, size, color) = {
  // Each paragraph is a semantic text object with its own symmetric margin.
  // Single newlines remain line breaks inside a paragraph; blank lines split objects.
  let paragraphs = value.split("\n\n")
  for paragraph in paragraphs {
    semantic-text-object(
      block(width: 100%)[
        #set par(leading: two-back-fibonacci(size), spacing: spacing.zero)
        #text(size: size, fill: color)[#paragraph]
      ],
      size,
    )
  }
}
#let body(value) = paragraph-stack(value, type-scale.body, ink)
#let small(value) = paragraph-stack(value, type-scale.supporting, palette.faint)
#let rule() = line(length: 100%, stroke: rule-strokes.primary + muted)
// Rules occupy explicit stroke-aware blocks with layout clearance on both sides.
#let rule-element() = rule-object(align(center + horizon)[#rule()], rule-strokes.primary, spacing.rule-gap)
#let footer-rule() = rule-object(align(center + horizon)[#line(length: 100%, stroke: rule-strokes.footer + muted)], rule-strokes.footer, spacing.rule-gap, below-gap: previous-fibonacci(type-scale.metadata))
#let foot(n, speaker) = [
  #footer-rule()
  #grid(
    columns: (1fr, auto),
    gutter: spacing.standard,
    [#text(size: type-scale.metadata, fill: muted)[PRESENTER · #speaker]],
    [#align(right)[#text(size: type-scale.metadata, fill: muted)[PROJECT STUDY 1  ·  10-MINUTE PROPOSAL DEFENSE  ·  #n / 12]]],
  )
]
#let head(section, title) = [
  #kicker(section)
  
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
  
  #card-title(title)
  
  #body(detail)
]

#let semantic-grid(content, top-size, bottom-size) = semantic-container(content, top-size, bottom-size)
#let two-col(left, right, columns: (1fr, 1fr), top-size: type-scale.kicker, bottom-size: type-scale.body) = semantic-grid(
  grid(
    columns: columns,
    gutter: spacing.columns,
    left,
    right,
  ),
  top-size,
  bottom-size,
)
#let weighted-two-col(left, right, top-size: type-scale.kicker, bottom-size: type-scale.body) = semantic-grid(
  grid(
    columns: (1.05fr, 0.95fr),
    gutter: spacing.columns,
    left,
    right,
  ),
  top-size,
  bottom-size,
)
#let three-col(left, middle, right, top-size: type-scale.kicker, bottom-size: type-scale.body) = semantic-grid(
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: spacing.columns,
    left,
    middle,
    right,
  ),
  top-size,
  bottom-size,
)
#let flow-stage(title, detail) = [
  #centered-object(text(size: type-scale.card-title, weight: "bold", fill: ink)[#title], type-scale.card-title)
  #centered-object(text(size: type-scale.supporting, fill: palette.faint)[#detail], type-scale.supporting)
]
#let flow-row(left, left-arrow, middle, right-arrow, right) = semantic-grid(
  grid(
    columns: (1fr, spacing.flow-arrow-track, 1fr, spacing.flow-arrow-track, 1fr),
    gutter: spacing.flow,
    left,
    left-arrow,
    middle,
    right-arrow,
    right,
  ),
  type-scale.card-title,
  type-scale.supporting,
)
#let flow-turn() = {
  v(previous-fibonacci(type-scale.symbol), weak: true)
  block(
    width: 100%,
    height: spacing.flow-turn-row-height,
  )[
    // The row owns its 39 pt layout track; center the symbol without optical offsets.
    #align(center + horizon)[
      #grid(
        columns: (1fr, spacing.flow-arrow-track, 1fr, spacing.flow-arrow-track, 1fr),
        gutter: spacing.flow,
        [],
        [],
        [],
        [],
        align(center + horizon)[#text(size: type-scale.symbol, weight: "bold")[↓]],
      )
    ]
  ]
  v(previous-fibonacci(type-scale.symbol), weak: true)
}

// 01 — 0:15 — IMAN
#title-slide([
#align(center)[
  #kicker("PROJECT STUDY 1  ·  9 DECEMBER 2026")
  
  // Hero text-to-text spacing uses two Fibonacci steps backward: 21 pt.
  #hero-line("From waste cooking oil")
  #hero-line("to measured shaft power")
  
  #rule-element()
  
   #semantic-text-object(text(size: type-scale.supporting, fill: ink)[Effect of atomizer-inlet WCO temperature#linebreak()in a proposed boiler–steam-expander system], type-scale.supporting)
  
  #semantic-text-object(text(size: type-scale.supporting)[Barotilla  ·  Dangka  ·  Enriquez  ·  Malgapo], type-scale.supporting)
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
#rule-element()
#centered-object(text(size: type-scale.card-title, weight: "bold")[Does atomizer-inlet WCO temperature change shaft-power performance?], type-scale.card-title)
#centered-object(text(size: type-scale.supporting, fill: palette.faint)[The net effect must be measured; improved atomization or hotter fuel does not automatically mean higher useful output.], type-scale.supporting)
], "02", "IMAN")
#pagebreak()

// 03 — 1:15 — IMAN
#slide("02  /  OBJECTIVES & BOUNDARIES", "A focused question, not a broad fuel comparison.", [
#weighted-two-col(
  [
    #kicker("WHAT THE STUDY WILL DETERMINE")
    
    #card-title("Characterize → compare → evaluate")
    
    #body("1. Characterize one traceable WCO batch.\n2. Compare shaft-power-versus-load maps at three feasible atomizer-inlet temperatures.\n3. Evaluate system-input-to-shaft efficiency and supporting operating responses.\n4. Identify the best valid tested temperature condition.")
    
    #small("The best tested condition is selected from the measured maps; it is not a fourth treatment.")
  ],
  [
    #kicker("WHAT THE STUDY DOES NOT CLAIM")
    
    #card-title("Bounded scope")
    
    #body("One characterized raw-WCO batch · one independent variable · the tested apparatus and safe operating envelope.\n\nNo generator, multi-feedstock comparison, emissions-performance claim, commercial-readiness claim or population-wide conclusion.")
    
    #small("Facility access, equipment, calibration, costs and regulatory approvals remain to be verified.")
  ],
)
#rule-element()
#centered-object(text(size: type-scale.supporting, weight: "bold")[No fabrication, pressure testing or firing before qualified review, applicable approvals, inspection and approved commissioning.], type-scale.supporting)
], "03", "IMAN")
#pagebreak()

// 04 — 0:55 — NEIL
#slide("03  /  LITERATURE SYNTHESIS", "The building blocks already exist in prior research.", [
#two-col(
  [
    #panel("FUEL & COMBUSTION", "WCO properties and preheating", "Studies address waste-oil variability, fuel conditioning, preheating, viscosity and combustion behavior. These establish why feedstock characterization and controlled delivery matter.")
    
    #panel("ATOMIZATION", "Spray formation", "Research on spray and atomization shows that fuel properties and operating conditions influence how liquid fuel is dispersed and prepared for combustion.")
  ],
  [
    #panel("THERMAL SYSTEMS", "Boilers and steam", "Prior work and technical disclosures cover waste-oil combustion, boiler heat transfer and steam-generation arrangements.")
    
    #panel("MECHANICAL OUTPUT", "Steam expanders", "Steam-engine and expander precedents support the use of a mechanical load and torque/speed measurement to characterize shaft output.")
  ],
)
#rule-element()
#small("The review includes experimental studies, method precedents, patents and standards. These source types are not interchangeable; patent disclosures do not prove tested performance.")
], "04", "NEIL")
#pagebreak()

// 05 — 0:55 — NEIL
#slide("04  /  THEORETICAL & CONCEPTUAL LOGIC", "Trace the effect from fuel temperature to shaft output.", [
#flow-row(
  flow-stage("WCO temperature", "Measured before atomizer"),
  [#centered-object(text(size: type-scale.symbol, weight: "bold")[→], type-scale.symbol)],
  flow-stage("Fuel properties", "Viscosity + density"),
  [#centered-object(text(size: type-scale.symbol, weight: "bold")[→], type-scale.symbol)],
  flow-stage("Delivery + spray", "Mass flow + atomization"),
)
#flow-turn()
#flow-row(
  flow-stage("Shaft output", "Torque × speed"),
  [#centered-object(text(size: type-scale.symbol, weight: "bold")[←], type-scale.symbol)],
  flow-stage("Steam generation", "Boiler heat transfer"),
  [#centered-object(text(size: type-scale.symbol, weight: "bold")[←], type-scale.symbol)],
  flow-stage("Combustion", "Heat release"),
)
#rule-element()
#centered-object(text(size: type-scale.supporting)[The study tests the system-level response while holding the other declared operating conditions as consistent as practicable.], type-scale.supporting)
], "05", "NEIL")
#pagebreak()

// 06 — 0:40 — NEIL
#slide("05  /  BOUNDED RESEARCH GAP", "The contribution is the controlled measurement.", [
#two-col(
  [
    #kicker("ESTABLISHED FOUNDATIONS")
    #card-title("Prior work covers the components")
    #body("WCO preheating\nAtomization and spray\nWaste-oil combustion\nBoiler and steam systems\nExternal-combustion power concepts")
  ],
  [
    #kicker("WHAT THIS STUDY MEASURES")
    #card-title("Measured raw-WCO atomizer-inlet temperature")
    #body("↓\nDirect shaft-power-versus-load response")
    #small("With synchronized all-input energy accounting")
  ],
)
#rule-element()
#two-col(
  [
    #small("No claim that the architecture, WCO preheating or individual components are new.")
  ],
  [
    #small("Contribution is limited to one characterized batch, the selected apparatus and the tested safe operating range.")
  ],
  top-size: type-scale.supporting,
  bottom-size: type-scale.supporting,
)
], "06", "NEIL")
#pagebreak()

// 07 — 0:55 — ERNEST
#slide("06  /  PROPOSED SYSTEM", "The proposed prototype follows this process boundary.", [
  #proposed-system-schematic(compact: true, landscape: true)
  
  #centered-object(text(size: type-scale.supporting, fill: palette.faint)[Manuscript Figure 1 · proposed design representation · not fabricated or as-built · no generator included], type-scale.supporting)
], "07", "ERNEST")
#pagebreak()

// 08 — 0:55 — ERNEST
#slide("07  /  ENGINEERING BASIS", "Each stage has to match the next stage.", [
#two-col(
  [
    #panel("FUEL SIDE", "Condition and atomize", "Measured WCO properties guide filtration, heating, pump and atomizer selection. Temperature affects density and viscosity, so volumetric settings alone cannot establish equal fuel mass flow.")
    
    #panel("THERMAL SIDE", "Combustion and steam", "The burner supplies heat to the boiler. Steam state and flow must be measured at defined physical planes; pressure and temperature alone do not establish quality in a two-phase region.")
  ],
  [
    #panel("MECHANICAL SIDE", "Expander and load", "The expander converts steam energy into rotation. A brake/dynamometer applies a controlled load while torque and rotational speed are measured.")
    
    #panel("DESIGN STATUS", "Selection remains conditional", "The small reciprocating steam engine is a candidate; an impulse turbine is an alternative. Ratings, pressure, flow and setpoints depend on verified equipment, facility capability, calculations and qualified review.")
  ],
)
#rule-element()
#centered-object(text(size: type-scale.supporting, fill: palette.faint)[The system is a proposal. No component is represented as procured, fabricated, commissioned or safety-approved.], type-scale.supporting)
], "08", "ERNEST")
#pagebreak()

// 09 — 0:40 — ERNEST
#slide("08  /  DIRECT OUTPUT MEASUREMENT", "Measure torque and speed at the shaft.", [
#equation-object($P_b = tau omega$, type-scale.title, weight: "bold")
#equation-object($omega = (2 pi N) / 60$, type-scale.supporting)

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
#rule-element()
#centered-object(text(size: type-scale.supporting, fill: palette.faint)[Useful output is mechanical shaft power—not inferred steam power and not generator-terminal electricity.], type-scale.supporting)
], "09", "ERNEST")
#pagebreak()

// 10 — 0:55 — MALGAPO
#slide("09  /  EXPERIMENTAL DESIGN", "Change one factor. Keep the comparison fair.", [
#centered-object(text(size: type-scale.kicker, weight: "bold", fill: palette.muted)[SOLE INDEPENDENT VARIABLE · MEASURED IMMEDIATELY BEFORE THE ATOMIZER], type-scale.kicker)
#centered-object(text(size: type-scale.card-title, weight: "bold")[#independent_variable], type-scale.card-title)

#three-col(
  [
    #centered-object(text(size: type-scale.card-title, weight: "bold")[T1], type-scale.card-title)
    #centered-object(text(size: type-scale.supporting, fill: palette.faint)[Lower feasible level], type-scale.supporting)
  ],
  [
    #centered-object(text(size: type-scale.card-title, weight: "bold")[T2], type-scale.card-title)
    #centered-object(text(size: type-scale.supporting, fill: palette.faint)[Intermediate level], type-scale.supporting)
  ],
  [
    #centered-object(text(size: type-scale.card-title, weight: "bold")[T3], type-scale.card-title)
    #centered-object(text(size: type-scale.supporting, fill: palette.faint)[Higher feasible level], type-scale.supporting)
  ],
  top-size: type-scale.card-title,
  bottom-size: type-scale.supporting,
)
#rule-element()
#two-col(
  [
    #kicker("HOLD CONSISTENT")
    
    #body("Same characterized batch\nTarget fuel mass flow\nCombustion-air condition\nBurner/atomizer configuration")
  ],
  [
    #kicker("REPEAT THE SAME SEQUENCE")
    
    #body("Approved expander-inlet state target\nCommon brake-load sweep\nSame steady-state acceptance rules")
  ],
)

#centered-object(text(size: type-scale.supporting, fill: palette.faint)[T1–T3 are labels, not selected numerical setpoints. Feasible levels follow characterization, circuit validation, uncertainty review and safety approval.], type-scale.supporting)
], "10", "MALGAPO")
#pagebreak()

// 11 — 0:55 — MALGAPO
#slide("10  /  TEST SEQUENCE & DATA QUALITY", "A valid comparison depends on valid measurements.", [
#two-col(
  [
    #kicker("PROPOSED RUN")
    
    #body("1. Characterize and prepare one batch.\n2. Validate the fuel circuit without ignition.\n3. Establish the approved treatment temperature.\n4. Operate through the same brake-load sequence.\n5. Record synchronized steady-state data.\n6. Shut down; restore documented starting conditions for the next independent run.")
  ],
  [
    #kicker("MEASUREMENT INTEGRITY")
    
    #body("Measure fuel mass flow at the relevant delivery plane; pump speed is not mass flow.\n\nSynchronize torque, speed, fuel input and auxiliary inputs over the same accepted interval.\n\nA new independent run requires a separate startup–steady-state–shutdown cycle. Multiple time samples within one run are not independent replicates.")
  ],
)
#rule-element()
#centered-object(text(size: type-scale.supporting, weight: "bold")[Calibration, repeatability, uncertainty and deviations must be documented before interpreting differences.], type-scale.supporting)
], "11", "MALGAPO")
#pagebreak()

// 12 — 0:40 — MALGAPO
#slide("11  /  PERFORMANCE EVALUATION", "Count every input once. Compare synchronized output.", [
#equation-object($eta_"sys" = P_b / dot(E)_"in" times 100%$, type-scale.title, weight: "bold")
#centered-object(text(size: type-scale.supporting)[Fuel energy + auxiliary electrical real power + external thermal input], type-scale.supporting)

#two-col(
  [
    #kicker("PRIMARY OUTCOME")
    
    #card-title(primary_outcome_label)
    
    #body("Maximum valid sustained shaft power over the common load sweep.")
  ],
  [
    #kicker("SECONDARY OUTCOME")
    
    #card-title(secondary_outcome_label)
    
    #body("System-input-to-shaft efficiency at synchronized operating conditions.")
  ],
)
#rule-element()
#centered-object(text(size: type-scale.body, weight: "bold")[One characterized batch · one controlled temperature variable · measured mechanical output], type-scale.body)

#centered-object(text(size: type-scale.body, weight: "bold")[Thank you. We welcome your questions.], type-scale.body)
], "12", "MALGAPO")
