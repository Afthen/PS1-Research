// Eight-slide, 4:55 Project Study 1 proposal-defense deck.
// Each member has a distinct content segment; the shared measurement slide has a timed handoff.
#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative

// Visual contract: black and white only; minimal on-slide words; narration belongs to the presenter.
#set page(
  width: 13.333in,
  height: 7.5in,
  margin: (x: 0.72in, y: 0.56in),
  fill: rgb("#000000"),
)
#set text(font: "Libertinus Serif", size: 18pt, fill: rgb("#FFFFFF"), lang: "en")
#set par(leading: 0.82em, spacing: 0.35em)
#set heading(numbering: none)
#show math.equation: set text(size: 25pt)

#let ink = rgb("#FFFFFF")
#let paper = rgb("#000000")
#let kicker(value) = text(size: 10pt, weight: "bold", fill: ink)[#value]
#let heading(value) = text(size: 31pt, weight: "bold", fill: ink)[#value]
#let sub(value) = text(size: 14pt, fill: ink)[#value]
#let rule() = line(length: 100%, stroke: 1pt + ink)
#let foot(n, speaker) = [
  #v(1fr)
  #rule()
  #v(5pt)
  #grid(
    columns: (1fr, auto),
    gutter: 12pt,
    [#text(size: 8pt, fill: ink)[#speaker]],
    [#align(right)[#text(size: 9pt, fill: ink)[PROJECT STUDY 1  ·  PROPOSAL DEFENSE  ·  #n / 08]]],
  )
]
#let slide-head(section, title) = [
  #kicker(section)
  #v(10pt)
  #heading(title)
  #v(15pt)
]

// 01 — 0:05
#align(center)[
  #v(48pt)
  #kicker("PROJECT STUDY 1  ·  9 DECEMBER 2026")
  #v(28pt)
  #text(size: 39pt, weight: "bold", fill: ink)[
    From waste cooking oil\
    to measured shaft power
  ]
  #v(20pt)
  #rule()
  #v(17pt)
  #text(size: 19pt, fill: ink)[
    Effect of atomizer-inlet WCO temperature\
    in a proposed boiler–steam-expander system
  ]
  #v(38pt)
  #text(size: 13pt, fill: ink)[Barotilla  ·  Dangka  ·  Enriquez  ·  Malgapo]
]
#foot("01", "IMAN · MEMBER 1")

#pagebreak()

// 02 — 0:35
#slide-head("01  /  PROBLEM & PURPOSE", "The question is what temperature changes.")
#v(20pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 18pt,
  [
    #kicker("THE FEEDSTOCK")
    #v(9pt)
    #text(size: 17pt, weight: "bold")[Waste cooking oil]
    #v(7pt)
    #text(size: 13pt)[Variable properties require characterization and controlled delivery.]
  ],
  [
    #kicker("THE ENGINEERING ISSUE")
    #v(9pt)
    #text(size: 17pt, weight: "bold")[Temperature matters]
    #v(7pt)
    #text(size: 13pt)[Temperature changes viscosity and density, affecting fuel handling and atomization.]
  ],
  [
    #kicker("THE UNKNOWN")
    #v(9pt)
    #text(size: 17pt, weight: "bold")[Useful output]
    #v(7pt)
    #text(size: 13pt)[The net effect on directly measured shaft power must be tested, not assumed.]
  ],
)
#v(24pt)
#rule()
#v(14pt)
#align(center)[
  #text(size: 20pt, weight: "bold")[Does atomizer-inlet WCO temperature change shaft-power performance?]
]
#v(9pt)
#align(center)[#text(size: 11pt)[One characterized batch · one controlled temperature variable · no assumed improvement]]
#foot("02", "IMAN · MEMBER 1")

#pagebreak()

// 03 — 0:30
#slide-head("02  /  PRIOR ART & GAP", "The gap is narrower than “can WCO burn?”")
#v(20pt)
#align(center)[
  #text(size: 28pt, weight: "bold", fill: ink)[
    What is already known\
    ≠\
    What this study measures
  ]
]
#v(23pt)
#rule()
#v(14pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,
  [
    #kicker("PRIOR ART")
    #v(7pt)
    #text(size: 15pt)[WCO preheating · atomization · waste-oil boilers · steam-power architectures]
  ],
  [
    #kicker("BOUNDED CONTRIBUTION")
    #v(7pt)
    #text(size: 15pt)[#independent_variable_label → #primary_outcome_label, with synchronized all-input energy accounting]
  ],
)
#v(12pt)
#align(center)[#text(size: 11pt)[No first-ever or integrated-architecture novelty claim.]]
#foot("03", "IMAN · MEMBER 1")

#pagebreak()

