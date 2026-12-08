// Native Typst source for Figure 1.
// All labels, boundaries, process links, measurement planes, and equations are
// composed as Typst content; no external SVG or raster diagram is required.

#let stage = (number, title, detail) => box(
  width: 100%,
  inset: (x: 7pt, y: 5pt),
  stroke: 0.8pt,
)[
  #align(center)[
    #set text(size: 11pt, weight: "bold")
    #number #text()[.] #title
    #v(5pt)
    #set text(size: 9pt, weight: "regular")
    #detail
  ]
]

#let flow-arrow = align(center)[#text(size: 15pt)[↓]]

#let plane = (title, detail) => box(
  width: 100%,
  inset: (x: 6pt, y: 6pt),
  stroke: 0.8pt,
)[
  #align(center)[
    #set text(size: 10pt, weight: "bold")
    #title
  ]
  #v(5pt)
  #set text(size: 9pt, weight: "regular")
  #detail
]

#let section-title = label => box(
  width: 100%,
  height: 28pt,
  inset: 0pt,
)[
  #align(center)[#text(size: 10pt, weight: "bold")[#label]]
]

#let proposed-system-schematic = {
  set text(font: "Arial", size: 9pt, lang: "en")
  set par(justify: false, leading: 14pt, spacing: 0pt, first-line-indent: 0pt)

  box(width: 100%, inset: 8pt, stroke: 1pt)[
    #text(size: 10pt, weight: "bold")[DECLARED SYSTEM BOUNDARY]
    #v(16pt)
    #align(center)[#text(size: 11pt, weight: "bold")[PROPOSED PROCESS SEQUENCE]]
    #v(16pt)

    #grid(
      columns: 1,
      gutter: 2pt,
      stage(1, [WCO conditioning], [One traceable batch; characterize, dewater, homogenize, and store]),
      flow-arrow,
      stage(2, [Preheat and fuel delivery], [Condition to each test temperature; pump, meter, and verify WCO mass flow]),
      flow-arrow,
      stage(3, [Burner and atomizer], [Atomize WCO with controlled combustion air; monitor flame and fuel stability]),
      flow-arrow,
      stage(4, [Boiler / steam generator], [Feedwater enters; steam state and flow are measured; flue gas exits]),
      flow-arrow,
      stage(5, [Steam expander], [Candidate equipment only; verify inlet state and exhaust conditions]),
      flow-arrow,
      stage(6, [Brake / dynamometer], [Apply load; measure shaft torque and rotational speed directly]),
    )

    section-title([PROCESS AND SUPPORTING STREAMS])
    #grid(
      columns: (1fr, 1fr),
      gutter: 5pt,
      plane([COMBUSTION / FLUE GAS], [Combustion air → burner; flue gas and transferred heat → exhaust path]),
      plane([WATER / STEAM / SHAFT], [Feedwater → boiler; steam → expander; mechanical shaft → brake]),
    )

    section-title([MEASUREMENT PLANES])
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 5pt,
      plane([FUEL PLANE], [Immediately upstream of atomizer: WCO temperature and mass flow]),
      plane([STEAM PLANES], [Boiler outlet and expander inlet: mass flow, pressure, temperature, and quality if wet]),
      plane([SHAFT PLANE], [Synchronized torque and speed measurement; #align(center)[$P_b = tau omega$]]),
    )

    section-title([SYNCHRONIZED MEASUREMENT AND RAW-DATA RECORD])
    #box(width: 100%, inset: 7pt, stroke: 0.8pt)[
      #align(center)[#text(size: 10pt, weight: "bold")[SYNCHRONIZED MEASUREMENT AND RAW-DATA RECORD]]
      #v(3pt)
      #align(center)[
        $T_"in"$ · WCO mass flow · steam flow/state · torque · speed · $P_"aux"$ · exhaust temperature
      ]
    ]

    #v(7pt)
    #box(width: 100%, inset: 7pt, stroke: 0.8pt)[
      #text(size: 10pt, weight: "bold")[SYSTEM-INPUT-TO-SHAFT ENERGY BOUNDARY]
      #parbreak()
      Inputs: fuel chemical-energy rate + auxiliary real electrical power ($P_"aux"$)
      #linebreak()
      and optional measured external thermal input ($Q_"ext"$).
      #parbreak()
      Output: directly measured net shaft power ($P_b$); count each input once.
    ]

    #v(4pt)
    #align(center)[#text(size: 8pt)[Concept only; not to scale; candidate equipment and operating limits remain subject to verification and qualified review.]]
  ]
}
