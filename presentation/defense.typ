// Five-minute Project Study 1 proposal-defense deck.
#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, independent_variable_label, primary_outcome_label, secondary_outcome_label, input_boundary, no_generator_scope, budget_ceiling, base_case_target, expander_candidate, expander_alternative
// Standalone 16:9 slides. Content is deliberately limited to the defensible proposal baseline.
#set page(
  width: 13.333in,
  height: 7.5in,
  margin: (x: 0.62in, y: 0.48in),
  fill: rgb("#0B1220"),
)
#set text(font: "Libertinus Serif", size: 15pt, fill: rgb("#E8EEF7"), lang: "en")
#show math.equation: set text(size: 14pt)
#set par(leading: 0.78em, spacing: 0.5em)
#set heading(numbering: none)

#let accent = rgb("#67D5C5")
#let muted = rgb("#A9B8CC")
#let panel = rgb("#142238")
#let panel2 = rgb("#192B43")
#let edge = rgb("#30445F")
#let warm = rgb("#F3C879")
#let red = rgb("#F28B82")

#let slide-head(kicker, title, subtitle) = [
  #text(size: 10pt, weight: "bold", fill: accent)[#kicker]
  #v(5pt)
  #text(size: 29pt, weight: "bold", fill: rgb("#F5F7FB"))[#title]
  #v(5pt)
  #text(size: 12pt, fill: muted)[#subtitle]
  #v(15pt)
]

#let card(title, body) = box(
  width: 100%,
  fill: panel,
  stroke: 0.8pt + edge,
  radius: 9pt,
  inset: 13pt,
)[
  #text(size: 14pt, weight: "bold", fill: accent)[#title]
  #v(6pt)
  #text(size: 11.5pt, fill: rgb("#E2EAF4"))[#body]
]

#let small-label(value, color: accent) = box(
  fill: rgb("#20384B"),
  radius: 99pt,
  inset: (x: 9pt, y: 4pt),
)[#text(size: 9pt, weight: "bold", fill: color)[#value]]

#let slide-foot(n) = [
  #v(1fr)
  #line(length: 100%, stroke: 0.7pt + edge)
  #v(5pt)
  #align(right)[#text(size: 9pt, fill: muted)[PROJECT STUDY 1  ·  PROPOSAL DEFENSE  ·  #n / 07]]
]

// 01 — 0:25
#align(left)[
  #v(20pt)
  #small-label("9 DECEMBER 2026  ·  FIVE-MINUTE PROPOSAL")
  #v(20pt)
  #text(size: 34pt, weight: "bold", fill: rgb("#F5F7FB"))[
    From waste cooking oil\
    to measured shaft power
  ]
  #v(12pt)
  #text(size: 18pt, fill: accent)[
    Effect of atomizer-inlet WCO temperature in a proposed\
    WCO-fired boiler–steam-expander system
  ]
  #v(22pt)
  #box(width: 78%, fill: panel, stroke: 0.8pt + edge, radius: 10pt, inset: 15pt)[
    #text(size: 12pt, fill: rgb("#E2EAF4"))[
      #strong[Project Study 1 · Chapters I–III]

      Barotilla · Dangka · Enriquez · Malgapo
    ]
  ]
]
#slide-foot("01")

#pagebreak()

// 02 — 0:40
#slide-head(
  "01  /  THE QUESTION",
  "The gap is narrower than “can WCO burn?”",
  "Prior art already covers WCO preheating, waste-oil boilers, and steam-system concepts.",
)
#grid(
  columns: (1fr, 1fr),
  gutter: 13pt,
  [
    #card("Already established", [
      - WCO properties affect pumping, atomization, and combustion
      - Preheating and waste-oil boiler concepts are prior art
      - Waste-oil steam-power architectures have been disclosed
    ])
  ],
  [
    #card("What this study will measure", [
      - #feedstock_scope
      - #independent_variable
      - #primary_outcome_label
      - #secondary_outcome_label
    ])
  ],
)
#v(13pt)
#box(width: 100%, fill: panel2, stroke: 1pt + accent, radius: 9pt, inset: 13pt)[
  #text(size: 16pt, weight: "bold", fill: rgb("#F5F7FB"))[
    Bounded contribution
  ]
  #v(4pt)
  #text(size: 12pt, fill: rgb("#DCE8F2"))[
    The controlled relationship between #independent_variable and #primary_outcome in the tested boiler/steam-expander configuration, with #secondary_outcome—not a “first-ever” system claim.
  ]
]
#slide-foot("02")

#pagebreak()

// 03 — 0:55
#slide-head(
  "02  /  THE PROPOSED SYSTEM",
  "Follow the energy conversion to the shaft",
  "A functional concept only; final equipment, ratings, and facility remain unselected.",
)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #card("1 · Feedstock", [
      #strong[One WCO batch]

      Traceable source; characterize, settle, filter, and prepare consistently.
    ])
  ],
  [
    #card("2 · Fuel delivery", [
      #strong[Condition + meter]

      Control mass flow; measure temperature immediately before the atomizer.
    ])
  ],
  [
    #card("3 · Combustion", [
      #strong[Atomize + burn]

      Fuel and air release heat to the boiler within approved limits.
    ])
  ],
)
#align(center)[#text(size: 18pt, weight: "bold", fill: accent)[↓  heat transfer to water / steam  ↓]]
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #card("4 · Boiler", [
      #strong[Generate steam]

      Measure the required water/steam states at defined planes.
    ])
  ],
  [
    #card("5 · Expander", [
      #strong[Convert steam energy]

      Leading candidate: #expander_candidate; #expander_alternative remains conditional on facility evidence.
    ])
  ],
  [
    #card("6 · Brake", [
      #strong[Measure shaft output]

      Torque and rotational speed under a mechanical load. #no_generator_scope
    ])
  ],
)
#slide-foot("03")

