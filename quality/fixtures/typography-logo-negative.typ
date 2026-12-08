// Deliberately invalid regression fixture: the right institutional logo is
// shifted down from the masthead. The PDF checker must reject its alignment.
#set page(width: 210mm, height: 297mm, margin: 20mm)
#set text(font: "Arial", size: 10pt, weight: "bold")
#set par(justify: false, leading: 0pt, spacing: 0pt, first-line-indent: 0pt)
#context {
  set smartquote(enabled: false)
  let masthead-line = body => box(width: 100%, height: 14pt)[#align(center)[#body]]
  let school-masthead = stack(
    dir: ttb,
    spacing: 0pt,
    masthead-line([REPUBLIC OF THE PHILIPPINES]),
    masthead-line([EULOGIO "AMANG" RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY]),
    masthead-line([Nagtahan, Sampaloc, Manila 1008]),
    masthead-line([COLLEGE OF ENGINEERING]),
  )
  let masthead-height = measure(school-masthead).height
  grid(
    columns: (1fr, auto, 1fr),
    gutter: 0.6em,
    align: center,
    [#align(right)[#image("../../logos/earist.png", height: masthead-height, fit: "contain")]],
    [#school-masthead],
    [#align(left)[#move(dy: 8pt)[#image("../../logos/psme.jpg", height: masthead-height, fit: "contain")]]],
  )
}
