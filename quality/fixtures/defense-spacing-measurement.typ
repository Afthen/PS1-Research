// Native Typst layout-spacing regression for semantic text, dividers, and the footer rule.
#set page(width: 520pt, height: 1800pt, margin: 24pt, fill: black)
#set text(font: "Arial", fill: white)

#import "../../presentation/semantic-layout.typ": previous-fibonacci, semantic-object, semantic-container, rule-object

#let weak-object(top, bottom, height: 10pt) = [
  #v(top, weak: true)
  #rect(width: 1pt, height: height, fill: white)
  #v(bottom, weak: true)
]
#let weak-pair(first-top, first-bottom, second-top, second-bottom) = block(width: 100%)[
  #weak-object(first-top, first-bottom)
  #weak-object(second-top, second-bottom)
]
#let layout-block(above, below, height) = block(
  above: above,
  below: below,
  width: 100%,
  height: height,
)[#rect(width: 1pt, height: height, fill: white)]
#let block-pair(first-above, first-below, second-above, second-below) = block(width: 100%)[
  #layout-block(first-above, first-below, 10pt)
  #layout-block(second-above, second-below, 10pt)
]
#let hero-pair() = block(width: 100%)[
  #layout-block(8pt, 8pt, 55pt)
  #layout-block(8pt, 8pt, 55pt)
]
#let footer-sequence() = block(width: 100%)[
  #weak-object(8pt, 8pt, 10pt)
  #rule-object(rect(width: 100%, height: 0.45pt, fill: white), 0.45pt, 13pt)
  #weak-object(5pt, 5pt, 5pt)
]
#let divider-sequence() = block(width: 100%)[
  #weak-object(8pt, 8pt, 10pt)
  #rule-object(rect(width: 100%, height: 0.8pt, fill: white), 0.8pt, 13pt)
  #weak-object(5pt, 5pt, 10pt)
]

#context {
  let weak-unequal = measure(weak-pair(8pt, 13pt, 21pt, 5pt))
  let weak-equal = measure(weak-pair(13pt, 13pt, 13pt, 13pt))
  let direct-unequal = measure(block-pair(8pt, 13pt, 21pt, 5pt))
  let direct-equal = measure(block-pair(13pt, 13pt, 13pt, 13pt))
  let hero = measure(hero-pair())
  let footer = measure(footer-sequence())
  let divider = measure(divider-sequence())

  if weak-unequal.height != 41pt {
    panic("Weak vertical spacing must collapse unequal adjacent clearances to max(13 pt, 21 pt).")
  }
  if weak-equal.height != 33pt {
    panic("Weak vertical spacing must collapse equal adjacent clearances to one 13 pt gap.")
  }
  if direct-unequal.height != 41pt {
    panic("Typst block above/below spacing must collapse unequal adjacent clearances to max(13 pt, 21 pt).")
  }
  if direct-equal.height != 33pt {
    panic("Typst block above/below spacing must collapse equal adjacent clearances to one 13 pt gap.")
  }
  if hero.height != 118pt {
    panic("Two 55 pt hero blocks must retain one explicit 8 pt layout gap.")
  }
  if footer.height < 41.43pt or footer.height > 41.47pt {
    panic("Footer sequence measured " + repr(footer.height) + "; expected 41.45 ± 0.02 pt.")
  }
  if divider.height < 46.78pt or divider.height > 46.82pt {
    panic("Ordinary divider sequence measured " + repr(divider.height) + "; expected 46.8 ± 0.02 pt.")
  }

  [
    = Native layout-spacing regression

    WEAK_MAX_COLLAPSE_PASS

    BLOCK_MAX_COLLAPSE_PASS

    HERO_8PT_LAYOUT_GAP_PASS

    FOOTER_RULE_STROKE_AND_CLEARANCE_PASS

    DIVIDER_STROKE_AND_CLEARANCE_PASS

    - Weak unequal/equal pair heights: #weak-unequal.height / #weak-equal.height.
    - Block unequal/equal pair heights: #direct-unequal.height / #direct-equal.height.
    - Hero pair height: #hero.height.
    - Footer sequence height: #footer.height.
    - Divider sequence height: #divider.height.
  ]
}

#pagebreak()

#let sample(label, size) = semantic-object(
  text(size: size, weight: "bold", fill: white)[#label],
  size,
)

// Production semantic objects at the restored lower Fibonacci sizes.
#sample("PAIR55-A", 55pt)
#sample("PAIR21-A", 21pt)
#sample("PAIR21-B", 21pt)
#sample("PAIR13-A", 13pt)
#sample("PAIR13-B", 13pt)
#sample("PAIR8-A", 8pt)
#sample("PAIR8-B", 8pt)

// Exercise the production grid-edge container with its first/last semantic roles.
#sample("GRID-OUTSIDE-FIRST", 21pt)
#semantic-container(
  grid(
    columns: 1fr,
    [#sample("GRID-FIRST", 21pt)],
    [#sample("GRID-LAST", 13pt)],
  ),
  21pt,
  13pt,
)
#sample("GRID-OUTSIDE-LAST", 21pt)
