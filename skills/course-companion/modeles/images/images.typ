// Gabarit « cours en images » : la figure passe avant l'explication. Copier à côté du fichier du chapitre.
// Changer de couleur et de polices : changer le style importé ci-dessous (style_a à style_d).
#import "/_Modeles/styles/style_a.typ": paper, ink, mid, grey, rule, acc, serif, sans, mono, lab

#let doc(court, body, lang: "fr") = {
  set page(paper: "a4", fill: paper, margin: (left: 1.8cm, right: 1.8cm, top: 1.6cm, bottom: 1.7cm),
    footer: context { set text(font: sans, size: 8pt, fill: grey, tracking: 0.6pt); grid(columns: (1fr, auto), upper(court), counter(page).display()) })
  set text(font: serif, size: 11.5pt, fill: ink, lang: lang, hyphenate: false)
  set par(leading: 0.72em, spacing: 1.05em)
  set list(marker: [–], body-indent: 7pt, spacing: 0.65em)
  set enum(body-indent: 7pt, spacing: 0.65em)
  show math.equation: set text(size: 12pt)
  show math.equation.where(block: false): box
  body
}
#let partie(n, titre) = block(width: 100%, above: 0pt, below: 1em, sticky: true)[
  #line(length: 100%, stroke: 0.9pt + ink) #v(3pt) #lab([Partie #n]) #h(6pt) #text(font: sans, size: 10pt)[#titre]]
#let question(body) = block(width: 100%, above: 1.6em, below: 1.35em, sticky: true)[#show math.equation: set text(size: 19pt); #text(size: 18pt, weight: "bold")[#body]]
#let txt(body) = block(width: 16.2cm, body)
#let intro(body) = block(width: 16.2cm, breakable: false, sticky: true, body) // texte qui annonce la figure suivante
#let fig(n) = block(width: 100%, above: 1.1em, below: 1.1em, breakable: false, image("fig/" + n + ".svg", width: 100%))
#let calcul(body) = block(width: 100%, above: 1em, below: 1em, breakable: false, align(center, body))
#let piege(titre, body) = block(width: 100%, above: 1.2em, below: 1em, breakable: false, stroke: (top: 0.5pt + rule, bottom: 0.5pt + rule), inset: (y: 8pt),
  grid(columns: (2.9cm, 1fr), column-gutter: 0.5cm, [#v(2pt) #lab(titre)], text(size: 10.5pt, body)))
#let resume(body) = block(width: 100%, above: 1.4em, below: 0pt, breakable: false, stroke: (top: 0.9pt + ink), inset: (top: 9pt))[
  #text(size: 14pt, weight: "bold")[En résumé] #v(3pt) #body]
