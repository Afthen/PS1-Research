// Deliberately invalid regression fixture: the right institutional logo is
// shifted down from the masthead. The PDF checker must reject its alignment.
#let page-margin = 20mm
#set page(width: 210mm, height: 297mm, margin: page-margin)
#set text(font: "Arial", size: 10pt, weight: "bold")
#set par(justify: false, leading: 0pt, spacing: 0pt, first-line-indent: 0pt)
#context {
  set smartquote(enabled: false)
  let masthead-line = body => box(width: 100%, height: 14pt)[#align(horizon + center)[#body]]
  let school-masthead = stack(
    dir: ttb,
    spacing: 0pt,
    masthead-line([REPUBLIC OF THE PHILIPPINES]),
    masthead-line([EULOGIO "AMANG" RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY]),
    masthead-line([Nagtahan, Sampaloc, Manila 1008]),
    masthead-line([COLLEGE OF ENGINEERING]),
  )
  let masthead-height = measure(school-masthead).height
  let earist-logo-optical-offset = float(sys.inputs.at("earist-logo-optical-offset-pt")) * 1pt
  let psme-logo-optical-offset = float(sys.inputs.at("psme-logo-optical-offset-pt")) * 1pt
  let earist-logo = image("../../logos/earist.png", width: masthead-height, height: masthead-height, fit: "contain")
  let psme-logo = image("../../logos/psme.jpg", width: masthead-height, height: masthead-height, fit: "contain")
  assert(measure(earist-logo).height == masthead-height, message: "EARIST logo height must match the measured masthead height.")
  assert(measure(psme-logo).height == masthead-height, message: "PSME logo height must match the measured masthead height.")
  align(center)[
    #block(width: 100% - 2 * page-margin)[
      #grid(
        columns: (1fr, auto, 1fr),
        gutter: 0.6em,
        align: horizon + center,
        [#align(right)[#move(dy: -earist-logo-optical-offset)[#earist-logo]]],
        [#school-masthead],
        [#align(left)[#move(dy: 8pt)[#move(dy: -psme-logo-optical-offset)[#psme-logo]]]],
      )
    ]
  ]
}
