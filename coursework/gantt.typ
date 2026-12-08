// Classroom-facing idealized Gantt chart.
#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 13mm, y: 12mm),
  numbering: "1",
  header: context align(right)[#text(size: 8pt, fill: luma(90))[PROJECT STUDY 1 | ACTIVITY 1]],
  footer: context align(center)[#text(size: 8pt, fill: luma(90))[Idealized four-week plan · Page #counter(page).display("1")]],
)
#set text(font: "Arial", size: 11pt, lang: "en", hyphenate: false)
#set par(justify: false, leading: 0.18em, spacing: 0.4em)
#align(center)[
  #text(size: 18pt, weight: "bold")[PROJECT STUDY 1 — RESEARCH WORK PLAN]
  #v(3pt)
  #text(size: 11pt)[Design, fabrication, and experimental evaluation of a waste-cooking-oil-fired steam system]
  #v(3pt)
  #text(size: 9.5pt, fill: rgb("#555555"))[Idealized, continuous work plan from initial research planning through proposal defense]
]
#v(10pt)
#context {
  let cap-height = measure({ set text(top-edge: "bounds", bottom-edge: "bounds"); [M] }).height
  let rule-stroke = cap-height * float(sys.inputs.at("table-rule-stem-ratio"))
  table(
    columns: (3.1fr, 0.62fr, 0.62fr, 0.62fr, 0.62fr, 2.3fr),
    stroke: none,
    column-gutter: 0.6em,
    row-gutter: 0.9em,
    inset: (x: 3pt, y: 5pt),
    align: left,
    // Internal sentinel rows prevent Typst from repeating outer-edge rules at page fragments.
    table.cell(colspan: 6, stroke: none, fill: none, inset: 0pt)[],
    table.hline(y: 1, stroke: rule-stroke),
    table.header(repeat: false, [*Activity / workstream*], [*Week 1*], [*Week 2*], [*Week 3*], [*Week 4*], [*Expected output*], table.hline(stroke: rule-stroke, position: bottom)),
    __TASK_ROWS__
    table.hline(stroke: rule-stroke),
    table.cell(colspan: 6, stroke: none, fill: none, inset: 0pt)[],
  )
}
#v(10pt)
#text(size: 9pt, fill: rgb("#555555"))[The bars indicate planned periods of active work. Activities overlap intentionally to represent steady progress, review, and refinement throughout the four-week period.]
