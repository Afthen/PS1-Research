// Native Typst source for Figure 1.
// All labels, boundaries, process links, measurement planes, and equations are
// composed as Typst content; no external SVG or raster diagram is required.
//
// Border weight and text clearance derive from the active typeface's measured
// narrow l/I stem and the actual cap height of each panel's heading size.
#import "/manuscript/typography.typ": zero-spacing, no-first-line-indent

#let stage-title-size = 11pt
#let stage-detail-size = 9pt
#let panel-title-size = 10pt
#let panel-detail-size = 9pt
#let footnote-size = 8pt

#let stage-horizontal-inset = 7pt
#let stage-top-gap = compact => if compact { 1pt } else { 3pt }
#let stage-title-gap = compact => if compact { 2pt } else { 5pt }
#let stage-bottom-gap = 5pt
#let stage-top-inset = compact => if compact { 9pt } else { 12pt }
#let stage-cell-inset = compact => if compact { 3pt } else { 6pt }
#let stage-number-gap = 0.25em
#let stage-sequence-gap = 0pt
#let flow-arrow-size = 6pt
#let flow-arrow-height = 10pt
#let flow-arrow-optical-offset = -1.8pt

#let plane-horizontal-inset = 6pt
#let plane-top-gap = compact => if compact { 3pt } else { 6pt }
#let plane-title-gap = 5pt
#let plane-bottom-gap = compact => if compact { 2pt } else { 4pt }
#let plane-grid-gap = 3pt
#let plane-top-inset = compact => if compact { 6pt } else { 7pt }
#let plane-cell-inset = compact => if compact { 3pt } else { 7pt }

#let section-title-above = compact => if compact { 13pt } else { 6pt }

#let boundary-horizontal-inset = 8pt
#let boundary-top-gap = compact => if compact { 6pt } else { 8pt }
#let boundary-cell-inset = compact => if compact { 6pt } else { 6pt }
#let figure-leading = 11pt
#let boundary-section-gap = compact => if compact { 13pt } else { 5pt }

#let measurement-horizontal-inset = 7pt
#let measurement-vertical-inset = compact => if compact { 3pt } else { 5pt }
#let energy-horizontal-inset = 7pt
#let energy-bottom-inset = compact => if compact { 4pt } else { 5pt }
#let energy-title-gap = 5pt
#let energy-detail-gap = compact => if compact { 4pt } else { 5pt }
#let footnote-gap = 13pt
#let landscape-arrow-track = 8pt
#let landscape-grid-gutter = 2pt

#let stage = (number, title, detail, compact: false) => context {
  let cap-height = measure({ set text(size: stage-title-size, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let stroke-width = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  block(
    width: 100%,
    inset: (x: stage-horizontal-inset, top: stage-top-inset(compact), bottom: stage-cell-inset(compact)),
    stroke: stroke-width,
  )[
    #v(stage-top-gap(compact))
    #block(width: 100%)[
      #align(center)[
        #set text(size: stage-title-size, weight: "bold")
        #number#text()[.] #h(stage-number-gap)#title
      ]
    ]
    #v(stage-title-gap(compact))
    #block(width: 100%)[
      #align(center)[
        #set text(size: stage-detail-size, weight: "regular")
        #detail
      ]
    ]
    #v(stage-bottom-gap)
  ]
}

#let flow-arrow = block(width: 100%, height: flow-arrow-height)[
  #set par(leading: zero-spacing, spacing: zero-spacing)
  #move(dy: -flow-arrow-optical-offset)[#align(center + horizon)[#text(size: flow-arrow-size, top-edge: "bounds", bottom-edge: "bounds")[↓]]]
]

