// Playground
// BPMN-Specific Extensions to Layout
// Comparison with last year's presentation images
// PE-BPMD Closer Look
// Outlook
//
#import "@preview/touying:0.7.4": *
#import themes.simple: *

#set text(font: "Inter")
#show: simple-theme.with(
  aspect-ratio: "16-9",
  config-page(
    margin: (x: 0.5cm, y: 1.0cm),
  ),
)
#set raw(syntaxes: "bpmd.sublime-syntax")
#let fit(body) = layout(size => {
  let natural = measure(body)
  let factor = calc.min(
    1,
    size.width / natural.width,
    size.height / natural.height,
  )

  scale(
    x: factor * 92%,
    y: factor * 92%,
    reflow: true,
    origin: top + left,
    body,
  )
})
#let code-image(stem, start: 1, end: none, delay: false) = {
  let lines = read(stem + ".bpmd").split("\n")
  let code = lines.slice(start - 1, end).join("\n")

  grid(
    columns: (auto, 1fr),
    gutter: 1em,
    align: horizon,
    fit(raw(code, lang: "bpmd", block: true)),
    if delay {
      pause
      image(stem + ".svg", width: 100%)
    } else {
      image(stem + ".svg", width: 100%)
    },
  )
}
#let H(x, y, r: 0.5cm) = place(
  top + left,
  dx: x * 1% - r,
  dy: y * 1% - r,
  circle(radius: r, stroke: 4pt + red),
)


#title-slide[
  = BPMD
  \~One Year Later

  Armin Daniel Kisand (`armin-d@nziger.de`)
]

== TOC

#h(2cm) #box[
  - WAT?
  - Quick Comparison with Last Year
  - New Tooling
  - Layout
  - PE-BPMD In More Depth
  - Future
]

= WAT?

== Why BPMN

#text(size: 8pt)[My third-party view of how things went]

/ Customer: We need security for our data!
#pause
/ Cybernetica: Cool, show us where you want it.
#pause
/ Customer: "show"? "where"?
#pause
/ Cybernetica: Your current process is this: #box(image("./minibpmn.jpg", height: 1em)), we could put security here like so: #box(image("./minibpmn.jpg", height: 1em)) (using PE-BPMN)

== Why BPMN Klickibunti Has It's Downsides

#grid(
  columns: (auto, auto),
  gutter: 1em,
  align: center,
  image("./joc-1.jpg", height: 80%), image("./joc-2.jpg", height: 80%),
)

#alternatives[][
  #H(2, 34)
  #H(2, 54)
  #H(2, 73)
][
  #H(61, 83, r: 0.8cm)
]

== The Vision - BPMD

Good Ol' Textfiles.#pause Vim-ready.#pause I don't have a mouse.
#pause
#code-image("vision", delay: true)

== History

- 2015/2016: Bachelor's Thesis on Automatic Layouting of Matlab / Simulink Models
- 2024: Students from U of T kick-off the Project
- coding coding coding#pause, e.g. for 2026 until Nov:
#align(center)[#image("./git-activity.jpg", width: 10em)]
#pause
#place(
  top + left,
  dx: 57%,
  dy: 65%,
  text(fill: red, stroke: red)[ILP Crisis],
)

= Quick Comparison with Last Year

== Last Year Example

#image("old.pdf", height: 85%)

#alternatives[][
  // Message flows are straight.
  #H(49, 50)
][
  // Labels overlap edges.
  #H(50.3, 25, r: 0.4cm)
][
  // Edges are connected to nodes at weird angles.
  #H(44.7, 33.1, r: 0.4cm)
]

== Last Year Example - This Year

#code-image("last-year")

#alternatives[][
  // Message flows are straight.
  #H(53, 59)
][
  // Labels make room for edges.
  #H(60.8, 71.3, r: 1.2cm)
][
  // Edges are connected to nodes at good angles.
  #H(48.8, 41.5, r: 0.4cm)
][
  // SVG Export
  // Makes CLI faster (no need to use the JS tool for that).
  #H(65.8, 52.5, r: 10.4cm)
]

== Last Year Example - This Year

#align(center)[#image("./playground.jpg", height: 85%)]


= New Tooling
= Layout
= PE-BPMD In More Depth
= Future

== Thanks

#h(2cm) #box[
  - WAT?
  - Quick Comparison with Last Year
  - New Tooling
  - Layout
  - PE-BPMD In More Depth
  - Future
]
