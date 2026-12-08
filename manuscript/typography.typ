// Shared Typst-native table contract for the manuscript and source-derived coursework.
// All manuscript data tables use this component so rule placement and cell geometry
// cannot drift between individual tables.
//
// Three rules are generated as cell-edge strokes: the header's top and bottom
// edges, and the final data row's bottom edge. Column spacing is cell inset,
// keeping each horizontal rule continuous across the full table width.

#let table-default-column-gutter = 1em
#let table-default-row-gutter = 0.5em
#let table-cell-inset = 0.25em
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
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  let row-stroke = (x, y) => (
    top: if y == 0 { rule-stroke } else { none },
    bottom: if y == 0 or y == row-count - 1 { rule-stroke } else { none },
  )
  let horizontal-inset = column-gutter / 2

  set par(
    justify: false,
    leading: table-paragraph-leading,
    spacing: table-paragraph-spacing,
    first-line-indent: 0pt,
  )

  table(
    columns: if column-widths == auto { column-count } else { column-widths },
    stroke: row-stroke,
    column-gutter: 0pt,
    row-gutter: row-gutter,
    inset: (x: horizontal-inset, y: table-cell-inset),
    align: align,
    table.header(repeat: false, ..header-cells),
    ..data,
  )
}
