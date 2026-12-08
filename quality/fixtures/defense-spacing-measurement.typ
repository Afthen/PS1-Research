// Typst-native baseline fixture for the defense deck's actual text roles.
// The measured boxes are layout geometry, not glyph-ink bounds; compare them
// with the raster/PDF measurements recorded by check-defense-spacing.py.
#set page(width: 520pt, height: 360pt, margin: 24pt)
#set text(font: "Arial", fill: black)
#let kicker = text(size: 8pt, weight: "bold")[FUEL & COMBUSTION]
#let title = text(size: 21pt, weight: "bold")[WCO properties and preheating]
#let detail = text(size: 13pt)[Studies address waste-oil variability, fuel conditioning, preheating, viscosity and combustion behavior.]
#let line = text(size: 13pt)[The next line uses the same body role and paragraph leading.]

#context {
  let k = measure(block(kicker))
  let t = measure(block(title))
  let d = measure(block(detail))
  let l = measure(line)
  let kt = measure(block(stack(dir: ttb, spacing: 25pt, block(kicker), block(title))))
  let td = measure(block(stack(dir: ttb, spacing: 14pt, block(title), block(detail))))
  let flow = measure(block(stack(dir: ttb, spacing: 17.5pt, block(title), block(detail))))
  let body = measure(block(stack(dir: ttb, spacing: 16pt, block(detail), block(line))))
  [
    = Typst 0.15.1 layout measurements — defense spacing baseline

    These are Typst layout-box dimensions. They are not pixel glyph bounds.

    - Kicker (8 pt): width #k.width; height #k.height.
    - Card title (21 pt): width #t.width; height #t.height.
    - Body (13 pt): width #d.width; height #d.height.
    - Kicker + title with 25 pt stack spacing: total height #kt.height.
    - Panel title + body with 14 pt stack spacing: total height #td.height.
    - Flow title + detail with 17.5 pt stack spacing: total height #flow.height.\n    - Body block pair with 16 pt paragraph stack spacing: total height #body.height.
  ]
}
