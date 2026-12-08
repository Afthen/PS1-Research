// Shared Typst-native table contract for the manuscript and source-derived coursework.
// All manuscript data tables use this component so rule placement and cell geometry
// cannot drift between individual tables.
//
// The supplied header is emitted as an ordinary first row, not Typst's repeating
// table.header element. Rules are attached to semantic row boundaries: top of row
// zero, bottom of row zero, and bottom of the computed final row. No page-space
// coordinates or page-specific offsets are used.

#let table-default-column-gutter = 1em
#let table-default-row-gutter = 0.5em
#let table-header-vertical-inset = 0.5em
#let table-data-vertical-inset = 0.25em
#let table-paragraph-leading = 0.5em
#let table-paragraph-spacing = 0.5em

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

  let row-count = calc.floor(data.len() / column-count) + 1
  let header-row-index = 0
  let final-row-index = row-count - 1
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let horizontal-inset = column-gutter / 2

  let header-row = header-cells.map(cell => table.cell(
    inset: (x: horizontal-inset, top: table-header-vertical-inset, bottom: table-header-vertical-inset),
  )[#text(weight: "bold")[#cell]])
  let data-cells = data.map(cell => table.cell(
    inset: (x: horizontal-inset, y: table-data-vertical-inset),
  )[#cell])

  set par(
    justify: false,
    leading: table-paragraph-leading,
    spacing: table-paragraph-spacing,
    first-line-indent: 0pt,
  )

  table(
    columns: if column-widths == auto { column-count } else { column-widths },
    stroke: none,
    column-gutter: 0pt,
    row-gutter: row-gutter,
    inset: 0pt,
    align: align,
    table.hline(y: header-row-index, position: top, stroke: rule-stroke),
    ..header-row,
    table.hline(y: header-row-index, position: bottom, stroke: rule-stroke),
    ..data-cells,
    table.hline(y: final-row-index, position: bottom, stroke: rule-stroke),
  )
}
