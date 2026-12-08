// Shared semantic-object vertical rhythm for the defense presentation.
// Spacing is expressed in Typst layout units, not compensated against visible glyph ink.
// Weak vertical spaces collapse adjacent clearances by maximum, including at grid edges.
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
  let gap = two-back-fibonacci(size)
  v(gap, weak: true)
  content
  v(gap, weak: true)
}

#let semantic-object(content, size) = {
  let gap = previous-fibonacci(size)
  v(gap, weak: true)
  content
  v(gap, weak: true)
}

#let semantic-container(content, first-size, last-size) = {
  v(previous-fibonacci(first-size), weak: true)
  content
  v(previous-fibonacci(last-size), weak: true)
}


// A rule occupies its stroke extent and declares layout clearance on both sides.
#let rule-object(content, stroke-height, above-gap, below-gap: above-gap) = {
  v(above-gap, weak: true)
  block(width: 100%, height: stroke-height)[#content]
  v(below-gap, weak: true)
}
