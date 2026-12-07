// Eight-slide, 4:55 Project Study 1 proposal-defense deck.
// Each member has a distinct content segment; the shared measurement slide has a timed handoff.
#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative

// Visual contract: monochrome, with a consistent role-based typographic size hierarchy.
#set page(
  width: 13.333in,
  height: 7.5in,
  margin: (x: 0.72in, y: 0.56in),
  fill: rgb("#000000"),
)
#set text(font: "Libertinus Serif", size: 14pt, fill: rgb("#FFFFFF"), lang: "en")
#set par(leading: 0.92em, spacing: 0.28em)
#set heading(numbering: none)
#show math.equation: set text(size: 25pt)

#let ink = rgb("#FFFFFF")
#let muted = rgb("#777777")
#let kicker(value) = text(size: 10pt, weight: "bold", fill: muted)[#value]
#let slide-title(value) = text(size: 30pt, weight: "bold", fill: ink)[#value]
#let card-title(value) = text(size: 17pt, weight: "bold", fill: ink)[#value]
#let callout(value) = text(size: 24pt, weight: "bold", fill: ink)[#value]
#let sub(value) = text(size: 19pt, fill: ink)[#value]
#let stage-number(value) = text(size: 17pt, weight: "bold", fill: ink)[#value]
#let stage-title(value) = text(size: 14pt, weight: "bold", fill: ink)[#value]
#let stage-detail(value) = text(size: 10pt, fill: ink)[#value]
#let rule() = line(length: 100%, stroke: 1pt + ink)
#let foot(n, speaker) = [
  #v(1fr)
  #line(length: 100%, stroke: 0.5pt + muted)
  #v(5pt)
  #grid(
    columns: (1fr, auto),
    gutter: 12pt,
    [#text(size: 8pt, fill: muted)[PRESENTER · #speaker]],
    [#align(right)[#text(size: 8pt, fill: muted)[PROJECT STUDY 1  ·  PROPOSAL DEFENSE  ·  #n / 08]]],
  )
]
#let slide-head(section, title) = [
  #kicker(section)
  #v(14pt)
  #slide-title(title)
  #v(18pt)
]

// 01 — 0:05
#align(center)[
  #v(48pt)
  #kicker("PROJECT STUDY 1  ·  9 DECEMBER 2026")
  #v(30pt)
  #text(size: 39pt, weight: "bold", fill: ink)[
    From waste cooking oil#linebreak()to measured shaft power
  ]
  #v(22pt)
  #rule()
  #v(20pt)
  #sub[
    Effect of atomizer-inlet WCO temperature#linebreak()in a proposed boiler–steam-expander system
  ]
  #v(38pt)
  #text(size: 13pt)[Barotilla  ·  Dangka  ·  Enriquez  ·  Malgapo]
]
#foot("01", "IMAN")

#pagebreak()

// 02 — 0:35
#slide-head("01  /  PROBLEM & PURPOSE", "The question is what temperature changes.")
#v(22pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 22pt,
  [
    #kicker("THE FEEDSTOCK")
    #v(12pt)
    #card-title("Waste cooking oil")
    #v(10pt)
    #text(size: 13pt)[Variable properties require characterization and controlled delivery.]
  ],
  [
    #kicker("THE ENGINEERING ISSUE")
    #v(12pt)
    #card-title("Temperature matters")
    #v(10pt)
    #text(size: 13pt)[Temperature changes viscosity and density, affecting fuel handling and atomization.]
  ],
  [
    #kicker("THE UNKNOWN")
    #v(12pt)
    #card-title("Useful output")
    #v(10pt)
    #text(size: 13pt)[The net effect on directly measured shaft power must be tested, not assumed.]
  ],
)
#v(25pt)
#rule()
#v(18pt)
#align(center)[
  #text(size: 20pt, weight: "bold")[Does atomizer-inlet WCO temperature change shaft-power performance?]
]
#v(12pt)
#align(center)[#text(size: 11pt)[One characterized batch · one controlled temperature variable · no assumed improvement]]
#foot("02", "IMAN")

#pagebreak()

// 03 — 0:30
#slide-head("02  /  SCOPE & HOLDPOINTS", "What remains to be established.")
#v(20pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 28pt,
  [
    #kicker("TO BE VERIFIED")
    #v(14pt)
    #text(size: 17pt)[Host + expander#linebreak()WCO properties#linebreak()Fuel circuit + atomizer#linebreak()Calibration + total cost]
  ],
  [
    #kicker("BEFORE ANY BUILD OR FIRING")
    #v(14pt)
    #text(size: 17pt, weight: "bold")[
      Qualified review#linebreak()Required approvals#linebreak()Inspection + protection#linebreak()Approved commissioning
    ]
  ],
)
#v(25pt)
#rule()
#v(18pt)
#align(center)[#text(size: 12pt)[No fabrication or firing before qualified clearance.]]
#v(10pt)
#align(center)[#text(size: 11pt)[Budget ceiling: #budget_ceiling · base-case target: #base_case_target]]
#foot("03", "IMAN")

#pagebreak()

