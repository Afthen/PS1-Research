// Shared semantic-object vertical rhythm for the defense presentation.
// Spacing is expressed in Typst layout units, not compensated against visible glyph ink.
// Weak vertical spaces collapse adjacent clearances by maximum, including at grid edges.
#let previous-fibonacci(size) = if size == 55pt { 34pt } else if size == 21pt { 13pt } else if size == 13pt { 8pt } else if size == 8pt { 5pt } else {
  panic("No preceding Fibonacci spacing is defined for this text size.")
}

#let two-back-fibonacci(size) = if size == 55pt { 21pt } else if size == 21pt { 8pt } else if size == 13pt { 5pt } else if size == 8pt { 3pt } else {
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
