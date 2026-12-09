// Native Typst layout-spacing regression for semantic text, dividers, and the footer rule.
#set page(width: 520pt, height: 1800pt, margin: 24pt, fill: black)
#set text(font: "Arial", fill: white)

#import "../../presentation/semantic-layout.typ": previous-fibonacci, semantic-object, semantic-text-object, semantic-container, rule-object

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
  #semantic-text-object(rect(width: 1pt, height: 55pt, fill: white), 55pt)
  #semantic-text-object(rect(width: 1pt, height: 55pt, fill: white), 55pt)
]
#let mixed-text-pair() = block(width: 100%)[
  #semantic-text-object(rect(width: 1pt, height: 10pt, fill: white), 21pt)
  #semantic-text-object(rect(width: 1pt, height: 10pt, fill: white), 13pt)
]
#let text-pair(size) = block(width: 100%)[
  #semantic-text-object(rect(width: 1pt, height: 10pt, fill: white), size)
  #semantic-text-object(rect(width: 1pt, height: 10pt, fill: white), size)
]
#let element-pair(size) = block(width: 100%)[
  #semantic-object(rect(width: 1pt, height: 10pt, fill: white), size)
  #semantic-object(rect(width: 1pt, height: 10pt, fill: white), size)
]
#let paragraph-pair(size, leading) = block(width: 180pt)[
  #set par(leading: leading, spacing: 0pt)
  #text(size: size)[TOP#linebreak()BOTTOM]
]
#let footer-sequence() = block(width: 100%)[
  #layout-block(5pt, 5pt, 10pt)
  #rule-object(rect(width: 100%, height: 0.45pt, fill: white), 0.45pt, 13pt, 5pt)
  #layout-block(3pt, 3pt, 5pt)
]
#let divider-sequence() = block(width: 100%)[
  #layout-block(5pt, 5pt, 10pt)
  #rule-object(rect(width: 100%, height: 0.8pt, fill: white), 0.8pt, 13pt, 13pt)
  #layout-block(5pt, 5pt, 10pt)
]

#context {
  let weak-unequal = measure(weak-pair(8pt, 13pt, 21pt, 5pt))
  let weak-equal = measure(weak-pair(13pt, 13pt, 13pt, 13pt))
  let direct-unequal = measure(block-pair(8pt, 13pt, 21pt, 5pt))
  let direct-equal = measure(block-pair(13pt, 13pt, 13pt, 13pt))
  let hero = measure(hero-pair())
  let mixed-text = measure(mixed-text-pair())
  let text-21 = measure(text-pair(21pt))
  let text-13 = measure(text-pair(13pt))
  let text-8 = measure(text-pair(8pt))
  let element-55 = measure(element-pair(55pt))
  let element-21 = measure(element-pair(21pt))
  let element-13 = measure(element-pair(13pt))
  let element-8 = measure(element-pair(8pt))
  let leading-55 = measure(paragraph-pair(55pt, 55pt)).height - measure(paragraph-pair(55pt, 0pt)).height
  let leading-21 = measure(paragraph-pair(21pt, 21pt)).height - measure(paragraph-pair(21pt, 0pt)).height
  let leading-13 = measure(paragraph-pair(13pt, 13pt)).height - measure(paragraph-pair(13pt, 0pt)).height
  let leading-8 = measure(paragraph-pair(8pt, 8pt)).height - measure(paragraph-pair(8pt, 0pt)).height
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
  if hero.height != 131pt {
    panic("Two 55 pt text objects must use the two-step-back 21 pt gap.")
  }
  if mixed-text.height != 28pt {
    panic("Adjacent 21 pt and 13 pt text objects must collapse their 8 pt and 5 pt clearances to max(8 pt, 5 pt).")
  }
  if text-21.height != 28pt or text-13.height != 25pt or text-8.height != 23pt {
    panic("Two-step text gaps must be 8/5/3 pt for 21/13/8 pt text.")
  }
  if element-55.height != 54pt or element-21.height != 33pt or element-13.height != 28pt or element-8.height != 25pt {
    panic("One-step element pair heights were " + repr(element-55.height) + "/" + repr(element-21.height) + "/" + repr(element-13.height) + "/" + repr(element-8.height) + "; expected 54/33/28/23 pt.")
  }
  if leading-55 != 55pt or leading-21 != 21pt or leading-13 != 13pt or leading-8 != 8pt {
    panic("Text line boxes must retain their font-size baseline pitch; inter-object gaps are handled separately by block margins.")
  }
  if footer.height < 33.43pt or footer.height > 33.47pt {
    panic("Footer sequence measured " + repr(footer.height) + "; expected 33.45 ± 0.02 pt.")
  }
  if divider.height < 46.78pt or divider.height > 46.82pt {
    panic("Ordinary divider sequence measured " + repr(divider.height) + "; expected 46.8 ± 0.02 pt.")
  }

  [
    = Native layout-spacing regression

    WEAK_MAX_COLLAPSE_PASS

    BLOCK_MAX_COLLAPSE_PASS

    TEXT_TWO_STEP_FIBONACCI_GAP_PASS

    MIXED_TEXT_MAX_COLLAPSE_PASS

    ALL_TEXT_ROLE_GAPS_PASS

    ALL_ELEMENT_ROLE_GAPS_PASS

    ALL_PARAGRAPH_BASELINE_LEADING_PASS

    FOOTER_RULE_STROKE_AND_CLEARANCE_PASS

    DIVIDER_STROKE_AND_CLEARANCE_PASS

    - Weak unequal/equal pair heights: #weak-unequal.height / #weak-equal.height.
    - Block unequal/equal pair heights: #direct-unequal.height / #direct-equal.height.
    - Hero pair height (two 55 pt objects with 21 pt clearances): #hero.height.
    - Mixed 21/13 pt text pair height: #mixed-text.height.
    - Text pair heights (21/13/8 pt): #text-21.height / #text-13.height / #text-8.height.
    - Element pair heights (55/21/13/8 pt): #element-55.height / #element-21.height / #element-13.height / #element-8.height.
    - Paragraph baseline-leading deltas (55/21/13/8 pt): #leading-55 / #leading-21 / #leading-13 / #leading-8.
    - Footer sequence height (13 pt above / 5 pt below): #footer.height.
    - Divider sequence height: #divider.height.
  ]
}

#pagebreak()

#let sample(label, size) = semantic-text-object(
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
