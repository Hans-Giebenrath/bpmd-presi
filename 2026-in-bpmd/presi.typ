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
#show table.cell.where(y: 0): strong
#set table(
  stroke: none,
  inset: 5pt,
  fill: (_, y) => if y == 0 { rgb("EAF2F5") },
  align: (x, y) => if x == 0 { left } else { center },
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
#let pe-of-code(stem, start: none) = {
  let lines = read(stem + ".bpmd").split("\n")
  let start = if start == none { lines.position(line => line.contains("FROM_HERE")) } else { start - 2 }
  let code = lines.slice(if start == none { 0 } else { start + 1 }).join("\n")
  raw(code, lang: "bpmd", block: true)
}
#let code-image(stem, start: none, delay: false, width: 100%, columns: (auto, 1fr)) = {
  grid(
    columns: columns,
    gutter: 1em,
    align: horizon,
    fit(pe-of-code(stem, start: start)),
    if delay {
      pause
      image(stem + ".svg", width: width)
    } else {
      image(stem + ".svg", width: width)
    },
  )
}
#let just-diag(stem, dy: 1.25em, lower_padding: 0.5em) = place(top + left, dy: dy, block(
  width: 100%,
  height: 100% - lower_padding,
)[
  #align(left + horizon)[
    #image(stem + ".svg", height: 100%, fit: "contain")
  ]
])

#let diag-vistab(stem, start: none) = {
  let data = csv(stem + ".csv")
  let header = data.first()
  let rows = data.slice(1)

  place(top + left, block(width: 100%, height: 100%)[
    #align(left + horizon)[
      #image(stem + ".svg", height: 100%, fit: "contain")
    ]

  ])
  place(top + right, text(size: 0.6em)[#pe-of-code(stem, start: start)])
  place(
    bottom + right,
    block(fill: white, inset: 0.1em, radius: 3pt)[#text(size: 0.8em)[
      #table(
        columns: header.len(),
        table.header(..header.map(cell => strong(cell))),
        ..rows.flatten(),
      )
    ]],
  )
}
#let H(x, y, r: 0.5cm) = place(
  top + left,
  dx: x * 1% - r,
  dy: y * 1% - r,
  circle(radius: r, stroke: 4pt + red),
)
#let T(x, y, r: 0.5cm, body) = place(
  top + left,
  dx: x * 1% - r,
  dy: y * 1% - r,
  body,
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

== What is BPMN?

#align(center)[#image(
  "./Buying-at-Amazon-Collaboration.webp",
  height: 85%,
)]

#place(bottom)[#text(fill: gray, size: 0.7em)[https://www.businessprocessincubator.com/content/amazon-fulfillment/]]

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

== The Vision - BPMD (#emph[BPM]N #emph[D]SL)

Good Ol' Textfiles.#pause Vim-ready.#pause I don't have a mouse.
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

== It's Still Broken

#grid(
  columns: (auto, auto),
  gutter: 1em,
  align: horizon,
  [
    2025
    #image("./unfinished_tool_1.jpg", height: 70%)
  ],
  [
    2026
    #image("./unfinished_tool_2.jpg", height: 70%)
  ],
)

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

= New Tooling

== Playground

#align(center)[#image("./playground.jpg", height: 85%)]

= Layout

== Sugiyama

#align(center + horizon)[
  #image("./sugiyama-phases.svg", width: 80%)
]

== Sugiyama for BPMN

joc p3.1

== Message Flows

#code-image("layout-mf-1")

== Message Flows & Import & Blackbox

#code-image("layout-mf-2")

== Import & Blackbox

#block(height: 83%)[
  #code-image("tjocall", width: 60%, columns: (12em, 1fr))
]

---

#block(height: 83%)[
  #code-image("tjocall-bb1", width: 60%, columns: (12em, 1fr))
]

---

#block(height: 83%)[
  #code-image("tjocall-bb2", width: 60%, columns: (12em, 1fr))
]

---

#block(height: 83%)[
  #code-image("tjocall-bb3", width: 60%, columns: (12em, 1fr))
]

---

#block(height: 83%)[
  #code-image("tjocall-bb4", width: 60%, columns: (12em, 1fr))
]


== Data Nodes

Talk about the strategy.

Move them into the next layer if possible.
Problem with funny inconsistency if the message flow comes in from inside - algorithm favors to throw the data node to the top, because it does not know whether there is enough room below-right to push the data node there and thus allow the message flow to come in straight. MAKE AN IMAGE FOR THAT

