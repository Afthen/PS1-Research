// Independent Typst-native regression for adjacent block-spacing collapse.
// The measured pair includes both objects' outer margins; only the shared
// interface is collapsed, so unequal neighbors contribute max(13, 21),
// while equal neighbors contribute the common 13 pt exactly once.
#set page(width: 520pt, height: 360pt, margin: 24pt)

#let object(top, bottom) = block(
  above: top,
  below: bottom,
  weak: true,
  height: 10pt,
)[]
#let pair(first-top, first-bottom, second-top, second-bottom) = block(width: 100%)[
  #object(first-top, first-bottom)
  #object(second-top, second-bottom)
]

#context {
  let unequal = measure(pair(8pt, 13pt, 21pt, 5pt))
  let equal = measure(pair(13pt, 13pt, 13pt, 13pt))
  // Weak outer margins are ignored at the flow boundary; the shared gap is max(13, 21).
  // 10 + 21 + 10 = 41 pt.
  if unequal.height != 41pt {
    panic("Unequal adjacent margins did not collapse to max(13 pt, 21 pt).")
  }
  // Equal weak margins contribute one shared 13 pt gap: 10 + 13 + 10 = 33 pt.
  if equal.height != 33pt {
    panic("Equal adjacent margins did not collapse to one 13 pt interface.")
  }
  [
    = Fibonacci spacing regression

    - Unequal neighboring margins: #unequal.height (expected 41 pt).
    - Equal neighboring margins: #equal.height (expected 33 pt).
    - Both cases passed; adjacent margins compose by maximum, not addition.
  ]
}
