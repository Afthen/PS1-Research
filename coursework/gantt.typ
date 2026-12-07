// Classroom-facing idealized Gantt chart; no dated progress or source-control metadata.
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
#table(
  columns: (3.1fr, 0.62fr, 0.62fr, 0.62fr, 0.62fr, 2.3fr),
  stroke: none,
  column-gutter: 0.6em,
  row-gutter: 0.9em,
  inset: (x: 3pt, y: 5pt),
  align: left,
  table.header(repeat: true, [*Activity / workstream*], [*Week 1*], [*Week 2*], [*Week 3*], [*Week 4*], [*Expected output*]),
  __TASK_ROWS__
)
#v(10pt)
#text(size: 9pt, fill: rgb("#555555"))[The bars indicate planned periods of active work. Activities overlap intentionally to represent steady progress, review, and refinement throughout the four-week period.]