Mention that this "trick" works quite well in practice, because the room usually would not be used anyway (only for ending nodes or the message flow problem - actually could show ending nodes there as well)

== Gateway Outgoing Nodes ILP

Show the other paper which evaluated visual aesthetics around gateway nodes.

== Display Text Positioning

Grid and just brute forcing it. Could

== Positioning

= PE-BPMD In More Depth

== What is PE-BPMN?
#place(bottom)[
  #text(
    size: 0.6em,
    fill: gray,
  )[Pullonen, P., Tom, J., Matulevičius, R. et al. Privacy-enhanced BPMN: enabling data privacy analysis in business processes models. Softw Syst Model 18, 3235–3264 (2019). https://doi.org/10.1007/s10270-019-00718-z]
]

#grid(
  columns: (auto, auto),

  image("./pe-bpmn-paper-example.jpg", height: 60%),
  [
    #set text(size: 0.7em)
    (Modified by me:)
    #table(
      columns: 5,
      table.header([Participant], [Data 1], [Protected Data 1], [Data 2], [Result]),

      [Party 1], [V], [H], [], [V],
      [Party 2], [], [H], [V], [V],
      [Network], [], [H], [], [V],
    )
    #pause
    / H: "Hidden", access to the ciphertext only.
    / A: "Accessible", access to the ciphertext _and_ decryption keys (or similar).
    / V: "Visible", access to the plaintext.
  ],
)


#alternatives[][
  // The table shows that some data is visible which might should be protected.
  #H(95.85, 41.4)
][
  // This table is the thing I am interested in, and I want to show how to calculate it.
  // Because it is not as trivial as Toivo and I thought.
  #H(73, 40, r: 7cm)
]

== Toivo and Me about Visibility Table Generation (paraphrased, from memory)

/ Toivo: It's easy!
/ Armin: Trivial!
/ Toivo: Just a simple path traversal!
/ Armin: Praise the Lord!

#pause

#align(center + horizon)[*Gets complicated with nested protections.*]

== Why PE-BPMD?

#quote(
  block: true,
  attribution: [#text(
    fill: gray,
  )[Pullonen, P., Tom, J., Matulevičius, R. et al. Privacy-enhanced BPMN: enabling data privacy analysis in business processes models. Softw Syst Model 18, 3235–3264 (2019). https://doi.org/10.1007/s10270-019-00718-z]],
)[
  Modeling the querying system with details from the stakeholders’ business processes highlighted unforeseen (and unacceptable) data leakages.
]

== Where does PE-BPMD fit?

#let node(body, accent: false, height: 4em) = block(
  width: 100%,
  height: height,
  radius: 4pt,
  stroke: 0.8pt + if accent { blue } else { gray },
  fill: if accent { blue.lighten(90%) } else { luma(245) },
  inset: 8pt,
  align(center + horizon, body),
)

#grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  column-gutter: 0.0em,
  align: center + horizon,

  node[Security \ engineers],
  text(size: 1.5em)[↔],
  node(accent: true)[*PE-BPMN*],
  text(size: 1.5em)[↔],
  node[Business \ stakeholders],
)

#grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  column-gutter: 0.0em,
  align: center + horizon,

  node(
    height: 7em,
  )[In-depth Analysis of Protection Strategies (possibly using Proof Assistants#footnote[PE-BPMN is not a proof assistant])],
  text(size: 1.5em)[->],
  node(height: 7em, accent: true)[Higher-Level Solution Space Documentation],
  text(size: 1.5em)[->],
  node(height: 7em)[Evaluation],
)

== Plethora of Protections in PE-BPMN

#image("./pe-bpmn-tree.png")

== What is PE-BPMD?

#grid(
  columns: (1fr, 1fr),
  align: horizon,
  text(size: 0.34em)[#raw(read("./vistab-ex-6.bpmd"), lang: "bpmd", block: false)],
  [My interpretation of PE-BPMN stuffed into BPMD.],
)

---

+ `[pe-bpmd (secure-channel ...) (...) ...]`
+ `[pe-bpmd (tee-tasks ...) (...) ...]`
+ `[pe-bpmd (tee-lane ...) (...) ...]`
+ `[pe-bpmd (tee-pool ...) (...) ...]`
+ `[pe-bpmd (mpc-tasks ...) (...) ...]`
+ `[pe-bpmd (mpc-lane ...) (...) ...]`
+ `[pe-bpmd (mpc-pool ...) (...) ...]`

==

#diag-vistab("vistab-ex-1")
#pause
#H(35.55, 41)
#pause
#place(
  top + left,
  dx: 49%,
  dy: 37%,
  [#box(fill: white, inset: 0.3em)[V + H = V]],
)
#H(96.36, 84.7)


---

#diag-vistab("vistab-ex-2")
#pause
#H(96.35, 90.6, r: 0.7cm)
#H(11.25, 90.9, r: 1.0cm)

---

#diag-vistab("vistab-ex-3")
#pause
#align(center + horizon)[
  #box(fill: white, inset: 0.7em, stroke: black)[
    / P: "Physically accessible": Can be accessed with some physical hacking.
  ]
]

