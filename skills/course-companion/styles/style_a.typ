// Style A « Manuel » : texte étroit + grande marge pour les notes, un seul accent (rouge brique).
// Pour les cours à formules, démonstrations, calculs, schémas issus de vrais calculs.
// Utilisation :  #import "style_a.typ": *   puis   #show: doc.with(label: "Mon cours · Chapitre 1")
// Pour changer la couleur : modifier SEULEMENT la ligne « acc » ci-dessous.

#let paper = rgb("#FDFCF9")
#let ink = rgb("#1C1B19")
#let mid = rgb("#4A4843")
#let grey = rgb("#8A877F")
#let rule = rgb("#CFCBC2")
#let acc = rgb("#B23A26")

// Listes de repli : la première police trouvée est utilisée (Windows, puis macOS/Linux, puis polices intégrées à Typst).
#let serif = ("Georgia", "Libertinus Serif", "New Computer Modern")
#let sans = ("Bahnschrift", "Segoe UI", "Helvetica Neue", "Arial", "Liberation Sans", "DejaVu Sans")
#let mono = ("Consolas", "Menlo", "DejaVu Sans Mono")

#let W-main = 11.4cm
#let W-side = 5.2cm
#let GAP = 0.8cm

#let doc(label: "", lang: "fr", body) = {
  set page(
    paper: "a4", fill: paper,
    margin: (left: 2.0cm, right: 1.6cm, top: 1.9cm, bottom: 2.1cm),
    footer: context {
      if counter(page).get().first() > 1 {
        set text(font: sans, size: 7.4pt, fill: grey, tracking: 0.8pt)
        grid(columns: (1fr, auto), upper(label), counter(page).display())
      }
    },
  )
  set text(font: serif, size: 10pt, fill: ink, lang: lang, hyphenate: false)
  set par(leading: 0.7em, spacing: 1em, justify: false)
  set list(marker: [·], indent: 0pt, body-indent: 7pt, spacing: 0.55em)
  set enum(indent: 0pt, body-indent: 7pt, spacing: 0.55em)
  show math.equation: set text(size: 10.5pt)
  show raw: set text(font: mono)
  body
}

#let lab(body, c: grey) = text(font: sans, size: 7.4pt, fill: c, tracking: 0.9pt)[#upper(body)]
#let cap(body) = text(size: 8pt, fill: grey, style: "italic")[#body]
#let kw(body) = strong(body)

// Note de marge : filet fin, étiquette, texte petit.
#let note(label, body) = block(width: 100%, above: 0pt, below: 1em, breakable: false)[
  #line(length: 100%, stroke: 0.5pt + rule)
  #v(3pt)
  #lab(label)
  #v(2pt)
  #text(size: 8.5pt, fill: mid)[#body]
]

// Grand chiffre typographique avec sa légende.
#let pull(num, caption) = block(width: 100%, above: 0pt, below: 1em, breakable: false)[
  #line(length: 100%, stroke: 0.5pt + rule)
  #v(2pt)
  #text(size: 30pt, fill: acc)[#num]
  #v(-4pt)
  #text(size: 8.5pt, style: "italic", fill: mid)[#caption]
]

// Un bloc de texte (à gauche) et sa note de marge (à droite, facultative).
#let sect(main, side: none) = block(width: 100%, breakable: false, grid(columns: (W-main, W-side), column-gutter: GAP, align: top, main, if side == none { [] } else { side }))

// Titre de section : numéro clair, titre gras, ESSENTIEL (accent) ou FACULTATIF (gris).
#let sec(n, title, lead, kind: "essentiel") = {
  v(1.4em, weak: true)
  block(width: 100%, sticky: true, breakable: false)[
    #line(length: 100%, stroke: 0.9pt + ink)
    #v(6pt)
    #grid(columns: (1.7cm, W-main - 1.7cm, W-side), column-gutter: (0pt, GAP), align: top,
      text(size: 38pt, fill: rule)[#n],
      [#lab(if kind == "essentiel" { "Essentiel" } else { "Facultatif" }, c: if kind == "essentiel" { acc } else { grey }) \ #v(2pt) #text(size: 17pt, weight: "bold")[#title] \ #v(3pt) #text(size: 10.5pt, style: "italic", fill: mid)[#lead]],
      [],
    )
  ]
  v(0.6em)
}

// Première page : étiquettes, grand titre, chapeau.
#let titre(kicker, title, lead) = {
  grid(columns: (1fr, auto), lab(kicker), [])
  v(0.25cm)
  line(length: 100%, stroke: 0.9pt + ink)
  v(0.7cm)
  block(width: 100%)[
    #set par(leading: 0.42em)
    #text(size: 30pt, weight: "bold")[#title]
  ]
  v(0.25cm)
  block(width: 14.5cm)[#text(size: 11.5pt, style: "italic", fill: mid)[#lead]]
  v(0.5cm)
}

// Une étape numérotée d'une méthode.
#let etape(n, title, body) = block(width: 100%, above: 0.9em, below: 0.9em, breakable: false,
  grid(columns: (0.9cm, 1fr), text(font: sans, size: 11pt, fill: acc)[#n], [*#title* \ #body]))

// Tableau à filets fins, sans fond.
#let book(cols, header, ..cells) = {
  let n = cols.len()
  let rows = calc.div-euclid(cells.pos().len(), n)
  table(
    columns: cols, align: left + top, inset: (x: 4pt, y: 6pt),
    stroke: (x, y) => if y == 0 { (top: 0.9pt + ink, bottom: 0.5pt + ink) } else if y == rows { (bottom: 0.9pt + ink) } else { (bottom: 0.3pt + rule) },
    ..header.map(h => text(font: sans, size: 7.2pt, tracking: 0.7pt, fill: mid)[#upper(h)]),
    ..cells.pos(),
  )
}
