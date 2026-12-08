// Negative fixture: a title is deliberately shifted across a stroked panel edge.
#set page(width: 210mm, height: 90mm, margin: 12mm)
#set text(font: "Arial", size: 11pt)
#block(width: 180pt, inset: 0pt, stroke: 0.8pt)[
  #move(dy: -5pt)[#text(size: 11pt)[SCHEMATIC-BOX-EDGE-COLLISION-UNIQUE]]
  #v(24pt)
]