---

#diag-vistab("vistab-ex-3.2")
#H(84, 14, r: 1em)
#H(1.5, 96.7, r: 0.9em)

---

#diag-vistab("vistab-ex-3.3")
#H(85, 9.5, r: 0.8em)
#H(1.3, 96.9, r: 0.7em)

---

#diag-vistab("vistab-ex-3.4")

---

#diag-vistab("vistab-ex-4")

---

#diag-vistab("vistab-ex-5")
#alternatives[][
  #H(87, 10, r: 1.2em)
  #H(87, 54, r: 1.2em)
  #H(11.5, 22, r: 0.9em)
][
  #H(91, 13, r: 1.2em)
  #H(91, 67, r: 1.2em)
  #H(23.4, 22, r: 0.9em)
][]

---

#diag-vistab("vistab-ex-6")


== III: Visibility Table Cell for $e$, $d$

#table(
  columns: 4,
  table.header([Pool], [#highlight[Data 1]], [Data 2], [...]),
  [#highlight[User 1]], [#highlight[HHHA]], [HP], [...],
  [User 2], [V], [], [...],
  [Network], [HH], [HH], [...],
)
#pause
$C("User 1")("Data 1")$

---

#grid(
  columns: (auto, 1fr),
  column-gutter: 1em,
  row-gutter: 0.4em,
  $S$, [Set of PE-BPMD protections],
  $D$, [Set of data objects],
  $E$, [Set of entities (pools, protections, network)],
)

#v(0.8em)

$
  "DirectlyAccessibleData" & : E -> D -> cal(P)(S) \
        "SoftwareOperator" & : E -> cal(P)(S) \
     "TEEHardwareOperator" & : E -> cal(P)(S) \
   "TEEExternalRootAccess" & : E -> cal(P)(S) \
         "TEEVulnerableRV" & : E -> D -> cal(P)(S) \
$

---

#text(size: 0.9em)[
  $
         C(e)(d) & = "'V'" * (|"DirectlyAccessibleData"(e)(d)| * "'H'") \
    #pause#pause & + "'A'" * sum_(e' in "TEEExternalRootAccess"(e)) C(e')(d) \
          #pause & + "'P'" * sum_(e' in "TEEHardwareOperator"(e)) C(e')(d) \
          #pause & + "'H'" * sum_(e' in "SoftwareOperator"(e)) C(e')(d) \
          #pause & + "'A'" * sum_(e' in "TEEVulnerableRV"(e)) C(e')(d) \
          #pause & = "VHVHAPPAHV" + "VHVHAHV" "(for example)"
  $

  #only("2")[
    #place(bottom + left)[
      #image("./vistab-ex-2.svg", height: 79%)
    ]
    #place(center + horizon, dx: 2em)[
      #let data = csv("./vistab-ex-2.csv")
      #let header = data.first()
      #let rows = data.slice(1)
      #v(2cm)
      #table(
        columns: header.len(),
        table.header(..header.map(cell => strong(cell))),
        ..rows.flatten(),
      )
      $
        & C("User 3")("Data") \
        & = "'V'" * (|{"secchan1", "secchan2"}| * "'H'") = "VHH" \
        & C("User 1")("Data") \
        & = "'V'" * (|{}| * "'H'") = "V"
      $
    ]
  ]
]

---

#let ex(body) = text(size: 0.8em, fill: gray)[\= #body]

Normalization of $C(e)(d)$, for example: `VHVHAPPAH` -> `HHHP`
#pause
+ Sort by descending strength: H, P, A, V #ex("HHHPPAAVV")
+ Coalesce multiple PP... into one P #ex("HHHPAAVV") \
  #text(
    size: 0.7em,
  )[("hardware hacking" + "hardware hacking" = "hardware hacking")]
