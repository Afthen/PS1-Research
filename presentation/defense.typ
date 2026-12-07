// Seven-slide, five-minute Project Study 1 proposal-defense deck.
#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative

// Visual contract: black and white only; minimal on-slide words; narration belongs to the presenter.
#set page(
  width: 13.333in,
  height: 7.5in,
  margin: (x: 0.72in, y: 0.56in),
  fill: rgb("#FFFFFF"),
)
#set text(font: "Libertinus Serif", size: 18pt, fill: rgb("#000000"), lang: "en")
#set par(leading: 0.82em, spacing: 0.35em)
#set heading(numbering: none)
#show math.equation: set text(size: 25pt)

#let ink = rgb("#000000")
#let paper = rgb("#FFFFFF")
#let kicker(value) = text(size: 10pt, weight: "bold", fill: ink)[#value]
#let heading(value) = text(size: 31pt, weight: "bold", fill: ink)[#value]
#let sub(value) = text(size: 14pt, fill: ink)[#value]
#let rule() = line(length: 100%, stroke: 1pt + ink)
#let foot(n) = [
  #v(1fr)
  #rule()
  #v(5pt)
  #align(right)[#text(size: 9pt, fill: ink)[PROJECT STUDY 1  ·  PROPOSAL DEFENSE  ·  #n / 07]]
]
#let slide-head(section, title) = [
  #kicker(section)
  #v(10pt)
  #heading(title)
  #v(15pt)
]

// 01 — 0:25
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
#foot("01")

#pagebreak()

// 02 — 0:40
#slide-head("01  /  THE QUESTION", "Not whether WCO burns.")
#v(20pt)
#align(center)[
  #text(size: 31pt, weight: "bold", fill: ink)[
    What changes when\
    inlet temperature changes?
  ]
]
#v(25pt)
#rule()
#v(14pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,
  [
    #kicker("PRIOR ART")
    #v(7pt)
    #text(size: 15pt)[WCO preheating · waste-oil boilers · steam systems]
  ],
  [
    #kicker("BOUNDED CONTRIBUTION")
    #v(7pt)
    #text(size: 15pt)[#independent_variable_label → #primary_outcome_label]
  ],
)
#foot("02")

#pagebreak()

// 03 — 0:55
#slide-head("02  /  THE SYSTEM", "Follow the energy to the shaft.")
#v(36pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 18pt,
  [
    #align(center)[#text(size: 21pt, weight: "bold")[01]]
    #align(center)[#text(size: 18pt, weight: "bold")[WCO]]
    #align(center)[#text(size: 11pt)[One characterized batch]]
  ],
  [
    #align(center)[#text(size: 21pt, weight: "bold")[02]]
    #align(center)[#text(size: 18pt, weight: "bold")[Fuel + burner]]
    #align(center)[#text(size: 11pt)[Condition · meter · atomize]]
  ],
  [
    #align(center)[#text(size: 21pt, weight: "bold")[03]]
    #align(center)[#text(size: 18pt, weight: "bold")[Boiler]]
    #align(center)[#text(size: 11pt)[Combustion heat → steam]]
  ],
)
#v(20pt)
#align(center)[#text(size: 25pt, weight: "bold")[↓]]
#v(15pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 18pt,
  [
    #align(center)[#text(size: 21pt, weight: "bold")[04]]
    #align(center)[#text(size: 18pt, weight: "bold")[Expander]]
    #align(center)[#text(size: 11pt)[#expander_candidate]]
  ],
  [
    #align(center)[#text(size: 21pt, weight: "bold")[05]]
    #align(center)[#text(size: 18pt, weight: "bold")[Brake]]
    #align(center)[#text(size: 11pt)[Mechanical load]]
  ],
  [
    #align(center)[#text(size: 21pt, weight: "bold")[06]]
    #align(center)[#text(size: 18pt, weight: "bold")[Shaft]]
    #align(center)[#text(size: 11pt)[#primary_outcome_label]]
  ],
)
#v(18pt)
#align(center)[#text(size: 11pt)[Functional proposal only · equipment and ratings remain unselected · #no_generator_scope]]
#foot("03")

#pagebreak()

// 04 — 1:00
#slide-head("03  /  EXPERIMENTAL LOGIC", "One variable. Three levels.")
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
#align(center)[#text(size: 13pt)[Same batch  ·  mass flow  ·  air  ·  configuration  ·  load sweep]]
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
#foot("04")

#pagebreak()

// 05 — 1:00
#slide-head("04  /  MEASUREMENT", "Measure useful output directly.")
#v(25pt)
#align(center)[
  #kicker("MECHANICAL SHAFT POWER")
  #v(10pt)
  $P_b = tau omega$
  #v(6pt)
  #text(size: 13pt)[Measured torque × rotational speed]
]
#v(24pt)
#rule()
#v(20pt)
#align(center)[
  #kicker("SYSTEM-INPUT-TO-SHAFT EFFICIENCY")
  #v(10pt)
  $eta_"sys" = P_b / dot(E)_"in"$
  #v(8pt)
  #text(size: 13pt)[#input_boundary]
]
#v(17pt)
#align(center)[#text(size: 11pt)[Synchronized over the same accepted steady-state interval · count each input once]]
#foot("05")

#pagebreak()

// 06 — 0:40
#slide-head("05  /  OPEN GATES", "Not yet established.")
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
    #kicker("NON-NEGOTIABLE")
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
#align(center)[#text(size: 11pt)[Budget ceiling: #budget_ceiling  ·  base-case target: #base_case_target]]
#foot("06")

#pagebreak()

// 07 — 0:15
#align(center)[
  #v(68pt)
  #text(size: 31pt, weight: "bold")[
    One WCO batch.\
    One temperature variable.\
    Measured shaft-power maps.
  ]
  #v(30pt)
  #rule()
  #v(22pt)
  #text(size: 25pt, weight: "bold")[Questions?]
  #v(18pt)
  #text(size: 11pt)[Proposal only · not yet commissioned or experimentally validated]
]
#foot("07")
