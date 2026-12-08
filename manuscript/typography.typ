// Shared Typst-native table contract for the manuscript and source-derived coursework.
#let page-margin = 20mm
#let zero-spacing = 0pt
#let zero-gutter = 0pt
#let zero-inset = 0pt
// Unit conversion for measured PDF point offsets.
#let point-unit = 1pt
#let body-text-size = 12pt
#let body-leading = 0.5em
#let body-paragraph-spacing = 0.5em
#let body-first-line-indent = 2em
#let heading-paragraph-indent = 0pt
#let no-first-line-indent = 0pt
#let heading-block-above = 2em
#let heading-block-below = 0.5em
#let chapter-heading-block-below = 1em
#let table-figure-above = 1.5em
#let figure-caption-below = 1em
#let post-table-gap = 2em
#let list-indent = 2em
#let list-body-indent = 0.5em
#let cover-top-space = 18mm
#let cover-masthead-font-size = 10pt
#let cover-masthead-line-height = 14pt
#let cover-masthead-stack-spacing = 0pt
#let cover-title-paragraph-spacing = 0pt
#let cover-logo-column-gutter = 0.6em
#let cover-title-gap = 25mm
#let cover-title-leading = 16pt
#let cover-subtitle-gap = 12mm
#let cover-submission-gap = 16mm
#let cover-label-gap = 2mm
#let cover-author-gap = 8mm
#let cover-author-column-gutter = 0.5em
#let cover-author-row-gutter = 2pt
#let cover-author-cell-inset = 0.25em
#let acknowledgment-heading-gap = 8pt
#let references-heading-gap = 8pt
#let outline-text-size = 10pt
#let outline-indent = 1em
#let definition-table-row-gutter = 0.25em
#let definition-table-gap = 0.35em
#let section-table-gap = 0.5em
#let reference-leading = 0.5em
#let reference-paragraph-spacing = 0.5em
#let reference-hanging-indent = 2em
#let coursework-title-gap = 12pt
#let coursework-section-gap = 14pt
#let coursework-member-gap = 10pt
#let coursework-activity-title-gap = 12pt
#let coursework-project-title-gap = 14pt
#let coursework-leader-gap = 10pt
#let coursework-page-margin = 18mm
#let chapter-page-margin = 20mm
#let section-page-margin = 15mm
#let coursework-font-size = 12pt
#let coursework-answer-gap = 8pt
#let coursework-gantt-bar-height = 7pt
#let coursework-gantt-bar-radius = 2pt
#let coursework-leading = 0.12em
#let coursework-spacing = 0.45em
#let coursework-first-line-indent = 1em
#let coursework-table-column-gutter = 1em
#let coursework-table-row-gutter = 1em
#let coursework-table-cell-inset-x = 2pt
#let coursework-table-cell-inset-y = 1pt
#let coursework-list-indent = 1.2em
#let coursework-list-body-indent = 0.45em
#let chapter-leading = 0.35em
#let chapter-spacing = 0.65em
#let section-leading = 0.1em
#let section-spacing = 0.35em
#let chapter-first-line-indent = 1.15em
#let schedule-bar-height = 7pt
#let schedule-bar-radius = 2pt
#let gantt-margin-x = 13mm
#let gantt-margin-y = 12mm
#let gantt-leading = 0.18em
#let gantt-paragraph-spacing = 0.4em
#let gantt-title-gap = 3pt
#let gantt-table-gap = 10pt
#let gantt-column-gutter = 0.6em
#let gantt-row-gutter = 0.9em
#let gantt-cell-inset-x = 3pt
#let gantt-cell-inset-y = 5pt
#let gantt-header-top-inset = 1em
#let no-table-cell-inset = 0pt


