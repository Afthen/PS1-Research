// Independent Typst-native regression for weak vertical-spacing collapse.
// The pair is ordinary flow content: equal and unequal adjacent weak v()
// elements must contribute one shared maximum, never an additive sum.
#set page(width: 520pt, height: 360pt, margin: 24pt)

#let object(top, bottom) = [
  #v(top, weak: true)
  #rect(width: 1pt, height: 10pt, fill: black)
  #v(bottom, weak: true)
]
#let pair(first-top, first-bottom, second-top, second-bottom) = block(width: 100%)[
  #object(first-top, first-bottom)
  #object(second-top, second-bottom)
]

#context {
  let unequal = measure(pair(8pt, 13pt, 21pt, 5pt))
  let equal = measure(pair(13pt, 13pt, 13pt, 13pt))
  // 10 + max(13, 21) + 10 = 41 pt.
  if unequal.height != 41pt {
    panic("Unequal adjacent weak vertical spaces did not collapse to max(13 pt, 21 pt).")
  }
  // 10 + max(13, 13) + 10 = 33 pt.
  if equal.height != 33pt {
    panic("Equal adjacent weak vertical spaces did not collapse to one 13 pt gap.")
  }
  [
    = Fibonacci spacing regression

    - Unequal neighboring margins: #unequal.height (expected 41 pt).
    - Equal neighboring margins: #equal.height (expected 33 pt).
    - Both cases passed; adjacent weak vertical spaces compose by maximum, not addition.
  ]
}
