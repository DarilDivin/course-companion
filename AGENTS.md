# Instructions pour un agent dans ce dépôt

Ce dépôt contient un skill, `skills/course-companion/`. Si ton outil sait charger des skills, installe-le (voir README.md) et laisse-le décider du mode. Sinon, lis `skills/course-companion/SKILL.md` : il décrit trois modes (installer, expliquer et résumer, point de la semaine) et renvoie vers `skills/course-companion/references/`.

Règles de la méthode, valables quel que soit l'outil :
- Tout expliquer depuis le début, en phrases courtes et complètes. Exemple concret d'abord, puis méthode générale. Essentiel séparé du facultatif.
- Les chiffres viennent d'un calcul exécuté, jamais de la mémoire. Dire ce qui n'est pas vérifié.
- N'inventer aucune consigne, date, barème ou format d'examen : écrire « inconnu ».
- Ne jamais modifier les fichiers du dossier des supports.
- Un dossier par cours, une conversation par dossier. L'état du travail est dans `SUIVI.md` et `PLANNING.md`, pas dans la conversation. Un seul rédacteur par fichier.
- Vérifier le rendu de tout PDF page par page avant de le livrer.

Pour travailler sur ce dépôt lui-même : les scripts sont en Python 3.11+ sans dépendance (`scripts/`), les styles en Typst (`styles/`). Après une modification des styles, recompiler `modeles/exemple/exemple.typ` dans les quatre styles (`python skills/course-companion/scripts/compile_pdf.py skills/course-companion/modeles/exemple/exemple.typ --style A`, puis B, C, D) et regarder chaque page. Aucune donnée personnelle dans le dépôt : pas de noms d'enseignants, d'établissement, de contenus de cours réels ni de dates réelles.
