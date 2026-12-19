// Style B « Carnet de méthode » : marge gauche de repères, texte large à droite, recettes en étapes, tableaux de calcul.
// Pour les cours où l'on résout des exercices (algorithmique, programmation, logique, calcul).
// Même interface que les styles A, C et D. Couleur : modifier SEULEMENT la ligne « acc ».

#let paper = rgb("#F8F9FA")
#let ink = rgb("#15181D")
#let mid = rgb("#465062")
#let grey = rgb("#7B8494")
#let rule = rgb("#D3D9E1")
#let acc = rgb("#1F4E8C")
#let tint = acc.lighten(88%)

#let serif = ("Cambria", "Georgia", "Libertinus Serif", "New Computer Modern")
#let sans = ("Segoe UI", "Bahnschrift", "Helvetica Neue", "Arial", "Liberation Sans", "DejaVu Sans")
#let mono = ("Consolas", "Menlo", "DejaVu Sans Mono")

#let GUT = 3.2cm

#let doc(label: "", lang: "fr", body) = {
  set page(
    paper: "a4", fill: paper,
    margin: (left: 2cm, right: 2cm, top: 2.3cm, bottom: 2.1cm),
    header: context {
      set text(font: sans, size: 6.8pt, fill: grey, tracking: 0.12em)
      grid(columns: (1fr, auto), upper(label), [])
      v(-4pt)
      line(length: 100%, stroke: 0.5pt + rule)
    },
    footer: context {
      set text(font: sans, size: 7pt, fill: grey)
      grid(columns: (1fr, auto), [], [#counter(page).display() / #counter(page).final().first()])
    },
  )
  set text(font: serif, size: 10.3pt, fill: ink, lang: lang)
  set par(leading: 0.64em, spacing: 0.85em)
  set strong(delta: 200)
  set list(marker: [·], indent: 0pt, body-indent: 7pt)
  show raw: set text(font: mono, size: 9.2pt)
  body
}

#let lab(body, c: grey) = text(font: sans, size: 6.8pt, weight: "semibold", tracking: 0.13em, fill: c)[#upper(body)]
#let cap(body) = text(font: sans, size: 7.6pt, fill: grey)[#body]
#let kw(body) = text(font: mono, size: 9.2pt, weight: "bold", fill: acc)[#body]

// Note : va dans la marge gauche.
#let note(label, body) = block(width: 100%, above: 0pt, below: 0.35cm, breakable: false)[
  #lab(label) \
  #v(2pt)
  #text(font: sans, size: 8pt, fill: mid)[#body]
]

// Grand chiffre avec sa légende (dans la marge gauche).
#let pull(num, caption) = block(width: 100%, above: 0pt, below: 0.35cm, breakable: false)[
  #text(font: sans, size: 19pt, weight: "light", fill: acc)[#num] \
  #text(font: sans, size: 8pt, fill: mid)[#caption]
]

// Repères à gauche (side), texte large à droite (main).
#let sect(main, side: none) = block(width: 100%, above: 0.5cm, below: 0.1cm, breakable: false,
  grid(columns: (GUT, 1fr), column-gutter: 0.6cm, align: top, if side == none { [] } else { side }, main))

#let sec(n, title, lead, kind: "essentiel") = {
  v(0.6cm, weak: true)
  line(length: 100%, stroke: 0.9pt + ink)
  v(6pt)
  block(width: 100%, sticky: true, breakable: false,
    grid(columns: (GUT, 1fr), column-gutter: 0.6cm, align: top,
      [#lab(if kind == "essentiel" { "Essentiel" } else { "Facultatif" }, c: if kind == "essentiel" { acc } else { grey }) \ #v(2pt) #text(font: sans, size: 24pt, weight: "light", fill: acc)[#n]],
      [#text(size: 17pt, weight: "bold")[#title] \ #v(3pt) #text(size: 10.5pt, style: "italic", fill: mid)[#lead]]))
  v(0.2cm)
}

#let titre(kicker, title, lead) = {
  grid(columns: (GUT, 1fr), column-gutter: 0.6cm,
    lab(kicker, c: acc),
    [
      #text(size: 25pt, weight: "bold", tracking: -0.01em)[#title]
      #v(4pt)
      #text(size: 11.5pt, style: "italic", fill: mid)[#lead]
    ])
  v(0.5cm)
}

#let etape(n, title, body) = block(width: 100%, above: 0.9em, below: 0.9em, breakable: false,
  grid(columns: (0.85cm, 1fr), text(font: sans, size: 11pt, weight: "semibold", fill: acc)[#n], [*#title* \ #body]))

// Tableau de calcul : en-tête teinté, filets fins.
#let book(cols, header, ..cells) = {
  let n = cols.len()
  let rows = calc.div-euclid(cells.pos().len(), n)
  table(
    columns: cols, align: left + top, inset: (x: 5pt, y: 5pt),
    fill: (x, y) => if y == 0 { tint } else { none },
    stroke: (x, y) => if y == rows { (bottom: 0.8pt + ink) } else { (bottom: 0.3pt + rule) },
    ..header.map(h => text(font: sans, size: 7.4pt, weight: "semibold", tracking: 0.08em, fill: mid)[#upper(h)]),
    ..cells.pos(),
  )
}
