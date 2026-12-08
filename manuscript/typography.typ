// Shared Typst-native table contract for the manuscript and source-derived coursework.
// All manuscript data tables use this component so rule placement and cell geometry
// cannot drift between individual tables.
//
// Horizontal rules are cell-edge strokes selected from semantic row indices. There
// are no independently positioned hline elements and no absolute page coordinates.
// The inter-column spacing is cell inset, not a table gutter, so continuous rules
// remain continuous across column boundaries.

#let measured-table(
  column-count: 3,
  column-widths: auto,
  column-gutter: 1em,
  row-gutter: 0.5em,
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
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let row-stroke = (x, y) => (
    top: if y == 0 { rule-stroke } else { none },
    bottom: if y == 0 or y == row-count - 1 { rule-stroke } else { none },
  )
  let horizontal-inset = column-gutter / 2

  let header-cells = header-cells.map(cell => table.cell(
    inset: (x: horizontal-inset),
  )[#v(0.5em) #cell #v(0.5em)])
  let first-data-row = data.slice(0, column-count).map(cell => table.cell(
    inset: (x: horizontal-inset),
  )[#v(0.65em) #cell #v(0.25em)])
  let middle-data = if data.len() > 2 * column-count {
    data.slice(column-count, data.len() - column-count).map(cell => table.cell(
      inset: (x: horizontal-inset),
    )[#v(0.25em) #cell #v(0.25em)])
  } else {
    ()
  }
  let last-data-row = if data.len() > column-count {
    data.slice(data.len() - column-count).map(cell => table.cell(
      inset: (x: horizontal-inset),
    )[#v(0.25em) #cell #v(0.25em)])
  } else {
    ()
  }

  set par(justify: false, leading: 0.5em, spacing: 0.5em, first-line-indent: 0pt)

  table(
    columns: if column-widths == auto { column-count } else { column-widths },
    stroke: row-stroke,
    column-gutter: 0pt,
    row-gutter: row-gutter,
    inset: (x: 0pt, y: 0pt),
    align: align,
    table.header(repeat: false, ..header-cells),
    ..first-data-row,
    ..middle-data,
    ..last-data-row,
  )
}