// 04 — 0:45
#slide-head("03  /  THE SYSTEM", "Follow the energy to the shaft.")
#v(36pt)
#v(36pt)
#grid(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  gutter: 9pt,
  [
    #align(center)[#text(size: 17pt, weight: "bold")[01]]
    #align(center)[#text(size: 14pt, weight: "bold")[WCO]]
    #align(center)[#text(size: 10pt)[One batch]]
  ],
  [
    #align(center)[#text(size: 17pt, weight: "bold")[02]]
    #align(center)[#text(size: 14pt, weight: "bold")[Fuel]]
    #align(center)[#text(size: 10pt)[Condition + meter]]
  ],
  [
    #align(center)[#text(size: 17pt, weight: "bold")[03]]
    #align(center)[#text(size: 14pt, weight: "bold")[Burner]]
    #align(center)[#text(size: 10pt)[Atomize + burn]]
  ],
  [
    #align(center)[#text(size: 17pt, weight: "bold")[04]]
    #align(center)[#text(size: 14pt, weight: "bold")[Boiler]]
    #align(center)[#text(size: 10pt)[Generate steam]]
  ],
  [
    #align(center)[#text(size: 17pt, weight: "bold")[05]]
    #align(center)[#text(size: 14pt, weight: "bold")[Expander]]
    #align(center)[#text(size: 10pt)[Candidate only]]
  ],
  [
    #align(center)[#text(size: 17pt, weight: "bold")[06]]
    #align(center)[#text(size: 14pt, weight: "bold")[Shaft]]
    #align(center)[#text(size: 10pt)[Shaft power]]
  ],
)
#v(28pt)
#align(center)[#text(size: 14pt, weight: "bold")[WCO → Fuel → Burner → Boiler → Expander → Shaft]]
#v(12pt)
#align(center)[#text(size: 11pt)[Functional proposal only · equipment and ratings remain unselected · #no_generator_scope]]
#foot("04", "ERNEST · MEMBER 3")

#pagebreak()

// 05 — 0:50
#slide-head("04  /  EXPERIMENTAL LOGIC", "Change one factor. Measure the response.")
#v(20pt)
#align(center)[
  #kicker("MEASURED IMMEDIATELY UPSTREAM OF THE ATOMIZER")
  #v(10pt)
  #text(size: 27pt, weight: "bold")[#independent_variable_label]
  #v(22pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 18pt,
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
#v(15pt)
#rule()
#v(12pt)
#align(center)[#text(size: 13pt)[Same batch · target mass flow · air · configuration · common load sweep]]
#v(20pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 22pt,
  [
    #kicker("PRIMARY")
    #v(6pt)
    #text(size: 17pt, weight: "bold")[#primary_outcome_label]
  ],
  [
    #kicker("SECONDARY")
    #v(6pt)
    #text(size: 17pt, weight: "bold")[#secondary_outcome_label]
  ],
)
#v(12pt)
#align(center)[#text(size: 10pt)[Feasible levels follow characterization, circuit validation, uncertainty review, and safety approval.]]
#foot("05", "ERNEST · MEMBER 3")

#pagebreak()

// 06 — 0:35
#slide-head("05  /  MEASUREMENT", "Measure output; account for every input.")
#v(25pt)
#align(center)[
  #kicker("DIRECT MECHANICAL OUTPUT")
  #v(10pt)
  $P_b = tau omega$
  #v(6pt)
  #text(size: 13pt)[Measured torque × rotational speed]
]
#v(24pt)
#rule()
#v(20pt)
#align(center)[
  #kicker("ERNEST  /  SHAFT-POWER MEASUREMENT")
  #v(10pt)
  $P_b = tau omega$
  #v(8pt)
  #text(size: 13pt)[Calibrated torque × measured rotational speed]
]
#v(17pt)
#align(center)[#text(size: 11pt)[Direct shaft output · measured at the expander brake/dynamometer]]
#foot("06", "ERNEST · MEMBER 3")

#pagebreak()

// 07 — 0:55
#slide-head("06  /  LIMITS & HOLDPOINTS", "What remains to be established.")
#v(15pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 25pt,
  [
    #kicker("TO BE VERIFIED")
    #v(10pt)
    #text(size: 18pt)[
      Host + expander\
      WCO properties\
      Fuel circuit + atomizer\
      Calibration + total cost
    ]
  ],
  [
    #kicker("BEFORE ANY BUILD OR FIRING")
    #v(10pt)
    #text(size: 18pt, weight: "bold")[
      Qualified review\
      Required approvals\
      Inspection + protection\
      Approved commissioning
    ]
  ],
)
#v(22pt)
#rule()
#v(12pt)
#align(center)[#text(size: 12pt)[No fabrication or firing before qualified clearance.]]
#align(center)[#text(size: 11pt)[Budget ceiling: #budget_ceiling · base-case target: #base_case_target]]
#foot("07", "MALGAPO · MEMBER 4")

#pagebreak()

// 08 — 0:40
#align(center)[
  #v(68pt)
  #text(size: 29pt, weight: "bold")[
    Count every input once.\
    Compare synchronized output.\
    Report the measured boundary.
  ]
  #v(30pt)
  #rule()
  #v(22pt)
  #text(size: 22pt, weight: "bold")[$eta_"sys" = P_b / dot(E)_"in"$]
  #v(18pt)
  #text(size: 11pt)[Fuel · auxiliary electricity · external heat · each counted once]\
  #v(8pt)
  #text(size: 17pt, weight: "bold")[Questions?]\
  #text(size: 10pt)[Proposal only · not yet commissioned or experimentally validated]
]
#foot("08", "MALGAPO · MEMBER 4")