#let institutional-masthead() = context {
  set smartquote(enabled: false)
  let masthead-line = body => box(
    width: 100%,
    height: cover-masthead-line-height,
  )[#align(horizon + center)[#body]]
  let school-masthead = stack(
    dir: ttb,
    spacing: cover-masthead-stack-spacing,
    masthead-line([#text(size: cover-masthead-font-size, weight: "bold")[REPUBLIC OF THE PHILIPPINES]]),
    masthead-line([#text(size: cover-masthead-font-size, weight: "bold")[EULOGIO "AMANG" RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY]]),
    masthead-line([#text(size: cover-masthead-font-size, weight: "bold")[Nagtahan, Sampaloc, Manila 1008]]),
    masthead-line([#text(size: cover-masthead-font-size, weight: "bold")[COLLEGE OF ENGINEERING]]),
  )
  let masthead-height = measure(school-masthead).height
  let earist-logo-optical-offset = float(sys.inputs.at("earist-logo-optical-offset-pt")) * point-unit
  let psme-logo-optical-offset = float(sys.inputs.at("psme-logo-optical-offset-pt")) * point-unit
  let earist-logo = image("../logos/earist.png", width: masthead-height, height: masthead-height, fit: "contain")
  let psme-logo = image("../logos/psme.jpg", width: masthead-height, height: masthead-height, fit: "contain")
  assert(measure(earist-logo).height == masthead-height, message: "EARIST logo height must match the measured masthead height.")
  assert(measure(psme-logo).height == masthead-height, message: "PSME logo height must match the measured masthead height.")
  align(center)[
    #block(width: 100% - 2 * page-margin)[
      #grid(
        columns: (1fr, auto, 1fr),
        gutter: cover-logo-column-gutter,
        align: horizon + center,
        [#align(right)[#move(dy: -earist-logo-optical-offset)[#earist-logo]]],
        [#school-masthead],
        [#align(left)[#move(dy: -psme-logo-optical-offset)[#psme-logo]]],
      )
    ]
  ]
}

// The table is composed from a non-breakable heading/first-row block, a breakable
// data-only table, and a final rule after that table. The header is never repeated.
// This makes the three rules one-time page-flow elements rather than per-fragment
// table strokes: top, below header, and final bottom.

#let table-default-column-gutter = 1em
#let table-default-row-gutter = 0.5em
#let table-data-vertical-inset = 0.25em
#let table-paragraph-leading = 0.5em
#let table-paragraph-spacing = 0.5em
#let table-header-clearance-in-cap-heights = 2

#let measured-table(
  column-count: 3,
  column-widths: auto,
  column-gutter: table-default-column-gutter,
  row-gutter: table-default-row-gutter,
  align: left,
  ..cells,
) = context {
  assert(column-count == 2 or column-count == 3, message: "Measured table supports two or three columns.")
  let positional = cells.pos()
  assert(positional.len() > 1, message: "Measured table requires a header and at least one data row.")
  let header = positional.at(0)
  let data = positional.slice(1)
  assert(calc.rem(data.len(), column-count) == 0, message: "Measured table data cells must form complete rows.")
  let header-cells = if header.has("children") { header.children } else { () }
  assert(header-cells.len() == column-count, message: "Measured table header must contain one cell per column.")
  assert(data.len() >= column-count, message: "Measured table requires at least one complete data row.")

  let columns = if column-widths == auto {
    if column-count == 2 { (1fr, 1fr) } else { (1fr, 1fr, 1fr) }
  } else {
    column-widths
  }
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let header-vertical-inset = cap-height * table-header-clearance-in-cap-heights
  let horizontal-inset = column-gutter / 2
  let header-row = header-cells.map(cell => table.cell(
    inset: (x: horizontal-inset, top: header-vertical-inset, bottom: header-vertical-inset),
  )[#text(weight: "bold")[#cell]])
  let first-data-row = data.slice(0, column-count).map(cell => table.cell(
    inset: (x: horizontal-inset, y: table-data-vertical-inset),
  )[#cell])
  let remaining-data = data.slice(column-count).map(cell => table.cell(
    inset: (x: horizontal-inset, y: table-data-vertical-inset),
  )[#cell])
  // Keep the final data row and bottom rule in one unbreakable fragment. Without
  // this boundary, a short table can leave its final rule/caption stranded alone
  // at the top of the following page even though its last data row fit above.
  let has-continuation = remaining-data.len() > 0
  let earlier-continuation-data = if has-continuation {
    remaining-data.slice(0, calc.max(0, remaining-data.len() - column-count))
  } else {
    ()
  }
  let final-data-row = if has-continuation {
    remaining-data.slice(remaining-data.len() - column-count)
  } else {
    ()
  }

  set par(
    justify: false,
    leading: table-paragraph-leading,
    spacing: table-paragraph-spacing,
    first-line-indent: no-first-line-indent,
  )

  let header-block = block(width: 100%, breakable: false)[
    #line(length: 100%, stroke: rule-stroke)
    #table(
      columns: columns,
      stroke: none,
      column-gutter: zero-gutter,
      row-gutter: zero-gutter,
      inset: zero-inset,
      align: align,
      ..header-row,
    )
    #line(length: 100%, stroke: rule-stroke)
    #v(row-gutter)
    #table(
      columns: columns,
      stroke: none,
      column-gutter: zero-gutter,
      row-gutter: zero-gutter,
      inset: zero-inset,
      align: align,
      ..first-data-row,
    )
    #if not has-continuation {
      line(length: 100%, stroke: rule-stroke)
    }
  ]
  let continuation-block = if earlier-continuation-data.len() > 0 {
    v(row-gutter) + block(width: 100%, breakable: true)[
      #table(
        columns: columns,
        stroke: none,
        column-gutter: zero-gutter,
        row-gutter: row-gutter,
        inset: zero-inset,
        align: align,
        ..earlier-continuation-data,
      )
    ]
  } else {
    []
  }
  let final-block = if has-continuation {
    v(row-gutter) + block(width: 100%, breakable: false)[
      #table(
        columns: columns,
        stroke: none,
        column-gutter: zero-gutter,
        row-gutter: zero-gutter,
        inset: zero-inset,
        align: align,
        ..final-data-row,
      )
      #line(length: 100%, stroke: rule-stroke)
    ]
  } else {
    []
  }
  header-block + continuation-block + final-block
}

// Shared page-element components are the authoritative layout layer for manuscript composition.

// Chapter leading is calibrated against the rendered text-line glyph bounds.
