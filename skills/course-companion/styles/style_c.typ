// Style C « Revue » : page de magazine, texte justifié, grand titre, filets doubles, citations mises en valeur.
// Pour les cours de texte, de concepts et de cas (gestion, sciences humaines, droit, économie).
// Même interface que les styles A, B et D. Couleur : modifier SEULEMENT la ligne « acc ».

#let paper = rgb("#FBF8F2")
#let ink = rgb("#211F1C")
#let mid = rgb("#55524B")
#let grey = rgb("#8D897F")
#let rule = rgb("#D9D3C6")
#let acc = rgb("#2C5F4A")

#let serif = ("Garamond", "EB Garamond", "Georgia", "Libertinus Serif", "New Computer Modern")
#let sans = ("Corbel", "Segoe UI", "Helvetica Neue", "Arial", "Liberation Sans", "DejaVu Sans")
#let mono = ("Consolas", "Menlo", "DejaVu Sans Mono")

#let doc(label: "", lang: "fr", body) = {
  set page(
    paper: "a4", fill: paper,
    margin: (left: 2.1cm, right: 2.1cm, top: 2.2cm, bottom: 2.1cm),
    header: context {
      set text(font: sans, size: 7.2pt, fill: grey, tracking: 0.14em)
      grid(columns: (1fr, auto), upper(label), [])
    },
    footer: context align(center, text(font: sans, size: 8pt, fill: grey)[· #counter(page).display() ·]),
  )
  set text(font: serif, size: 10.8pt, fill: ink, lang: lang)
  set par(leading: 0.6em, spacing: 0.75em, justify: true)
  set list(marker: [·], indent: 0pt, body-indent: 7pt)
  show raw: set text(font: mono, size: 9.6pt)
  body
}

#let lab(body, c: acc) = text(font: sans, size: 7.4pt, weight: "bold", tracking: 0.15em, fill: c)[#upper(body)]
#let cap(body) = text(font: sans, size: 8pt, fill: grey, style: "italic")[#body]
#let kw(body) = text(weight: "bold", fill: acc)[#body]
#let dbl = { line(length: 100%, stroke: 1.3pt + ink); v(-5.4pt); line(length: 100%, stroke: 0.4pt + ink) }

// Note : encadrée entre deux filets, en italique.
#let note(label, body) = block(width: 100%, above: 0.2em, below: 0.9em, breakable: false,
  inset: (x: 0.9cm, y: 6pt), stroke: (top: 0.5pt + rule, bottom: 0.5pt + rule))[
  #set par(justify: false)
  #lab(label) \
  #v(2pt)
  #text(size: 9.6pt, style: "italic", fill: mid)[#body]
]

#let pull(num, caption) = block(width: 100%, above: 0.2em, below: 0.9em, breakable: false,
  inset: (x: 0.9cm, y: 6pt), stroke: (top: 0.5pt + rule, bottom: 0.5pt + rule))[
  #set par(justify: false)
  #text(size: 34pt, style: "italic", fill: acc)[#num]
  #h(0.4cm)
  #text(size: 9.6pt, style: "italic", fill: mid)[#caption]
]

// Texte (pleine largeur) puis note (encadrée, en retrait).
#let sect(main, side: none) = block(width: 100%, breakable: true)[
  #main
  #if side != none { v(0.2cm); side }
]

#let sec(n, title, lead, kind: "essentiel") = {
  v(0.55cm, weak: true)
  block(width: 100%, sticky: true, breakable: false)[
    #lab(if kind == "essentiel" { n + " · Essentiel" } else { n + " · Facultatif" }, c: if kind == "essentiel" { acc } else { grey })
    #v(1pt)
    #text(size: 19pt, weight: "bold")[#title]
    #v(2pt)
    #text(size: 12pt, style: "italic", fill: mid)[#lead]
  ]
  v(0.2cm)
}

#let titre(kicker, title, lead) = {
  lab(kicker)
  v(3pt)
  block(width: 100%)[
    #set par(justify: false)
    #text(size: 33pt, weight: "bold", tracking: -0.01em)[#title]
    #v(2pt)
    #text(size: 13.4pt, style: "italic", fill: mid)[#lead]
  ]
  v(0.45cm)
  dbl
  v(0.5cm)
}

#let etape(n, title, body) = block(width: 100%, above: 0.9em, below: 0.9em, breakable: false,
  grid(columns: (1cm, 1fr), text(size: 20pt, style: "italic", fill: acc)[#n], [#kw[#title] \ #body]))

#let book(cols, header, ..cells) = {
  let n = cols.len()
  let rows = calc.div-euclid(cells.pos().len(), n)
  set par(justify: false)
  table(
    columns: cols, align: left + top, inset: (x: 5pt, y: 5pt),
    stroke: (x, y) => if y == 0 { (top: 1pt + ink, bottom: 0.5pt + ink) } else if y == rows { (bottom: 1pt + ink) } else { (bottom: 0.3pt + rule) },
    ..header.map(h => text(font: sans, size: 7.4pt, weight: "bold", tracking: 0.1em, fill: acc)[#upper(h)]),
    ..cells.pos(),
  )
}
