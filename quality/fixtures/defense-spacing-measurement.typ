// Typst-native baseline fixture for the defense deck's actual text roles.
// The measured boxes are layout geometry, not glyph-ink bounds; compare them
// with the raster/PDF measurements recorded by check-defense-spacing.py.
#set page(width: 520pt, height: 360pt, margin: 24pt)
#set text(font: "Arial", fill: black)
#set par(leading: 10.5pt, spacing: 13pt)
#let measure-width = 478pt
#let kicker = text(size: 8pt, weight: "bold")[FUEL & COMBUSTION]
#let title = text(size: 21pt, weight: "bold")[WCO properties and preheating]
#let detail = text(size: 13pt)[Studies address waste-oil variability, fuel conditioning, preheating, viscosity and combustion behavior.]
#let line = text(size: 13pt)[The next line uses the same body role and paragraph leading.]

#context {
  let k = measure(block(width: measure-width)[#par[#kicker]])
  let t = measure(block(width: measure-width)[#par[#title]])
  let d = measure(block(width: measure-width)[#par[#detail]])
  let l = measure(block(width: measure-width)[#par[#line]])
  let kt = measure(block(width: measure-width)[#stack(
    dir: ttb, spacing: 25pt,
    block(width: measure-width)[#par[#kicker]],
    block(width: measure-width)[#par[#title]],
  )])
  let td = measure(block(width: measure-width)[#stack(
    dir: ttb, spacing: 4.5pt,
    block(width: measure-width)[#par[#title]],
    block(width: measure-width)[#par[#detail]],
  )])
  let flow = measure(block(width: measure-width)[#stack(
    dir: ttb, spacing: 17.5pt,
    block(width: measure-width)[#par[#title]],
    block(width: measure-width)[#par[#detail]],
  )])
  let body = measure(block(width: measure-width)[#stack(
    dir: ttb, spacing: 16pt,
    block(width: measure-width)[#par[#detail]],
    block(width: measure-width)[#par[#line]],
  )])
  [
    = Typst 0.15.1 layout measurements — defense spacing baseline

    These are Typst layout-box dimensions. They are not pixel glyph bounds.

    - Kicker (8 pt) paragraph box: width #k.width; height #k.height.
    - Card title (21 pt) paragraph box: width #t.width; height #t.height.
    - Body (13 pt) paragraph box: width #d.width; height #d.height.
    - Kicker + title with 25 pt stack spacing: total height #kt.height.
    - Panel title + body with 4.5 pt stack spacing: total height #td.height.
    - Flow title + detail with 17.5 pt stack spacing: total height #flow.height.\n    - Two body blocks with 16 pt paragraph stack spacing: total height #body.height.
  ]
}
