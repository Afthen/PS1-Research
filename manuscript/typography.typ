// Shared Typst-native table contract for the manuscript and source-derived coursework.
// All manuscript data tables use this component so rule placement and cell geometry
// cannot drift between individual tables.

#let measured-table(
  column-count: 3,
  column-widths: auto,
  stroke: none,
  column-gutter: 1em,
  row-gutter: 0.5em,
  inset: (x: 0pt, y: 0pt),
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
  let header-cells = header-cells.map(cell => table.cell(inset: (top: 0.5em, bottom: 0.5em))[#v(0.15em) #cell])
  let first-data-row = data.slice(0, column-count).map(cell => table.cell(inset: (top: 0.65em, bottom: 0.25em))[#cell])
  let middle-data = if data.len() > 2 * column-count {
    data.slice(column-count, data.len() - column-count)
  } else {
    ()
  }
  let last-data-row = if data.len() > column-count {
    data.slice(data.len() - column-count).map(cell => table.cell(inset: (bottom: 0.25em))[#cell])
  } else {
    ()
  }

  set par(justify: false, leading: 0.5em, spacing: 0.5em, first-line-indent: 0pt)

  // The source font's narrowest lowercase-l / capital-I stem is measured by the
  // build script. Typst scales that measured ratio by the active font's cap height.
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))

  table(
    columns: if column-widths == auto { column-count } else { column-widths },
    stroke: stroke,
    column-gutter: column-gutter,
    row-gutter: row-gutter,
    inset: inset,
    align: align,
    // Auto-positioned strokes are anchored to the adjacent table rows. No
    // absolute row index or page coordinate is used.
    table.hline(stroke: rule-stroke),
    table.header(repeat: false, ..header-cells),
    table.hline(position: bottom, stroke: rule-stroke),
    ..first-data-row,
    ..middle-data,
    ..last-data-row,
    table.hline(position: bottom, stroke: rule-stroke),
  )
}
