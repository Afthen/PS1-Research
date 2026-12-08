#import "/manuscript/typography.typ": *
// Classroom-facing idealized Gantt chart.
#set page(
  paper: "a4",
  flipped: true,
  margin: (x: gantt-margin-x, y: gantt-margin-y),
  numbering: "1",
  header: context align(right)[#text(size: body-text-size, fill: luma(90))[PROJECT STUDY 1 | ACTIVITY 1]],
  footer: context align(center)[#text(size: body-text-size, fill: luma(90))[Idealized four-week plan · Page #counter(page).display("1")]],
)
#set text(font: "Arial", size: body-text-size, lang: "en", hyphenate: false)
#set par(justify: false, leading: gantt-leading, spacing: gantt-paragraph-spacing)
#align(center)[
  #text(size: body-text-size, weight: "bold")[PROJECT STUDY 1 — RESEARCH WORK PLAN]
  #v(gantt-title-gap)
  #text(size: body-text-size)[Design, fabrication, and experimental evaluation of a waste-cooking-oil-fired steam system]
  #v(gantt-title-gap)
  #text(size: body-text-size, fill: rgb("#555555"))[Idealized, continuous work plan from initial research planning through proposal defense]
]
#v(gantt-table-gap)
#context {
  let bar-height = schedule-bar-height
  let bar-radius = schedule-bar-radius
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  [
    #table(
      columns: (3.1fr, 0.62fr, 0.62fr, 0.62fr, 0.62fr, 2.3fr),
      table.hline(y: 0, position: top, stroke: rule-stroke),
      stroke: none,
      column-gutter: gantt-column-gutter,
      row-gutter: gantt-row-gutter,
      inset: (x: gantt-cell-inset-x, y: gantt-cell-inset-y),
      align: left,
      table.cell(inset: (top: gantt-header-top-inset))[*Activity / workstream*],
      table.cell(inset: (top: gantt-header-top-inset))[*Week 1*],
      table.cell(inset: (top: gantt-header-top-inset))[*Week 2*],
      table.cell(inset: (top: gantt-header-top-inset))[*Week 3*],
      table.cell(inset: (top: gantt-header-top-inset))[*Week 4*],
      table.cell(inset: (top: gantt-header-top-inset))[*Expected output*],
      table.hline(y: 1, position: top, stroke: rule-stroke),
      __TASK_ROWS__
      table.hline(stroke: rule-stroke),
    )
  ]
}
#v(gantt-table-gap)
#text(size: body-text-size, fill: rgb("#555555"))[The bars indicate planned periods of active work. Activities overlap intentionally to represent steady progress, review, and refinement throughout the four-week period.]
