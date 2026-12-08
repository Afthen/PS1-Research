// Regression for both weak-space composition and production semantic text objects.
#set page(width: 520pt, height: 1200pt, margin: 24pt, fill: black)
#set text(font: "Arial", fill: white)

#import "../../presentation/semantic-layout.typ": semantic-object, semantic-container

#let object(top, bottom) = [
  #v(top, weak: true)
  #rect(width: 1pt, height: 10pt, fill: white)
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

#pagebreak()

#let sample(label, size) = semantic-object(
  text(size: size, weight: "bold", fill: white)[#label],
  size,
)

// These are the actual production text objects, not a spacer-only surrogate.
#sample("PAIR89-A", 89pt)
#sample("PAIR55-B", 55pt)

#sample("PAIR34-A", 34pt)
#sample("PAIR21-B", 21pt)

#sample("PAIR21-C", 21pt)
#sample("PAIR13-D", 13pt)

#sample("PAIR13-E", 13pt)
#sample("PAIR13-F", 13pt)

#sample("PAIR21-G", 21pt)
#sample("PAIR21-H", 21pt)

#sample("PAIR34-I", 34pt)
#sample("PAIR34-J", 34pt)

#sample("GRID-OUTSIDE-FIRST", 34pt)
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
