// Shared semantic-object vertical rhythm for the defense presentation.
// Spacing is expressed in Typst layout units, not compensated against visible glyph ink.
// Paragraph spacing collapses adjacent text clearances by maximum; element blocks use above/below margins.
#let fibonacci-roles = (
  hero: (size: 55pt, element-gap: 34pt, text-gap: 21pt),
  title: (size: 21pt, element-gap: 13pt, text-gap: 8pt),
  body: (size: 13pt, element-gap: 8pt, text-gap: 5pt),
  metadata: (size: 8pt, element-gap: 5pt, text-gap: 3pt),
)

#let previous-fibonacci(size) = if size == fibonacci-roles.hero.size { fibonacci-roles.hero.element-gap } else if size == fibonacci-roles.title.size { fibonacci-roles.title.element-gap } else if size == fibonacci-roles.body.size { fibonacci-roles.body.element-gap } else if size == fibonacci-roles.metadata.size { fibonacci-roles.metadata.element-gap } else {
  panic("No preceding Fibonacci spacing is defined for this text size.")
}

#let two-back-fibonacci(size) = if size == fibonacci-roles.hero.size { fibonacci-roles.hero.text-gap } else if size == fibonacci-roles.title.size { fibonacci-roles.title.text-gap } else if size == fibonacci-roles.body.size { fibonacci-roles.body.text-gap } else if size == fibonacci-roles.metadata.size { fibonacci-roles.metadata.text-gap } else {
  panic("No two-step-back Fibonacci text spacing is defined for this text size.")
}

#let semantic-text-object(content, size) = {
  // Force a real paragraph boundary around each block so Typst applies
  // block margins between semantic text objects, not as internal line leading.
  parbreak()
  block(
    above: two-back-fibonacci(size),
    below: two-back-fibonacci(size),
    width: 100%,
  )[#content]
  parbreak()
}

#let semantic-object(content, size) = block(
  above: previous-fibonacci(size),
  below: previous-fibonacci(size),
  width: 100%,
)[#content]

#let semantic-container(content, first-size, last-size) = block(
  above: previous-fibonacci(first-size),
  below: previous-fibonacci(last-size),
  width: 100%,
)[#content]


// A rule occupies its stroke extent and declares layout clearance on both sides.
#let rule-object(content, stroke-height, above-gap, below-gap) = block(
  above: above-gap,
  below: below-gap,
  width: 100%,
  height: stroke-height,
)[#content]
