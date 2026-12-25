# Mode 1 : installer (onboarding)

But : poser quelques questions, écrire `profil.toml`, créer l'arborescence. Quinze minutes au plus. L'étudiant peut répondre « par défaut » à n'importe quelle question.

## Avant de poser les questions

1. Demander dans quel dossier créer l'espace de cours (la racine). Il doit être vide ou ne contenir que des cours. Ne pas utiliser un dossier qui contient d'autres projets.
2. Vérifier ce qui est disponible : `python --version` (3.11 ou plus), `typst --version` (ou `python -c "import typst"`). Si Typst manque, le dire tout de suite et proposer l'installation (voir `sorties.md`). Ne pas bloquer : le repli Markdown existe.
3. Si `profil.toml` existe déjà : le lire, montrer les réglages actuels, demander ce qui change. Ne jamais recréer l'espace de zéro.

## Les questions

Les poser dans un seul message, numérotées, chacune avec sa valeur par défaut en premier. Accepter des réponses courtes.

1. **Langue** des explications et des fichiers : `fr` (défaut) ou `en`. Autre langue : choisir la plus proche pour les modèles, et demander à l'étudiant de préciser la langue de réponse. Elle sera notée dans le profil, dans un commentaire.
2. **Niveau** : `debutant` (défaut : tout depuis le début), `intermediaire` (rappels brefs), `avance` (droit au nouveau). Peut être précisé par cours, à l'oral : « je débute en X mais j'ai des bases en Y ». Noter alors le niveau du cours dans son fichier d'instructions.
3. **Façon d'expliquer** : `exemple-puis-methode` (défaut), `definition-puis-exemple`, `pas-a-pas`. Donner une phrase d'exemple de chacune sur un même sujet pour que l'étudiant choisisse.
4. **Forme des résumés** : `pdf-typst` (défaut, le plus beau), `images` (cours pas à pas, une image par idée ; PDF, demande matplotlib), `markdown` (aucun outil à installer), `word` (.docx).
5. **Style de présentation** : proposer A, B, C ou D, avec la description ci-dessous, et proposer de générer l'exemple dans chaque style pour les comparer (`compile_pdf.py` sur `modeles/exemple/exemple.typ`). Un style par défaut, plus un style par cours si l'étudiant veut les distinguer. Option « mon style » : un des quatre avec la couleur d'accent de l'étudiant (une seule couleur, hexadécimale, champ `accent`).
6. **Noms des sous-dossiers** de chaque cours : par défaut `Supports`, `Résumés`, `Fiches`, `Entraînement` (en anglais : `Materials`, `Summaries`, `Cheatsheets`, `Practice`). Demander seulement s'il veut d'autres noms.
7. **Outil utilisé** : `claude-code`, `codex`, `chatgpt`, `autre` (plusieurs possibles). Cela décide des fichiers d'instructions écrits : `CLAUDE.md` (claude-code), `AGENTS.md` (codex et autre), `INSTRUCTIONS_A_COLLER.md` (chatgpt, à coller dans un Projet ChatGPT).
8. **Les cours** : la liste des noms. Pour chacun, facultativement, la date de l'examen et son format s'il les connaît. Ces informations vont dans le `CLAUDE.md` du cours, jamais devinées. Si l'étudiant ne sait pas : « inconnu ».

### Les quatre styles

| Style | Pour quels cours | Ce qui le distingue | Accent par défaut |
|---|---|---|---|
| A. Manuel | cours à formules, démonstrations, calculs, schémas | texte étroit, grande marge à droite pour les notes, chiffres typographiques | rouge brique |
| B. Carnet de méthode | cours où l'on résout des exercices (algorithmique, programmation, logique) | marge gauche de repères, recettes en étapes, tableaux de calcul | bleu encre |
| C. Revue | cours de texte, de concepts et de cas (gestion, sciences humaines, droit) | page de magazine, texte justifié, filets doubles, citations mises en valeur | vert forêt |
| D. Fiche technique | cours structurés et techniques (systèmes, réseaux, sécurité, bases de données) | bandeau de références, règles numérotées, mots clés surlignés, code et résultats | ocre |

Chaque style n'a qu'UNE couleur d'accent, sans cartes à barre colorée ni bandeaux pleins. Les quatre ont la même interface : un contenu écrit pour l'un se change d'un style à un autre en changeant la ligne d'import.

## Écrire le profil et créer l'arborescence

1. Écrire `<racine>/profil.toml` à partir de `modeles/profil.exemple.toml` et des réponses. Garder les commentaires utiles.
2. Simuler : `python <skill>/scripts/init_workspace.py --profil <racine>/profil.toml --dry-run`. Montrer la liste à l'étudiant.
3. Créer : même commande sans `--dry-run`. Le script n'écrase jamais un fichier existant : il le signale.
4. Résultat attendu :

```
<racine>/
  profil.toml
  CLAUDE.md et/ou AGENTS.md           instructions générales
  PLANNING.md                         une ligne par cours, cases inconnues = ?
  00 - Comment travailler.md          mode d'emploi d'une page
  _Modeles/styles/style_a.typ ... d   les quatre styles
  <Cours 1>/
    CLAUDE.md et/ou AGENTS.md         examen « inconnu » par défaut
    SUIVI.md
    Supports/  Résumés/(_source/)  Fiches/  Entraînement/
  <Cours 2>/ ...
```

5. Compléter les fichiers de cours avec ce que l'étudiant a dit (format d'examen, date, enseignant), en citant la source de chaque information. Le reste reste « inconnu ».
6. Dire à l'étudiant : où déposer ses supports (dans le dossier des supports de chaque cours, sans les renommer), comment ouvrir une conversation par cours (ouvrir l'outil dans le dossier du cours), et la phrase de départ de `00 - Comment travailler.md`.

## Ajouter un cours plus tard

Ajouter un bloc `[[cours]]` dans `profil.toml`, relancer `init_workspace.py` : seuls les éléments manquants sont créés. Puis ajouter une ligne dans `PLANNING.md` (le script ne modifie pas un `PLANNING.md` existant).

## Changer de style ou de couleur

Changer `style` (défaut ou d'un cours) dans `profil.toml` et dans le fichier d'instructions du cours. Pour une nouvelle couleur : modifier la ligne `#let acc = rgb("...")` en haut des fichiers de `_Modeles/styles/`.

## Un nouveau style

Si l'étudiant veut un style qui n'existe pas : en proposer un, le montrer sous forme d'essai PDF, et ne l'utiliser qu'après sa validation. Même exigence : une seule couleur d'accent, aucune carte à barre colorée, aucun bandeau plein, rendu vérifié page par page.

## Outil sans accès aux dossiers (ChatGPT)

Dans ce cas, l'arborescence et les scripts ne tournent pas : l'étudiant les crée à la main ou lance le script lui-même, puis colle `INSTRUCTIONS_A_COLLER.md` dans un Projet ChatGPT. À chaque conversation, il joint le cours (PDF) et le `SUIVI.md` du cours, et colle le nouveau `SUIVI.md` en fin de séance. Le dire clairement à l'étudiant : c'est moins fiable que la mémoire par fichiers.
