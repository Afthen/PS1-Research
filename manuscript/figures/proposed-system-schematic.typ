// Native Typst source for Figure 1.
// All labels, boundaries, process links, measurement planes, and equations are
// composed as Typst content; no external SVG or raster diagram is required.
//
// Border weight and text clearance derive from the active typeface's measured
// narrow l/I stem and the actual cap height of each panel's heading size.

#let stage-title-size = 11pt
#let stage-detail-size = 9pt
#let panel-title-size = 10pt
#let panel-detail-size = 9pt
#let footnote-size = 8pt

#let stage = (number, title, detail, compact: false) => context {
  let cap-height = measure({ set text(size: 10pt, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let stroke-width = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let safe-inset = (font-size) => measure({
    set text(size: font-size, top-edge: "bounds", bottom-edge: "bounds")
    [M]
  }).height + stroke-width
  block(
    width: 100%,
    inset: (
      x: 7pt,
      top: safe-inset(stage-title-size),
      bottom: safe-inset(stage-detail-size),
    ),
    stroke: stroke-width,
  )[
    #v(if compact { 1pt } else { 3pt })
    #align(center)[
      #set text(size: stage-title-size, weight: "bold")
      #number#text()[.] #h(0.25em)#title
      #v(if compact { 2pt } else { 5pt })
      #set text(size: stage-detail-size, weight: "regular")
      #detail
    ]
    #v(5pt)
  ]
}

#let flow-arrow = align(center)[#text(size: stage-title-size)[↓]]

#let plane = (title, detail, compact: false) => context {
  let cap-height = measure({ set text(size: 10pt, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let stroke-width = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let safe-inset = (font-size) => measure({
    set text(size: font-size, top-edge: "bounds", bottom-edge: "bounds")
    [M]
  }).height + stroke-width
  block(
    width: 100%,
    inset: (
      x: 6pt,
      top: safe-inset(panel-title-size),
      bottom: safe-inset(panel-detail-size),
    ),
    stroke: stroke-width,
  )[
    #v(5pt)
    #align(center)[
      #set text(size: panel-title-size, weight: "bold")
      #title
    ]
    #v(5pt)
    #set text(size: panel-detail-size, weight: "regular")
    #detail
    #v(if compact { 2pt } else { 5pt })
  ]
}

#let section-title = (label, compact: false) => block(
  width: 100%,
  above: if compact { 2pt } else { 9pt },
  below: if compact { 1pt } else { 7pt },
)[
  #align(center)[#text(size: panel-title-size, weight: "bold")[#label]]
]

#let proposed-system-schematic = (compact: false) => context {
  let cap-height = measure({ set text(size: 10pt, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let stroke-width = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let safe-inset = (font-size) => measure({
    set text(size: font-size, top-edge: "bounds", bottom-edge: "bounds")
    [M]
  }).height + stroke-width

  set text(font: "Arial", size: panel-detail-size, lang: "en")
  set par(justify: false, leading: 14pt, spacing: 0pt, first-line-indent: 0pt)

  block(
    width: 100%,
    inset: (x: 8pt, top: safe-inset(panel-title-size), bottom: safe-inset(footnote-size)),
    stroke: stroke-width,
  )[
    #v(if compact { 2pt } else { 8pt })
    #text(size: panel-title-size, weight: "bold")[DECLARED SYSTEM BOUNDARY]
    #v(if compact { 6pt } else { 16pt })
    #align(center)[#text(size: stage-title-size, weight: "bold")[PROPOSED PROCESS SEQUENCE]]
    #v(if compact { 6pt } else { 16pt })

    #grid(
      columns: 1,
      gutter: 3pt,
      stage(1, [WCO conditioning], [One traceable batch; characterize, dewater, homogenize, and store], compact: compact),
      flow-arrow,
      stage(2, [Preheat and fuel delivery], [Condition to each test temperature; pump, meter, and verify WCO mass flow], compact: compact),
      flow-arrow,
      stage(3, [Burner and atomizer], [Atomize WCO with controlled combustion air; monitor flame and fuel stability], compact: compact),
      flow-arrow,
      stage(4, [Boiler / steam generator], [Feedwater enters; steam state and flow are measured; flue gas exits], compact: compact),
      flow-arrow,
      stage(5, [Steam expander], [Candidate equipment only; verify inlet state and exhaust conditions], compact: compact),
      flow-arrow,
      stage(6, [Brake / dynamometer], [Apply load; measure shaft torque and rotational speed directly], compact: compact),
    )

    #section-title([PROCESS AND SUPPORTING STREAMS], compact: compact)
    #grid(
      columns: (1fr, 1fr),
      gutter: 5pt,
      plane([COMBUSTION / FLUE GAS], [Combustion air → burner; flue gas and transferred heat → exhaust path], compact: compact),
      plane([WATER / STEAM / SHAFT], [Feedwater → boiler; steam → expander; mechanical shaft → brake], compact: compact),
    )

    #section-title([MEASUREMENT PLANES], compact: compact)
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 5pt,
      plane([FUEL PLANE], [Immediately upstream of atomizer: WCO temperature and mass flow], compact: compact),
      plane([STEAM PLANES], [Boiler outlet and expander inlet: mass flow, pressure, temperature, and quality if wet], compact: compact),
      plane([SHAFT PLANE], [Synchronized torque and speed measurement; #align(center)[$P_b = tau omega$]], compact: compact),
    )

    #section-title([SYNCHRONIZED MEASUREMENT AND RAW-DATA RECORD], compact: compact)
    #block(
      width: 100%,
      inset: (x: 7pt, top: safe-inset(panel-detail-size), bottom: safe-inset(panel-detail-size)),
      stroke: stroke-width,
    )[
      #align(center)[
        $T_"in"$ · WCO mass flow · steam flow/state · torque · speed · $P_"aux"$ · exhaust temperature
      ]
    ]

    #v(if compact { 2pt } else { 7pt })
    #block(
      width: 100%,
      inset: (x: 7pt, top: safe-inset(panel-title-size), bottom: safe-inset(panel-detail-size)),
      stroke: stroke-width,
    )[
      #text(size: panel-title-size, weight: "bold")[SYSTEM-INPUT-TO-SHAFT ENERGY BOUNDARY]
      #v(5pt)
      Inputs: WCO chemical-energy rate; auxiliary real electrical power ($P_"aux"$).
      #linebreak()
      Optional external thermal input, if measured ($Q_"ext"$).
      #v(if compact { 4pt } else { 5pt })
      Output: directly measured net shaft power ($P_b$); count each input once.
    ]

    #v(2pt)
    #align(center)[#text(size: footnote-size)[Concept only; not to scale; candidate equipment and operating limits remain subject to verification and qualified review.]]
    #v(0pt)
  ]
}
