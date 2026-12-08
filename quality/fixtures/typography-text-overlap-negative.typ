// Deliberately invalid fixture: two independent text placements overlap vertically.
// The PDF geometry checker must reject their rendered line-box intersection.
#set page(width: 210mm, height: 100mm, margin: 10mm)
#set text(font: "Arial", size: 12pt)
#place(top + left, dx: 20mm, dy: 20mm)[FIRST-OVERLAP-UNIQUE]
#place(top + left, dx: 20mm, dy: 22mm)[SECOND-OVERLAP-UNIQUE]
