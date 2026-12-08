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
  let kt = measure(block(stack(dir: ttb, spacing: 13pt, kicker, title)))
  let td = measure(block(stack(dir: ttb, spacing: 13pt, title, detail)))
  let body = measure(block(stack(dir: ttb, spacing: 13pt, detail, line)))
  [
    = Typst 0.15.1 layout measurements — defense spacing baseline

    These are Typst layout-box dimensions. They are not pixel glyph bounds.

    - Kicker (8 pt): width #k.width; height #k.height.
    - Card title (21 pt): width #t.width; height #t.height.
    - Body (13 pt): width #d.width; height #d.height.
    - Kicker + title with 13 pt stack spacing: total height #kt.height.
    - Title + body with 13 pt stack spacing: total height #td.height.
    - Two body paragraphs with 8 pt leading and 13 pt paragraph spacing: total height #body.height.
  ]
}
