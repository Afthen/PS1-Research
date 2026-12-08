// Deliberately invalid regression fixture: reproduces the former independently
// positioned rule inside the table header. The PDF checker must reject it.
#set page(width: 210mm, height: 100mm, margin: 15mm)
#set text(font: "Arial", size: 12pt)
#set par(justify: false, leading: 0.5em, spacing: 0.5em, first-line-indent: 0pt)

#block(width: 100%)[
#table(
  columns: 1,
  column-gutter: 0pt,
  row-gutter: 0.5em,
  stroke: none,
  table.hline(stroke: 1pt),
  table.header(
    repeat: false,
    table.cell(inset: 0pt)[*BAD-HEADER-OVERLAP*],
    table.hline(y: 0, position: bottom, stroke: 1pt),
  ),
  table.cell(inset: 0pt)[A body row that follows the deliberately malformed header rule.],
)
]
