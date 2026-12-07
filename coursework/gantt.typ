// Generated milestone-only Gantt layout template.
// All dated milestones and pending future work are injected from schedule.json.
// No task-duration bars are inferred where verified start/end dates do not exist.
#let source_commit = "__SOURCE_COMMIT__"
#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 13mm, y: 10mm),
  numbering: "1",
  header: context align(right)[#text(size: 8pt, fill: luma(90))[PROJECT STUDY 1 | CLASSROOM ACTIVITY 1]],
  footer: context align(center)[#text(size: 8pt)[Source commit: #source_commit · Page #counter(page).display("1")]],
)
#set text(font: "Arial", size: 11pt, lang: "en", hyphenate: false)
#set par(justify: false, leading: 0.18em, spacing: 0.4em)
#align(center)[
  #text(size: 18pt, weight: "bold")[PROJECT STUDY 1 — RESEARCH GANTT CHART]
  #v(2pt)
  #text(size: 11pt)[Design, fabrication, and experimental evaluation of an integrated WCO-fired boiler–steam-expander system]
]
#v(5pt)
#text(size: 11pt, weight: "bold")[Dated course and proposal milestones]
#text(size: 9.5pt, fill: rgb("#555555"))[Milestone-only schedule. Markers show documented event dates; they do not imply task duration. No start/end dates are inferred for work packages.]
#v(5pt)
#table(
  columns: (2.6fr, 0.48fr, 0.48fr, 0.48fr, 0.48fr, 0.48fr, 2.3fr),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.7em,
  inset: (x: 3pt, y: 4pt),
  align: left,
  table.header(repeat: true, [*Milestone*], [*Aug*], [*Sep*], [*Oct*], [*Nov*], [*Dec*], [*Exact date / evidence basis*]),
  __MILESTONE_ROWS__
)
#v(7pt)
#text(size: 11pt, weight: "bold")[Next-semester work — dates pending]
#text(size: 9.5pt, fill: rgb("#555555"))[The following stages are required or planned, but no verified dates or durations are currently available. They are intentionally left unscheduled.]
#v(3pt)
#table(
  columns: (3fr, 2fr),
  stroke: none,
  column-gutter: 0.7em,
  row-gutter: 0.55em,
  inset: (x: 3pt, y: 3pt),
  align: left,
  table.header([*Work stage*], [*Schedule status / dependency*]),
  __FUTURE_ROWS__
)
#v(5pt)
#text(size: 8.5pt, fill: rgb("#555555"))[Source basis: Classroom checkpoint evidence recorded in issue #53 and its linked project records; proposal handoff and examination milestones in Master Plan #49; future feasibility dependencies in issue #15. Exact event dates are shown; task durations, future dates, and completion claims are not inferred.]
