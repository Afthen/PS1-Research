// Shared Typst-native table contract for the manuscript and source-derived coursework.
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

  set par(
    justify: false,
    leading: table-paragraph-leading,
    spacing: table-paragraph-spacing,
    first-line-indent: 0pt,
  )

  let header-block = block(width: 100%, breakable: false)[
    #line(length: 100%, stroke: rule-stroke)
    #table(
      columns: columns,
      stroke: none,
      column-gutter: 0pt,
      row-gutter: 0pt,
      inset: 0pt,
      align: align,
      ..header-row,
    )
    #line(length: 100%, stroke: rule-stroke)
    #v(row-gutter)
    #table(
      columns: columns,
      stroke: none,
      column-gutter: 0pt,
      row-gutter: 0pt,
      inset: 0pt,
      align: align,
      ..first-data-row,
    )
  ]
  let continuation-block = if remaining-data.len() > 0 {
    v(row-gutter) + block(width: 100%, breakable: true)[
      #table(
        columns: columns,
        stroke: none,
        column-gutter: 0pt,
        row-gutter: row-gutter,
        inset: 0pt,
        align: align,
        ..remaining-data,
      )
    ]
  } else {
    []
  }
  header-block + continuation-block + line(length: 100%, stroke: rule-stroke)
}
