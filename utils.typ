#import "@preview/codelst:2.0.2": sourcecode
#import "@preview/tablex:0.0.9": tablex
#import "@preview/keyle:0.2.0"

#let sourcecode = sourcecode.with(frame: (code) => block(
  radius: 4pt,
  fill: luma(255),
  stroke: luma(230),
  inset: 2pt,
  text(size: 4pt, code)
))

#let theme-func(sym) = box({
  let text-color = black
  let bg-color = rgb("#eee")
  let stroke-color = rgb("#555")

  let cust-rect = rect.with(
    inset: (x: 3pt),
    stroke: stroke-color + 0.6pt,
    radius: 2pt,
    fill: bg-color,
  )
  let button = cust-rect(
    text(fill: black, sym, weight: "bold"),
  )
  let shadow = cust-rect(
    fill: stroke-color,
    text(fill: bg-color, sym, weight: "bold"),
  )
  for n in range(keyle.shadow-times) {
    place(dx: 0.2pt * n, dy: 0.2pt * n, shadow)
  }
  button
})

#let kbd = keyle.config(theme: theme-func, compact: true)