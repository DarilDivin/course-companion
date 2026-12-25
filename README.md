# Course Companion

Un skill pour organiser tes cours et te les faire comprendre depuis le début. Il reproduit une méthode de travail affinée sur huit cours : un dossier par cours, une conversation par dossier, l'état du travail écrit dans des fichiers, des explications simples dont les chiffres sont vérifiés par calcul.

[English version](README.en.md)

## Ce qu'il fait

Trois modes, choisis selon ce que tu demandes.

1. Installer. Un questionnaire d'une dizaine de questions (langue, niveau, façon d'expliquer, forme des résumés, style de présentation, noms de dossiers, outil, liste des cours). Il écrit `profil.toml` et crée l'arborescence : un dossier par cours avec ses instructions et son `SUIVI.md`, plus un `PLANNING.md` à la racine.
2. Expliquer et résumer un cours. Tout depuis zéro, en phrases courtes, avec un exemple concret puis la méthode générale. L'essentiel est séparé du facultatif. Les chiffres sont calculés par un programme, jamais inventés. Ce qui n'est pas vérifié est signalé, et aucune consigne n'est inventée. La sortie est un PDF Typst en quatre styles, avec repli en Markdown ou en Word. Une variante « cours en images » raconte le chapitre autour d'un seul exemple, avec une image par idée.
3. Point de la semaine. Il lit les `SUIVI.md` de tous les cours, met `PLANNING.md` à jour, liste les échéances et propose des priorités avec leurs raisons.

## Installer

