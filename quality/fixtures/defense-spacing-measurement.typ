// Independent Typst-native regression for adjacent block-spacing collapse.
// The measured pair includes both objects' outer margins; only the shared
// interface is collapsed, so unequal neighbors contribute max(13, 21),
// while equal neighbors contribute the common 13 pt exactly once.
#set page(width: 520pt, height: 360pt, margin: 24pt)

#let object(top, bottom) = block(
  above: top,
  below: bottom,
  height: 10pt,
)[]
#let pair(first-top, first-bottom, second-top, second-bottom) = block(width: 100%)[
  #object(first-top, first-bottom)
  #object(second-top, second-bottom)
]

#context {
  let unequal = measure(pair(8pt, 13pt, 21pt, 5pt))
  let equal = measure(pair(13pt, 13pt, 13pt, 13pt))
  // 8 + 10 + max(13, 21) + 10 + 5 = 54 pt.
  if unequal.height != 54pt {
    panic("Unequal adjacent margins did not collapse to max(13 pt, 21 pt): " + str(unequal.height))
  }
  // 13 + 10 + max(13, 13) + 10 + 13 = 59 pt.
  if equal.height != 59pt {
    panic("Equal adjacent margins did not collapse to one 13 pt interface: " + str(equal.height))
  }
  [
    = Fibonacci spacing regression

    - Unequal neighboring margins: #unequal.height (expected 54 pt).
    - Equal neighboring margins: #equal.height (expected 59 pt).
    - Both cases passed; adjacent margins compose by maximum, not addition.
  ]
}
