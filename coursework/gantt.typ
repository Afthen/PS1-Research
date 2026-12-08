// Classroom-facing idealized Gantt chart.
#let gantt-page-margin-x = 13mm
#let gantt-page-margin-y = 12mm
#let gantt-header-footer-font-size = 12pt
#let gantt-body-font-size = 12pt
#let gantt-leading = 0.18em
#let gantt-paragraph-spacing = 0.4em
#let gantt-title-gap = 3pt
#let gantt-major-gap = 10pt
#let gantt-table-column-gutter = 0.6em
#let gantt-table-row-gutter = 0.9em
#let gantt-table-inset-x = 3pt
#let gantt-table-inset-y = 5pt
#let gantt-table-header-inset = 1em

#set page(
  paper: "a4",
  flipped: true,
  margin: (x: gantt-page-margin-x, y: gantt-page-margin-y),
  numbering: "1",
  header: context align(right)[#text(size: gantt-header-footer-font-size, fill: luma(90))[PROJECT STUDY 1 | ACTIVITY 1]],
  footer: context align(center)[#text(size: gantt-body-font-size, fill: luma(90))[Idealized four-week plan · Page #counter(page).display("1")]],
)
#set text(font: "Arial", size: gantt-body-font-size, lang: "en", hyphenate: false)
#set par(justify: false, leading: gantt-leading, spacing: gantt-paragraph-spacing)
#align(center)[
  #text(size: gantt-body-font-size, weight: "bold")[PROJECT STUDY 1 — RESEARCH WORK PLAN]
  #v(gantt-title-gap)
  #text(size: gantt-body-font-size)[Design, fabrication, and experimental evaluation of a waste-cooking-oil-fired steam system]
  #v(gantt-title-gap)
  #text(size: gantt-body-font-size, fill: rgb("#555555"))[Idealized, continuous work plan from initial research planning through proposal defense]
]
#v(gantt-major-gap)
#context {
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  [
    #table(
      columns: (3.1fr, 0.62fr, 0.62fr, 0.62fr, 0.62fr, 2.3fr),
      table.hline(y: 0, position: top, stroke: rule-stroke),
      stroke: none,
      column-gutter: gantt-table-column-gutter,
      row-gutter: gantt-table-row-gutter,
      inset: (x: gantt-table-inset-x, y: gantt-table-inset-y),
      align: left,
      table.cell(inset: (top: gantt-table-header-inset))[*Activity / workstream*],
      table.cell(inset: (top: gantt-table-header-inset))[*Week 1*],
      table.cell(inset: (top: gantt-table-header-inset))[*Week 2*],
      table.cell(inset: (top: gantt-table-header-inset))[*Week 3*],
      table.cell(inset: (top: gantt-table-header-inset))[*Week 4*],
      table.cell(inset: (top: gantt-table-header-inset))[*Expected output*],
      table.hline(y: 1, position: top, stroke: rule-stroke),
      __TASK_ROWS__
      table.hline(stroke: rule-stroke),
    )
  ]
}
#v(gantt-major-gap)
#text(size: gantt-body-font-size, fill: rgb("#555555"))[The bars indicate planned periods of active work. Activities overlap intentionally to represent steady progress, review, and refinement throughout the four-week period.]