#pagebreak()

// 04 — 1:00
#slide-head(
  "03  /  EXPERIMENTAL LOGIC",
  "Change one factor; map the response",
  "A single-factor engineering performance map—not a multi-factor or population-inference study.",
)
#grid(
  columns: (0.95fr, 1.05fr),
  gutter: 13pt,
  [
    #box(width: 100%, fill: panel2, stroke: 1pt + accent, radius: 9pt, inset: 15pt)[
      #small-label("SOLE INDEPENDENT VARIABLE")
      #v(9pt)
      #text(size: 19pt, weight: "bold", fill: rgb("#F5F7FB"))[
        #independent_variable_label
      ]
      #text(size: 11pt, fill: muted)[Measured bulk temperature immediately upstream of the atomizer]
      #v(12pt)
      #grid(
        columns: (1fr, 1fr, 1fr),
        gutter: 6pt,
        [#box(fill: rgb("#20384B"), radius: 6pt, inset: 8pt)[#align(center)[#text(size: 16pt, weight: "bold", fill: accent)[T1]]]],
        [#box(fill: rgb("#20384B"), radius: 6pt, inset: 8pt)[#align(center)[#text(size: 16pt, weight: "bold", fill: accent)[T2]]]],
        [#box(fill: rgb("#20384B"), radius: 6pt, inset: 8pt)[#align(center)[#text(size: 16pt, weight: "bold", fill: accent)[T3]]]],
      )
      #v(8pt)
      #text(size: 10pt, fill: muted)[Feasible levels chosen only after characterization, circuit validation, uncertainty review, and safety approval.]
    ]
  ],
  [
    #card("Keep consistent or monitor", [
      - #feedstock_scope
      - Target fuel mass flow
      - Combustion-air condition
      - Burner / atomizer configuration
      - Approved expander-inlet state target
      - Same brake-load sequence
      - Same steady-state acceptance rules
    ])
  ],
)
#v(12pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #card("Primary response", [
      #strong[#primary_outcome_label] over the valid load sweep.
    ])
  ],
  [
    #card("Secondary response", [
      #strong[#secondary_outcome_label] at the corresponding maximum-power point; map also reported across load.
    ])
  ],
)
#slide-foot("04")

#pagebreak()

// 05 — 1:00
#slide-head(
  "04  /  MEASUREMENT",
  "Useful output is measured at the shaft",
  "The output and the energy denominator must refer to the same accepted steady-state interval.",
)
#grid(
  columns: (1fr, 1fr),
  gutter: 13pt,
  [
    #card("Direct mechanical output", [
      #strong[Reaction-arm torque]

      $tau = F r_"perp"$

      #strong[Brake / shaft power]

      $P_b = tau omega = tau (2 pi N / 60)$

      Synchronized force/torque and speed samples; calculate instantaneous products before averaging.
    ])
  ],
  [
    #card("Complete input boundary", [
      #strong[System-input-to-shaft efficiency]

      $eta_"sys" = P_b / dot(E)_"in"$

      Include #input_boundary.
    ])
  ],
)
#v(12pt)
#box(width: 100%, fill: panel2, stroke: 0.8pt + edge, radius: 9pt, inset: 12pt)[
  #text(size: 11pt, fill: rgb("#E2EAF4"))[
    #strong[No double counting:] an electrically powered heater is counted once as electrical input—not again as delivered process heat. If a utility input cannot be quantified, complete efficiency cannot be claimed.
  ]
]
#slide-foot("05")

#pagebreak()

// 06 — 0:40
#slide-head(
  "05  /  WHAT REMAINS OPEN",
  "A proposal is not a commissioned machine",
  "The next phase is conditional on real facilities, measured properties, qualified review, and budget.",
)
#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #card("Still to establish", [
      - External host and expander availability
      - WCO rheology, density, and energy basis
      - Pump, atomizer, boiler, and component ratings
      - T1–T3, run count, and numerical uncertainty
      - Complete cost and instrument calibration
    ])
  ],
  [
    #box(width: 100%, fill: rgb("#302B24"), stroke: 0.8pt + warm, radius: 9pt, inset: 13pt)[
      #text(size: 14pt, weight: "bold", fill: warm)[Non-negotiable holdpoints]
      #v(6pt)
      #text(size: 11.5pt, fill: rgb("#F3E9D6"))[
        - Qualified PME design responsibility
        - Applicable DOLE / host approvals
        - Inspection, protection, and approved commissioning
        - No fabrication, pressure testing, or firing before clearance
      ]
    ]
  ],
)
#v(12pt)
#text(size: 11pt, fill: muted)[
  Feasibility is not yet established: the all-in ceiling is #budget_ceiling, with a conservative complete base-case target of no more than #base_case_target.
]
#slide-foot("06")

#pagebreak()

// 07 — 0:15
#align(center)[
  #v(38pt)
  #small-label("THE PROPOSAL IN ONE LINE")
  #v(18pt)
  #text(size: 26pt, weight: "bold", fill: rgb("#F5F7FB"))[
    One characterized WCO batch.\
    One controlled temperature variable.\
    Directly measured shaft-power maps.
  ]
  #v(18pt)
  #text(size: 15pt, fill: accent)[
    Thank you. We welcome the panel's questions.
  ]
  #v(18pt)
  #text(size: 10pt, fill: muted)[
    Design intent and documentary methods are presented as a proposal; physical availability, safety approval, calibration, and experimental performance remain unverified.
  ]
]
#slide-foot("07")
