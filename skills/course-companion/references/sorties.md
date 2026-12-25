# Sorties : fabriquer le document

## Choisir la forme

La forme vient de `resume` dans `profil.toml` : `pdf-typst`, `markdown` ou `word`. La valeur `images` désigne le cours en images, voir `cours-en-images.md`. Si Typst est absent alors que `pdf-typst` est demandé : le dire, proposer l'installation, et en attendant produire le Markdown (même structure).

## PDF avec Typst

### Installer Typst (une fois)

- Windows : `winget install --id Typst.Typst`
- macOS : `brew install typst`
- Autres : `cargo install --locked typst-cli`, ou les binaires sur https://github.com/typst/typst/releases
- Avec Python : `pip install typst` (module qui embarque le compilateur, sans commande `typst`).

### Les styles

Les quatre fichiers sont dans `_Modeles/styles/` (copiés à l'installation depuis `<skill>/styles/`). Même interface :

| Élément | Rôle |
|---|---|
| `#show: doc.with(label: "Cours · Chapitre")` | page, polices, pied de page |
| `#titre(kicker, titre, chapeau)` | début de document |
| `#sec(n, titre, chapeau, kind: "essentiel")` | titre de section ; `kind: "facultatif"` pour le facultatif |
| `#sect(texte, side: note(...))` | un bloc de texte et sa note |
| `#note(étiquette, texte)` | note de marge ou encadrée |
| `#pull(chiffre, légende)` | grand chiffre mis en valeur |
| `#book(colonnes, en-têtes, ..cellules)` | tableau à filets fins |
| `#etape(n, titre, texte)` | étape numérotée d'une méthode |
| `#kw[mot]`, `#lab[étiquette]`, `#cap[légende]` | mot clé, étiquette, légende |

Le style D ajoute `#meta(réf, cours, chapitre, état)` : un bandeau de références. Les variables `acc`, `ink`, `mid`, `grey`, `rule` sont disponibles dans tous les styles.

Un document commence par `#import "/_Modeles/styles/style_b.typ": *` (le `/` initial part de la racine du projet, voir plus bas). Changer de style = changer cette ligne. Le style d'un cours est écrit dans son fichier d'instructions.

Règles de design, valables pour tout nouveau style : une seule couleur d'accent ; pas de cartes à barre colorée, pas de bandeaux pleins, pas de code couleur par catégorie. Les figures sortent de calculs réels.

### Polices

Les styles utilisent des listes de polices avec repli : la première trouvée sur l'ordinateur est employée (Georgia, Cambria, Segoe UI, Consolas sous Windows ; Helvetica Neue, Menlo sur macOS ; Liberation, DejaVu sur Linux), sinon les polices embarquées de Typst. Aucune police n'est fournie avec le skill. Le rendu change légèrement d'un système à l'autre, la structure reste la même. Pour imposer des polices : `--font-path`.

### Compiler

Depuis la racine du dossier de cours :

```
python <skill>/scripts/compile_pdf.py "<Cours>/Résumés/_source/Resume_Ch1.typ" -o "<Cours>/Résumés/Ch1_Titre.pdf"
```

Le script utilise la commande `typst` si elle existe, sinon le module Python `typst`. La racine du projet est le dossier qui contient `profil.toml`. Équivalent direct avec la CLI : `typst compile --root <racine> source.typ sortie.pdf`.

Organisation d'un cours : un dossier `Résumés/_source/` avec un fichier `.typ` par chapitre, le script de calcul `donnees_*.py` et son `donnees.typ`, un dossier `fig/`. Dans le document, lire les données avec `#import "donnees.typ": *`. Les images se chargent avec `image("fig/nom.svg")`.

### Vérifier le rendu (obligatoire)

1. Convertir le PDF en images : `pdftoppm -r 80 -png fichier.pdf page` (outil Poppler), ou, en Python, `typst.compile(..., format="png", ppi=80)`.
2. Regarder chaque page : texte coupé, chevauchements, notes orphelines, page presque vide, tableau qui déborde, figure illisible, étiquette essentiel ou facultatif manquante.
3. Corriger, recompiler, recommencer. Ne livrer qu'un PDF dont toutes les pages ont été regardées.
4. Dire à l'étudiant ce qui n'a pas pu être vérifié (police de remplacement, formule non rendue).

## Repli Markdown

Même contenu, même ordre : titre, « à retenir », sections numérotées avec l'étiquette **Essentiel** ou **Facultatif**, notes en citations (`>`), tableaux Markdown, chiffres issus du même script de calcul (le script écrit alors un fichier Markdown ou JSON au lieu de `donnees.typ`). Voir `modeles/exemple/exemple.md`. Les formules s'écrivent en texte simple ou en LaTeX entre `$`.

## Repli Word

Écrire d'abord le Markdown, puis le convertir : `pandoc fichier.md -o fichier.docx` si Pandoc est installé. Sinon, utiliser l'outil de documents Word de l'outil en cours. Les styles Typst ne s'appliquent pas à Word : garder des titres, des listes et des tableaux simples.

## Aide-mémoire imprimable

Pour un examen à documents autorisés : une feuille A4 recto verso, organisée par type d'exercice (« si l'énoncé dit X, alors méthode Y »), formules et pièges. Même interface de styles, texte plus petit, pas de figure décorative. Vérifier à l'impression : lisible à taille réelle.