#let plane = (title, detail, compact: false) => context {
  let cap-height = measure({ set text(size: panel-title-size, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let stroke-width = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  block(
    width: 100%,
    inset: (x: plane-horizontal-inset, top: plane-top-inset(compact), bottom: plane-cell-inset(compact)),
    stroke: stroke-width,
  )[
    #v(plane-top-gap(compact))
    #block(width: 100%)[
      #align(center)[
        #set text(size: panel-title-size, weight: "bold")
        #title
      ]
    ]
    #v(plane-title-gap)
    #block(width: 100%)[
      #set text(size: panel-detail-size, weight: "regular")
      #detail
    ]
    #v(plane-bottom-gap(compact))
  ]
}

#let section-title = (label, compact: false) => block(
  width: 100%,
  above: section-title-above(compact),
  below: zero-spacing,
)[
  #align(center)[#text(size: panel-title-size, weight: "bold")[#label]]
]

#let proposed-system-schematic = (compact: false, landscape: false) => context {
  let cap-height = measure({ set text(size: panel-title-size, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let stroke-width = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let boundary-title-gap = measure({ set text(size: panel-title-size, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height + measure({ set text(size: stage-title-size, top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  // Measure the bold title glyph envelope, not the regular body face, and
  // reserve three rule widths so the panel's top stroke cannot cross the title.
  let safe-inset = (font-size) => measure({
    set text(size: font-size, weight: "bold", top-edge: "bounds", bottom-edge: "bounds")
    [M]
  }).height + 3 * stroke-width
  // Reserve a full measured line box plus rule-derived clearance between a
  // section heading and the next row; font-size alone is not a safe gap.
  let section-heading-clearance = measure({
    set text(size: panel-title-size, top-edge: "ascender", bottom-edge: "descender")
    [M]
  }).height + 2 * stroke-width

  set text(font: "Arial", size: panel-detail-size, lang: "en")
  set par(justify: false, leading: figure-leading, spacing: zero-spacing, first-line-indent: no-first-line-indent)

  block(
    width: 100%,
    inset: (x: boundary-horizontal-inset, y: boundary-cell-inset(compact)),
    stroke: stroke-width,
  )[
    #v(boundary-top-gap(compact))
    #block(width: 100%)[
      #text(size: panel-title-size, weight: "bold")[DECLARED SYSTEM BOUNDARY]
    ]
    #v(boundary-title-gap)
    #block(width: 100%)[
      #align(center)[#text(size: stage-title-size, weight: "bold")[PROPOSED PROCESS SEQUENCE]]
    ]
    #v(boundary-title-gap)

    #if landscape [
      #grid(
        columns: (1fr, landscape-arrow-track, 1fr, landscape-arrow-track, 1fr, landscape-arrow-track, 1fr, landscape-arrow-track, 1fr, landscape-arrow-track, 1fr),
        gutter: landscape-grid-gutter,
        stage(1, [WCO conditioning], [Characterize, dewater, homogenize, and store one traceable batch], compact: true),
        align(center + horizon)[→],
        stage(2, [Preheat and delivery], [Set treatment temperature; meter and verify WCO mass flow], compact: true),
        align(center + horizon)[→],
        stage(3, [Burner and atomizer], [Atomize WCO with controlled combustion air], compact: true),
        align(center + horizon)[→],
        stage(4, [Boiler / steam generator], [Transfer heat to feedwater; measure steam state and flow], compact: true),
        align(center + horizon)[→],
        stage(5, [Steam expander], [Candidate equipment; verify inlet and exhaust conditions], compact: true),
        align(center + horizon)[→],
        stage(6, [Brake / dynamometer], [Apply load; measure shaft torque and rotational speed], compact: true),
      )
    ] else [
      #stack(
        dir: ttb,
        spacing: stage-sequence-gap,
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
    ]

    #if landscape [
      #v(section-heading-clearance, weak: false)
      #grid(
        columns: (1fr, 1fr),
        gutter: plane-grid-gap,
        stack(
          dir: ttb,
          spacing: section-heading-clearance,
          section-title([PROCESS AND SUPPORTING STREAMS], compact: true),
          grid(
            columns: (1fr, 1fr),
            gutter: plane-grid-gap,
            plane([COMBUSTION / FLUE GAS], [Combustion air → burner; flue gas and transferred heat → exhaust path], compact: true),
            plane([WATER / STEAM / SHAFT], [Feedwater → boiler; steam → expander; mechanical shaft → brake], compact: true),
          ),
        ),
        stack(
          dir: ttb,
          spacing: section-heading-clearance,
          section-title([MEASUREMENT PLANES], compact: true),
          grid(
            columns: (1fr, 1fr, 1fr),
            gutter: plane-grid-gap,
            plane([FUEL PLANE], [Immediately upstream of atomizer: WCO temperature and mass flow], compact: true),
            plane([STEAM PLANES], [Boiler outlet and expander inlet: mass flow, pressure, temperature, and quality if wet], compact: true),
            plane([SHAFT PLANE], [Synchronized torque and speed measurement; #align(center)[$P_b = tau omega$]], compact: true),
          ),
        ),
      )
    ] else [
      #section-title([PROCESS AND SUPPORTING STREAMS], compact: compact)
      #v(section-heading-clearance, weak: false)
      #grid(
        columns: (1fr, 1fr),
        gutter: plane-grid-gap,
        plane([COMBUSTION / FLUE GAS], [Combustion air → burner; flue gas and transferred heat → exhaust path], compact: compact),
        plane([WATER / STEAM / SHAFT], [Feedwater → boiler; steam → expander; mechanical shaft → brake], compact: compact),
      )

      #section-title([MEASUREMENT PLANES], compact: compact)
      #v(section-heading-clearance, weak: false)
      #grid(
        columns: (1fr, 1fr, 1fr),
        gutter: plane-grid-gap,
        plane([FUEL PLANE], [Immediately upstream of atomizer: WCO temperature and mass flow], compact: compact),
        plane([STEAM PLANES], [Boiler outlet and expander inlet: mass flow, pressure, temperature, and quality if wet], compact: compact),
        plane([SHAFT PLANE], [Synchronized torque and speed measurement; #align(center)[$P_b = tau omega$]], compact: compact),
      )
    ]

    #section-title([SYNCHRONIZED MEASUREMENT AND RAW-DATA RECORD], compact: compact)
    #v(section-heading-clearance, weak: false)
    #block(
      width: 100%,
      inset: (x: measurement-horizontal-inset, y: measurement-vertical-inset(compact)),
      stroke: stroke-width,
    )[
      #align(center)[
        $T_"in"$ · WCO mass flow · steam flow/state · torque · speed · $P_"aux"$ · exhaust temperature
      ]
    ]

    #v(boundary-section-gap(compact))
    #block(
      width: 100%,
      inset: (x: energy-horizontal-inset, top: safe-inset(panel-title-size), bottom: energy-bottom-inset(compact)),
      stroke: stroke-width,
    )[
      #block(width: 100%)[
        #text(size: panel-title-size, weight: "bold")[SYSTEM-INPUT-TO-SHAFT ENERGY BOUNDARY]
      ]
      #v(energy-title-gap)
      #block(width: 100%)[
        Inputs: WCO chemical-energy rate; auxiliary real electrical power ($P_"aux"$).
        #linebreak()
        Optional external thermal input, if measured ($Q_"ext"$).
        #v(energy-detail-gap(compact))
        Output: directly measured net shaft power ($P_b$); count each input once.
      ]
    ]

    #v(footnote-gap)
    #align(center)[#text(size: footnote-size)[Concept only; not to scale; candidate equipment and operating limits remain subject to verification and qualified review.]]
  ]
}

// Layout invariants:
// - Stage and plane titles clear their panel strokes through explicit top insets.
// - Section-heading components reserve a strong, measured below-space from the
//   same glyph envelope and two rule widths; weak/collapsible spacing is forbidden.
// - Fixed-height arrow rows and one shared optical offset keep each connector
//   clear of both adjacent stage borders.
// - The energy-boundary inset measures the bold title face and reserves three
//   rule widths; regular-body metrics are not a safe substitute for bold glyphs.
