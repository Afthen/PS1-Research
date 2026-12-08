// Adversarial fixture for the shared table contract.
// It deliberately spans pages: the header must appear once, and the table
// must have exactly three rules total (top, below header, final bottom).
#import "/manuscript/typography.typ": measured-table

#set page(width: 210mm, height: 180mm, margin: 12mm)
#set text(font: "Arial", size: 12pt)
#set par(justify: false, leading: 0.5em, spacing: 0.5em, first-line-indent: 0pt)
#show figure.where(kind: table): set block(breakable: true)

#let data-cells = range(0, 30).map(i => (
  [#text("ROW-" + str(i + 1))],
  [#lorem(28)],
)).flatten()

#figure(
  measured-table(
    column-count: 2,
    column-widths: (1fr, 3fr),
    table.header([*HEADER-A-UNIQUE*], [*HEADER-B-UNIQUE*]),
    ..data-cells,
  ),
  kind: table,
  caption: [Multi-page table-rule and non-repeating-header regression fixture.],
)
