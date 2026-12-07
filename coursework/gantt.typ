// Classroom Activity 1 — planning Gantt chart.
// Planning windows are explicitly indicative; see the assumptions beneath the chart.
#let source_commit = "__SOURCE_COMMIT__"
#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 13mm, y: 10mm),
  numbering: "1",
  header: context align(right)[#text(size: 8pt, fill: luma(90))[PROJECT STUDY 1 | CLASSROOM ACTIVITY 1]],
  footer: context align(center)[#text(size: 8pt)[Source commit: #source_commit · Page #counter(page).display("1")]],
)
#set text(font: "Arial", size: 10.5pt, lang: "en", hyphenate: false)
#set par(justify: false, leading: 0.2em, spacing: 0.45em)
#align(center)[
  #text(size: 16pt, weight: "bold")[PROJECT STUDY 1 — RESEARCH GANTT CHART]
  #v(2pt)
  #text(size: 9.5pt)[Design, fabrication, and experimental evaluation of an integrated WCO-fired boiler–steam-expander system]
]
#v(5pt)
#text(size: 10pt, weight: "bold")[Indicative semester work plan: August–December 2026]
#text(size: 8.5pt, fill: rgb("#555555"))[Month bars are indicative planning windows reconstructed from visible Classroom checkpoint dates and the documented defense milestone, not verified daily task-duration records.]
#v(5pt)
#table(
  columns: (2.75fr, 0.72fr, 0.72fr, 0.72fr, 0.72fr, 0.72fr),
  stroke: none,
  column-gutter: 0.65em,
  row-gutter: 0.6em,
  inset: (x: 3pt, y: 3pt),
  align: left,
  table.header(repeat: true, [*Work package / milestone*], [*Aug*], [*Sep*], [*Oct*], [*Nov*], [*Dec*]),
  [Project title and scope approval], [#rect(width: 100%, height: 9pt, fill: rgb("#555555"))], [], [], [], [],
  [Problem definition, objectives, and introduction], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [], [],
  [Related literature and research-gap synthesis], [], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [],
  [Theoretical/conceptual framework and engineering basis], [], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [],
  [Research methodology and prototype concept], [], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [#rect(width: 100%, height: 9pt, fill: rgb("#777777"))], [],
  [Integrate and revise Chapters I–III], [], [], [#rect(width: 100%, height: 9pt, fill: rgb("#555555"))], [#rect(width: 100%, height: 9pt, fill: rgb("#555555"))], [#rect(width: 100%, height: 9pt, fill: rgb("#555555"))],
  [Proposal handoff, whole-paper review, and defense preparation], [], [], [], [], [#rect(width: 100%, height: 9pt, fill: rgb("#555555"))],
  [Classroom submission package], [], [], [], [], [#rect(width: 100%, height: 9pt, fill: rgb("#333333"))],
  [Proposal defense / final examination — 9 December 2026], [], [], [], [], [#rect(width: 100%, height: 9pt, fill: rgb("#111111"))],
)
#v(6pt)
#text(size: 9.5pt, weight: "bold")[Documented course checkpoints]
#text(size: 8.5pt)[
- 28 August 2026 — Activity 1 (Gantt chart) and Activity 2 (team roles) posted
- 11 September 2026 — Activity 3 (prototype concept) and Activity 4 (frameworks) posted
- 9 October 2026 — Chapter 1, Chapter 2, and Chapter 3 assignment cards posted
- 7 December 2026 — classroom package deadline reported by the researcher; exact evening time is not visible in the screenshots
- 9 December 2026 — Project Study 1 final examination / proposal defense
]
#v(4pt)
#text(size: 8pt, fill: rgb("#555555"))[Next semester — dates pending: facility/provider access and cost confirmation; WCO collection and characterization; final apparatus design and qualified review; fabrication, inspection, and commissioning; calibration, pilot runs, controlled experiments; data reduction, uncertainty analysis, and final report. The proposal handoff target was 6 December 2026 at 20:00 Asia/Manila, with 7–8 December reserved for researcher/team study. Activity 3 audience feedback is a separate classroom product-concept exercise and does not change the approved technical experiment.]
