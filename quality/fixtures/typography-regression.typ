// Rendered regression fixture for bold text line geometry.
// Compiled by the normal pinned Typst gate and inspected by check-typography.py.
#set page(paper: "a4", margin: 20mm)
#set text(font: "Arial", size: 12pt, lang: "en", hyphenate: false)
#set par(justify: false, leading: 16pt, spacing: 0pt, first-line-indent: 0pt)

#block(width: 260pt)[
  #text(weight: "bold")[SINGLELINE: BOLD HEADING]
]
#v(24pt)
#block(width: 150pt)[
  #text(weight: "bold")[NARROWCASE: DESIGN AND VALIDATION OF A CONTROLLED THERMAL ENERGY CONVERSION SYSTEM FOR RESEARCH]
]
#v(24pt)
#block(width: 270pt)[
  #text(weight: "bold")[WIDECASE: DESIGN AND VALIDATION OF A CONTROLLED THERMAL ENERGY CONVERSION SYSTEM FOR RESEARCH]
]