+ Coalesce multiple AA... into one A #ex("HHHPAVV") \
  #text(
    size: 0.7em,
  )[("easy software steps" + "easy software steps" = "easy software steps")]
+ Coalesce multiple VV... into one V #ex("HHHPAV") \
+ Coalesce PA into P #ex("HHHPV") \
  #text(
    size: 0.7em,
  )[("hardware hacking" + "easy software steps" = "hardware hacking")]
+ If V is not the only letter, remove it #ex("HHHP")

#text(size: 0.7em)[(Not implemented today: HA -> H? Same reasoning as for PA -> P)]

---

#text(size: 0.9em)[
  $
    C(e)(d) & = "VHVHAPPAHV" + "VHVHAHV" "(for example)" \
     #pause & = "HHHP" + "HHHA" "(normalization)" \
     #pause & = "HHHA" "(take the weakest)" \
  $
  #pause
  #table(
    columns: 4,
    table.header("Pool", "Data 1", "Data 2", "..."),
    [User 1], [HHHA], [], [],
    [User 2], [], [], [],
    [User 3], [], [], [],
  )

]

---
#text(size: 0.7em)[
  $
    "DirectlyAccessibleData" & : E -> D -> cal(P)(S) \
          "SoftwareOperator" & : E -> cal(P)(S) \
       "TEEHardwareOperator" & : E -> cal(P)(S) \
     "TEEExternalRootAccess" & : E -> cal(P)(S) \
           "TEEVulnerableRV" & : E -> D -> cal(P)(S) \
  $
  #pause
  #pe-of-code("vistab-ex-3")]

#alternatives[][
  #H(30, 23, r: 0.3em)
  #H(0.5, 66.6, r: 0.3em)
][
  #H(29, 29.6, r: 0.3em)
  #H(0.5, 71.2, r: 0.3em)
][
  #H(27, 36.6, r: 0.3em)
  #H(0.5, 61.6, r: 0.3em)
][
  #H(33, 43.8, r: 0.3em)
  #H(29.5, 76.6, r: 0.7em)
][
  #H(30, 16, r: 0.3em)
]

== Directly Accessible Data

#grid(
  columns: 3,
  gutter: 1em,
  align: horizon,
  image(width: 7em, "./df.pdf"), image(width: 7em, "./mf.pdf"), image("./nested-protections.svg"),
)

== Directly Accessible Data: #text(size: 0.8em)[Data Associations]

#let dad-da-slide(stem, body) = [

  #just-diag(stem, lower_padding: 2em)
  #place(right, dy: 1em)[
    #align(left)[
      #text(size: 1.0em)[
        Owner:
        + Lane or Pool, and
        + Pool for lane crossings.
      ]
    ]
  ]
  #pause
  #place(right + horizon, dy: 1em)[
    #text(size: 1.0em)[#body]
  ]
]

#dad-da-slide("dir-acc-d-df-1")[
  $"DirAccData"("Pool")("Data") = {{}, ...}$
]
---

#dad-da-slide("dir-acc-d-df-2")[
  $"DirAccData"("TEE")("Data") = {{}, ...}$
]

---

#dad-da-slide("dir-acc-d-df-3")[
  $
    "DirAccData"("MPC 1")("Data") & = {{}, ...} \
    "DirAccData"("MPC 2")("Data") & = {{}, ...} \
      "DirAccData"("TEE")("Data") & = {{}, ...}
  $
]

== Directly Accessible Data: #text(size: 0.8em)[Message Flows]

#just-diag("dir-acc-d-lane")
#place(top + right, dy: 1.5em, text(size: 0.6em)[#pe-of-code("dir-acc-d-lane")])
#pause
#T(12.75, 61.1)[
  #box[#circle(radius: 0.3em, stroke: 4pt + red)] #box(fill: white, inset: 0.2em)["Data": ${"tee1"}$]
]

#pause
#place(right + horizon, dy: 1.6em)[
  Seen by Lane, Pool, HW Op and SW Op
]
#pause
#place(bottom + right)[
  $
           "DirAccData"("TEE")("Data") & = {{"tee1"}, ...} \
       #pause
       "DirAccData"("Hetzner")("Data") & = {{"tee1"}, ...} \
    #pause
    "DirAccData"("Some Admin")("Data") & = {{"tee1"}, ...}
  $
]

== Directly Visible Data: `tee-tasks` and `mpc-tasks`

#align(center + horizon)[
  #image("./tasks-protection.pdf", height: 84%)
]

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
