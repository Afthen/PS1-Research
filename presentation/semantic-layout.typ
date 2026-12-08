// Shared semantic-object vertical rhythm for the defense presentation.
// Each text object owns symmetric margins derived from its nominal font size.
// Typst weak vertical spacing composes adjacent margins by max(), never sum().
#let previous-fibonacci(size) = if size == 89pt { 55pt } else if size == 55pt { 34pt } else if size == 34pt { 21pt } else if size == 21pt { 13pt } else if size == 13pt { 8pt } else {
  panic("No preceding Fibonacci spacing is defined for this text size.")
}

#let semantic-object(content, size) = {
  let margin = previous-fibonacci(size)
  v(margin, weak: true)
  set text(top-edge: "bounds", bottom-edge: "bounds")
  content
  v(margin, weak: true)
}

#let semantic-container(content, first-size, last-size) = {
  v(previous-fibonacci(first-size), weak: true)
  content
  v(previous-fibonacci(last-size), weak: true)
}