Prérequis : Python 3.11 ou plus récent. Pour les PDF : [Typst](https://github.com/typst/typst) (`winget install --id Typst.Typst` sous Windows, `brew install typst` sous macOS, ou `pip install typst`). Sans Typst, le skill produit du Markdown.

### Avec la commande `skills`

La commande `npx skills add` est celle du dépôt [vercel-labs/skills](https://github.com/vercel-labs/skills). Elle demande Node.js 22.20 ou plus récent. Elle installe le skill pour Claude Code, Codex et d'autres outils.

```powershell
npx skills add DarilDivin/course-companion
```

Pour cibler un outil, une installation globale ou un seul skill :

```powershell
npx skills add DarilDivin/course-companion --skill course-companion -a claude-code -g
```

Les options (`--skill`, `-a`, `-g`) sont décrites dans la documentation de l'outil.

### À la main

Copier le dossier `skills/course-companion/` à l'un de ces endroits :

| Outil | Pour un projet | Pour tous tes projets |
|---|---|---|
| Claude Code | `.claude/skills/course-companion/` | `~/.claude/skills/course-companion/` |
| Codex | `.agents/skills/course-companion/` | `~/.agents/skills/course-companion/` |

Le dossier doit s'appeler `course-companion`, comme le champ `name` de `SKILL.md`.

### Sans skills (ChatGPT, autres)

Copier le texte de [docs/instructions-a-coller.md](docs/instructions-a-coller.md) ([en anglais](docs/instructions-a-coller.en.md)) dans les instructions d'un Projet ChatGPT, ou dans les instructions personnalisées. C'est la méthode sans les scripts : rien n'est lu ni écrit sur ton disque, tu joins tes cours et tes `SUIVI.md` à chaque conversation. Voir « Ce qui ne se transporte pas ».

Les outils qui lisent `AGENTS.md` trouvent des instructions courtes dans [AGENTS.md](AGENTS.md) à la racine de ce dépôt.

## Premier lancement

1. Crée un dossier vide pour tes cours, ouvre ton outil dedans.
2. Dis : « Installe course-companion » ou « Organise mes cours ». Réponds aux questions (« par défaut » est une réponse valable).
3. Dépose tes supports (PDF, notebooks) dans le dossier `Supports` de chaque cours. Ne les renomme pas.
4. Ouvre l'outil dans le dossier d'un cours et dis : « Lis les instructions et `SUIVI.md`, puis résume le chapitre 1. »
5. À la racine, dis : « Fais le point de la semaine. »

Tu peux aussi créer le profil à la main : copie `skills/course-companion/modeles/profil.exemple.toml` en `profil.toml`, adapte-le, puis lance :

```powershell
python skills/course-companion/scripts/init_workspace.py --profil profil.toml --dry-run
python skills/course-companion/scripts/init_workspace.py --profil profil.toml
```

Le script n'écrase jamais un fichier existant. Le premier montre ce qu'il va créer, le second le crée.

## Personnaliser

| Je veux changer | Je modifie |
|---|---|
| langue, niveau, façon d'expliquer, forme des résumés | `profil.toml`, puis le fichier d'instructions de la racine (ou je refais l'installation dans un dossier neuf) |
| le style d'un cours | la ligne « Style de présentation » de son fichier d'instructions, et son bloc `[[cours]]` |
| ma couleur d'accent | `accent = "#RRGGBB"` dans `profil.toml` avant l'installation, ou la ligne `#let acc` en haut de `_Modeles/styles/style_*.typ` |
| les noms des sous-dossiers | `[dossiers]` dans `profil.toml` avant l'installation |
| les règles d'explication | `skills/course-companion/references/explication.md` et le fichier d'instructions de la racine |
| ajouter un cours | un bloc `[[cours]]` dans `profil.toml`, puis relancer `init_workspace.py` |
| un nouveau style | demander un style à l'assistant : il montre un essai PDF, et tu valides |

### Les quatre styles

| Style | Pour | Accent par défaut |
|---|---|---|
| A. Manuel | cours à formules, démonstrations, calculs | rouge brique |
| B. Carnet de méthode | cours d'exercices (algorithmique, programmation, logique) | bleu encre |
| C. Revue | cours de texte, de concepts, de cas | vert forêt |
| D. Fiche technique | cours techniques (systèmes, réseaux, sécurité, bases de données) | ocre |

Chaque style n'a qu'une couleur d'accent, sans cartes à barre colorée ni bandeaux pleins. Les quatre partagent la même interface (`doc`, `titre`, `sec`, `sect`, `note`, `pull`, `book`, `etape`, `kw`), donc un document change de style en changeant la ligne d'import. Pour les voir : `python skills/course-companion/scripts/compile_pdf.py skills/course-companion/modeles/exemple/exemple.typ --style B -o exemple_B.pdf` (lettres A, B, C ou D).

Les styles demandent des polices : ils utilisent la première disponible de leur liste (Georgia, Cambria, Segoe UI, Consolas sous Windows ; Helvetica Neue, Menlo sous macOS ; Liberation, DejaVu sous Linux) et se rabattent sur les polices embarquées de Typst. Le rendu varie un peu d'un système à l'autre.

## Ce qui ne se transporte pas

Le système d'origine tournait dans l'application de bureau Claude. Il s'appuyait sur deux choses qui n'existent pas ailleurs :

- une **session dédiée par cours**, rangée dans l'interface ;
- un **relais automatique entre sessions** : une session de pilotage lisait les autres et leur envoyait des messages.

Le skill les remplace par une convention de fichiers, qui marche dans n'importe quel outil :

1. un dossier par cours ;
2. une conversation par dossier (tu ouvres l'outil dans le dossier du cours) ;
3. une conversation principale, ouverte à la racine, qui lit les `SUIVI.md` et tient `PLANNING.md` ;
4. un seul rédacteur par fichier : la conversation principale écrit `PLANNING.md` et la section « Nouveau » des `SUIVI.md`, chaque conversation de cours écrit dans son dossier.

La différence : le relais est manuel. La conversation principale écrit une information dans « Nouveau » du `SUIVI.md` d'un cours, et c'est toi qui rouvres la conversation du cours, qui la lira et la rangera. Détail dans `skills/course-companion/references/conventions.md`.

Dans ChatGPT et les chats sans accès au disque, il n'y a ni lecture ni écriture de fichiers : tu joins les documents à chaque conversation et tu recopies le `SUIVI.md` à jour en fin de séance.

## Contenu du dépôt

```
AGENTS.md                         instructions courtes pour les outils qui lisent AGENTS.md
README.md, README.en.md
docs/
  instructions-a-coller.md        la méthode en un texte à coller (ChatGPT), et sa version anglaise
skills/course-companion/
  SKILL.md                        point d'entrée, trois modes
  references/                     onboarding, explication, sorties, point de la semaine, conventions
  modeles/                        modèles fr et en, profil d'exemple, résumé d'exemple avec son calcul
  styles/                         style_a.typ à style_d.typ
  scripts/                        init_workspace.py, compile_pdf.py, point_semaine.py
```

## Licence

MIT. Tu peux utiliser, copier, modifier et partager ce projet librement, en gardant la mention du copyright. Voir le fichier `LICENSE`.