// 04 — 0:45
#slide-head("03  /  PRIOR ART & GAP", "The gap is narrower than “can WCO burn?”")
#v(24pt)
#align(center)[
  #text(size: 27pt, weight: "bold", fill: ink)[
    What is already known    ≠    What this study measures
  ]
]
#v(26pt)
#rule()
#v(18pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 28pt,
  [
    #kicker("PRIOR ART")
    #v(12pt)
    #text(size: 15pt)[WCO preheating#linebreak()Atomization#linebreak()Waste-oil boilers#linebreak()Steam-power architectures]
  ],
  [
    #kicker("BOUNDED CONTRIBUTION")
    #v(12pt)
    #text(size: 22pt, weight: "bold")[
      #independent_variable_label#linebreak()↓#linebreak()#primary_outcome_label
    ]
    #v(14pt)
    #text(size: 13pt)[Synchronized all-input energy accounting]
  ],
)
#v(18pt)
#align(center)[No first-ever or integrated-architecture novelty claim.]
#foot("04", "NEIL")

#pagebreak()

// 05 — 0:50
#slide-head("04  /  THE SYSTEM", "Follow the energy to the shaft.")
#v(24pt)
#rule()
#v(26pt)
#grid(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #align(center)[#stage-number("01")]
    #v(12pt)
    #align(center)[#stage-title("WCO")]
    #v(12pt)
    #align(center)[#stage-detail("One batch")]
  ],
  [
    #align(center)[#stage-number("02")]
    #v(12pt)
    #align(center)[#stage-title("Fuel")]
    #v(12pt)
    #align(center)[#stage-detail("Condition + meter")]
  ],
  [
    #align(center)[#stage-number("03")]
    #v(12pt)
    #align(center)[#stage-title("Burner")]
    #v(12pt)
    #align(center)[#stage-detail("Atomize + burn")]
  ],
  [
    #align(center)[#stage-number("04")]
    #v(12pt)
    #align(center)[#stage-title("Boiler")]
    #v(12pt)
    #align(center)[#stage-detail("Generate steam")]
  ],
  [
    #align(center)[#stage-number("05")]
    #v(12pt)
    #align(center)[#stage-title("Expander")]
    #v(12pt)
    #align(center)[#stage-detail("Candidate only")]
  ],
  [
    #align(center)[#stage-number("06")]
    #v(12pt)
    #align(center)[#stage-title("Shaft")]
    #v(12pt)
    #align(center)[#stage-detail("Shaft power")]
  ],
)
#v(26pt)
#rule()
#v(20pt)
#align(center)[#text(size: 15pt, weight: "bold")[WCO → Fuel → Burner → Boiler → Expander → Shaft]]
#v(14pt)
#align(center)[#text(size: 11pt)[Functional proposal only · equipment and ratings remain unselected · #no_generator_scope]]
#foot("05", "ERNEST")

#pagebreak()

// 06 — 0:35
#slide-head("05  /  MEASUREMENT", "Measure mechanical output directly.")
#v(34pt)
#align(center)[
  #kicker("ERNEST  /  SHAFT-POWER MEASUREMENT")
  #v(22pt)
  #text(size: 25pt, weight: "bold")[$P_b = tau omega$]
  #v(18pt)
  #text(size: 13pt)[Calibrated torque × measured rotational speed]
]
#v(26pt)
#rule()
#v(18pt)
#align(center)[#text(size: 11pt)[Direct shaft output · measured at the expander brake/dynamometer]]
#foot("06", "ERNEST")

#pagebreak()

// 07 — 0:55
#slide-head("06  /  EXPERIMENTAL LOGIC", "Change one factor. Measure the response.")
#v(22pt)
#align(center)[
  #kicker("MEASURED IMMEDIATELY UPSTREAM OF THE ATOMIZER")
  #v(16pt)
  #text(size: 27pt, weight: "bold")[#independent_variable_label]
  #v(24pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 20pt,
    [
      #align(center)[#text(size: 27pt, weight: "bold")[T1]]
    ],
    [
      #align(center)[#text(size: 27pt, weight: "bold")[T2]]
    ],
    [
      #align(center)[#text(size: 27pt, weight: "bold")[T3]]
    ],
  )
]
#v(20pt)
#rule()
#v(18pt)
#align(center)[#text(size: 13pt)[Same batch · target mass flow · air · configuration · common load sweep]]
#v(22pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 26pt,
  [
    #kicker("PRIMARY")
    #v(10pt)
    #text(size: 17pt, weight: "bold")[#primary_outcome_label]
  ],
  [
    #kicker("SECONDARY")
    #v(10pt)
    #text(size: 17pt, weight: "bold")[#secondary_outcome_label]
  ],
)
#v(16pt)
#align(center)[#text(size: 10pt)[Feasible levels follow characterization, circuit validation, uncertainty review, and safety approval.]]
#foot("07", "MALGAPO")

#pagebreak()

// 08 — 0:40
#align(center)[
  #v(58pt)
  #text(size: 29pt, weight: "bold")[
    Count every input once.#linebreak()Compare synchronized output.#linebreak()Report the measured boundary.
  ]
  #v(32pt)
  #rule()
  #v(28pt)
  #text(size: 22pt, weight: "bold")[$eta_"sys" = P_b / dot(E)_"in"$]
  #v(22pt)
  #text(size: 11pt)[Fuel · auxiliary electricity · external heat · each counted once]  #v(18pt)
  #text(size: 17pt, weight: "bold")[Questions?]
  #v(12pt)
  #text(size: 10pt)[Proposal only · not yet commissioned or experimentally validated]
]
#foot("08", "MALGAPO")
