# Cours en images

Variante du mode 2, quand l'étudiant trouve un résumé classique dur à suivre, demande des images, ou a `resume = "images"` dans `profil.toml`. Les règles générales de `SKILL.md` et `explication.md` restent valables.

Ajouter des images à un résumé classique ne suffit pas : il faut aussi changer la manière de parler.

## Le principe

Raconter un raisonnement à voix haute. Le lecteur se pose une question, on essaie quelque chose, on voit que ça marche ou que ça coince, et l'idée suivante arrive parce qu'on en a besoin.

- Avant : « Un arbre de décision est une fonction qui prédit une classe en posant des questions sur un attribut à la fois. »
- Après : « Tu organises une soirée et tu aimerais savoir si ton ami viendra. A-t-il un examen demain ? Non. Il vient en métro. Alors il viendra sûrement. Tu viens d'utiliser un arbre de décision. »

## 1. Préparer

1. Lire tout le support, page par page pour les formules et les schémas, puis le TD ou le TP lié.
2. Noter ce qui tombe à l'examen, ce qui sert au TD ou TP, ce qui est facultatif, et les erreurs du support (« à vérifier avec l'enseignant »).
3. Choisir **un seul petit exemple concret** (6 à 15 éléments) qui sert du début à la fin, différent de celui du TP.
4. Calculer l'exemple avant d'écrire : il doit montrer toutes les idées du cours, y compris ce qui se passe mal.

## 2. Plan

Trois parties en général, plus « À toi ». Le plan suit les questions que se pose le lecteur ; les titres ne sont pas forcément des questions.

Pour chaque notion, dans l'ordre : problème concret, image, explication simple, nom technique en gras, formule avec chaque symbole, calcul avec les nombres de l'exemple, sens du résultat et problème qui reste (il amène la notion suivante). Chaque partie finit par un « En résumé » de trois points.

« À toi » : ce qu'il faut savoir faire, un exercice inventé faisable à la main avec des indices, le corrigé à la page suivante, ce qui attend au TD ou TP (sans donner la réponse), le facultatif, les sources et ce qui est inventé.

## 3. Écrire

Dire « tu » et « on ». Une idée par phrase, reliées par donc, mais, comme, alors. Dédramatiser une formule puis la lire avec le lecteur. Un peu d'humour, pas à chaque page. Pas de tirets longs, pas de « ce n'est pas X, c'est Y », pas de phrase finale qui répète la précédente.

## 4. Dessiner

Une image par idée importante, avant l'explication. Ce qui évolue se montre en plusieurs cases titrées. Même code visuel partout, et la forme change en plus de la couleur (lisible en noir et blanc). Une seule couleur d'accent. Tous les nombres et dessins sortent d'un script, chaque nombre cité est vérifié par un `assert`.

Gabarits dans `<skill>/modeles/images/` : `images.typ` (mise en page : `partie`, `question` pour un grand titre, `txt`, `intro` avant une figure, `fig`, `calcul`, `piege`, `resume`) et `figures_style.py`. Les copier dans `Résumés/_source/` ; les figures vont dans `fig/`. Régler la couleur : le style importé en haut de `images.typ`, et `ACC` / `T1` dans `figures_style.py`.

Début d'un chapitre :

```typst
#import "images.typ": *
#show: doc.with("Cours · Chapitre 1")
```

## 5. Vérifier

Compiler et relire chaque page en image (`sorties.md`), et recommencer après chaque modification. Refaire l'exercice à partir de l'énoncé seul pour contrôler le corrigé.

## Limites

Méthode essayée sur un cours à calculs. Pour un cours sans calculs : garder l'exemple unique et le ton, remplacer les calculs par un cas analysé pas à pas et les courbes par des schémas. Cette adaptation n'a pas été testée : faire un seul chapitre, le montrer, attendre l'accord.
