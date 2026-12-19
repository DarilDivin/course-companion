// Style D « Fiche technique » : fiche de spécifications, bandeau de références, règles numérotées, mots clés surlignés.
// Pour les cours structurés et techniques (systèmes, réseaux, sécurité, bases de données).
// Même interface que les styles A, B et C. Couleur : modifier SEULEMENT la ligne « acc » (ocre : texte des étiquettes, surlignage clair).

#let paper = rgb("#FDFDFB")
#let ink = rgb("#131313")
#let mid = rgb("#4C4C48")
#let grey = rgb("#868680")
#let rule = rgb("#D8D8D1")
#let acc = rgb("#8A5F00")
#let hlc = acc.lighten(78%)

#let serif = ("Segoe UI", "Helvetica Neue", "Arial", "Liberation Sans", "DejaVu Sans", "Libertinus Serif")
#let sans = serif
#let mono = ("Consolas", "Menlo", "DejaVu Sans Mono")

#let doc(label: "", lang: "fr", body) = {
  set page(paper: "a4", fill: paper,
    margin: (left: 1.9cm, right: 1.9cm, top: 1.8cm, bottom: 1.8cm),
    footer: context {
      set text(font: mono, size: 6.8pt, fill: grey)
      grid(columns: (1fr, auto), upper(label), [#counter(page).display() / #counter(page).final().first()])
    })
  set text(font: sans, size: 9.2pt, fill: ink, lang: lang)
  set par(leading: 0.58em, spacing: 0.7em)
  set list(marker: [·], indent: 0pt, body-indent: 6pt)
  show raw: set text(font: mono, size: 8.4pt)
  body
}

#let lab(body, c: grey) = text(font: mono, size: 6.4pt, tracking: 0.08em, fill: c)[#upper(body)]
#let cap(body) = text(font: mono, size: 7pt, fill: grey)[#body]
#let kw(body) = highlight(fill: hlc, extent: 0.6pt)[#body]

// Bandeau de références en tête de fiche.
#let meta(ref, cours, chap, etat) = table(
  columns: (2.3cm, 1fr, 4.6cm, 2.2cm), inset: (x: 5pt, y: 4pt),
  stroke: (x, y) => (top: 1.2pt + ink, bottom: 0.5pt + ink, left: if x > 0 { 0.4pt + rule }),
  ..((("réf.", ref), ("cours", cours), ("chapitre", chap), ("état", etat)).map(p => [#lab(p.at(0)) \ #text(size: 8.4pt, weight: "semibold")[#p.at(1)]])),
)

// Note : colonne de droite, filet à gauche.
#let note(label, body) = block(width: 100%, above: 0pt, below: 0.4cm, breakable: false,
  inset: (left: 6pt), stroke: (left: 1.2pt + acc))[
  #lab(label, c: acc) \
  #v(1pt)
  #text(size: 8pt, fill: mid)[#body]
]

#let pull(num, caption) = block(width: 100%, above: 0pt, below: 0.4cm, breakable: false,
  inset: (left: 6pt), stroke: (left: 1.2pt + acc))[
  #text(font: mono, size: 22pt, weight: "bold")[#num] \
  #text(size: 8pt, fill: mid)[#caption]
]

#let sect(main, side: none) = block(width: 100%, above: 0.2cm, below: 0.1cm, breakable: false,
  grid(columns: (1fr, 4.6cm), column-gutter: 0.6cm, align: top, main, if side == none { [] } else { side }))

#let sec(n, title, lead, kind: "essentiel") = {
  v(0.3cm, weak: true)
  line(length: 100%, stroke: 0.5pt + ink)
  v(-2pt)
  block(width: 100%, sticky: true, breakable: false,
    grid(columns: (1cm, 1fr, 2cm), align: horizon,
      text(font: mono, size: 7.4pt, fill: acc, weight: "bold")[#n],
      [#text(weight: "semibold", size: 10.4pt)[#title] #h(0.4em) #text(fill: mid)[#lead]],
      align(right, lab(if kind == "essentiel" { "essentiel" } else { "facultatif" }, c: if kind == "essentiel" { acc } else { grey }))))
  v(0.1cm)
}

#let titre(kicker, title, lead) = {
  lab(kicker)
  v(0.2cm)
  text(size: 25pt, weight: "semibold", tracking: -0.015em)[#title]
  v(-2pt)
  text(size: 11pt, fill: mid)[#lead]
  v(0.3cm)
}

// Règle ou étape numérotée.
#let etape(n, title, body) = block(width: 100%, above: 0.9em, below: 0.9em, breakable: false,
  grid(columns: (1cm, 1fr), text(font: mono, size: 8pt, fill: acc, weight: "bold")[#n], [*#title* \ #body]))

#let book(cols, header, ..cells) = {
  let n = cols.len()
  let rows = calc.div-euclid(cells.pos().len(), n)
  table(
    columns: cols, align: left + top, inset: (x: 4pt, y: 4.5pt),
    stroke: (x, y) => if y == 0 { (top: 1.2pt + ink, bottom: 0.5pt + ink) } else if y == rows { (bottom: 1.2pt + ink) } else { (bottom: 0.3pt + rule) },
    ..header.map(h => lab(h)),
    ..cells.pos(),
  )
}
