---
name: course-companion
description: "Organise les cours d'un étudiant et l'aide à les comprendre depuis zéro. Trois modes : (1) installer, un court questionnaire (langue, niveau, façon d'expliquer, style de présentation, outil) qui écrit un profil et crée un dossier par cours avec instructions, SUIVI.md et PLANNING.md ; (2) expliquer et résumer un cours, en phrases simples, essentiel séparé du facultatif, chiffres vérifiés par calcul, sortie PDF Typst en 4 styles (repli Markdown ou Word) ; (3) point de la semaine, qui lit les SUIVI.md, met PLANNING.md à jour et classe échéances et priorités. À utiliser pour « organiser mes cours », « résume ce chapitre », « explique-moi depuis le début », « prépare mes révisions », « fais le point de la semaine ». Sets up a per-course study workspace, explains and summarizes course material from scratch, and runs a weekly review."
---

# Course Companion

Méthode de travail pour un étudiant qui prépare des examens : un dossier par cours, une conversation par dossier, l'état du travail écrit dans des fichiers, des explications depuis zéro dont les chiffres sont vérifiés.

`<skill>` désigne le dossier qui contient ce fichier. Les scripts sont dans `<skill>/scripts/`. Ils n'utilisent que Python (3.11 ou plus récent) et sa bibliothèque standard, sauf la compilation PDF qui demande Typst.

## Quel mode ?

1. Chercher `profil.toml` dans le dossier courant, puis dans ses parents.
2. **Pas de profil, ou l'étudiant veut installer, ajouter un cours ou changer ses réglages** : mode 1, lire `references/onboarding.md`.
3. **L'étudiant donne un cours, un chapitre, un TD, des annales à expliquer, résumer ou travailler** : mode 2, lire `references/explication.md`, puis `references/sorties.md` pour fabriquer le document. Pour un « cours en images » (pas à pas, une image par idée), lire `references/cours-en-images.md`.
4. **L'étudiant demande le point de la semaine, les priorités, le planning, ou ouvre la conversation à la racine** : mode 3, lire `references/point-semaine.md`.

Quand l'étudiant ne dit pas lequel : proposer les trois en une phrase et lui laisser choisir.

## Règles qui valent dans les trois modes

Ces règles viennent de la pratique d'un étudiant qui les a affinées sur huit cours. Ne pas les assouplir.

- **Tout expliquer depuis le début**, phrases courtes et complètes, exemple concret puis méthode générale. Si l'étudiant n'a pas compris : recommencer plus simplement, avec un autre exemple.
- **Séparer l'essentiel du facultatif.** Chaque section d'un résumé porte l'une de ces deux étiquettes.
- **Les chiffres sont calculés, pas recopiés ni inventés.** Un petit programme calcule tout, écrit un fichier de données, et le document lit ce fichier. Voir `references/explication.md`.
- **Dire ce qui n'est pas vérifié** : ce que le support ne dit pas, ce qui vient de l'assistant et non du cours, les exemples inventés.
- **N'inventer aucune consigne** : date d'examen, format, barème, date de rendu. Inconnu = « ? » ou « inconnu » dans les fichiers, et une ligne dans « À vérifier ». Une information venue d'un résumé automatique ou d'un message transféré est notée comme telle.
- **Ne jamais modifier, renommer ni supprimer** les fichiers du dossier des supports (les originaux de l'étudiant).
- **Début de séance** : lire le fichier d'instructions du cours et `SUIVI.md`, lire la section « Nouveau (à lire en premier) », dire où on en est. **Fin de séance** : mettre `SUIVI.md` à jour.
- **Vérifier le rendu** de tout document produit, page par page, avant de le livrer.
- **Un seul rédacteur par fichier.** Voir `references/conventions.md` pour qui écrit quoi.

## Ce qui ne se transporte pas

Sur l'application de bureau Claude, le système d'origine s'appuyait sur des sessions dédiées qui se parlaient (une session de pilotage qui relaie les messages aux sessions de cours). Cela n'existe pas dans les autres outils. Le skill le remplace par une convention de fichiers, décrite dans `references/conventions.md` : un dossier par cours, une conversation par dossier, une conversation principale qui lit les `SUIVI.md`, un seul rédacteur par fichier. Le relais devient manuel : l'étudiant ouvre la conversation du cours et dit la phrase de départ.

Ne jamais prétendre qu'un message a été transmis à une autre conversation : écrire l'information dans « Nouveau (à lire en premier) » du `SUIVI.md` du cours, et dire à l'étudiant que la conversation de ce cours la lira à son prochain démarrage.

## Fichiers du skill

- `references/` : onboarding, explication, sorties, point de la semaine, conventions.
- `modeles/fr/` et `modeles/en/` : modèles des fichiers créés (instructions, SUIVI, PLANNING), `modeles/profil.exemple.toml`, `modeles/exemple/` (un résumé d'exemple avec son script de calcul).
- `styles/style_a.typ` à `style_d.typ` : les quatre styles de présentation Typst, même interface.
- `scripts/init_workspace.py` (crée l'arborescence), `scripts/compile_pdf.py` (compile en PDF), `scripts/point_semaine.py` (lit les `SUIVI.md`).
