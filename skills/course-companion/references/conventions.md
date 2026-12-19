# Conventions de travail

Elles remplacent ce que l'application de bureau Claude permettait (sessions dédiées, relais automatique entre sessions) et qui ne se transporte pas dans les autres outils. Elles marchent dans Claude Code, Claude (chat avec fichiers), Codex, et, avec plus de manipulations, ChatGPT.

## Ce qui ne se transporte pas

Le système d'origine tournait dans l'application de bureau Claude :

- chaque cours avait sa **session dédiée**, nommée et rangée à côté des autres ;
- une **session de pilotage** pouvait voir les autres sessions, leur envoyer des messages et recevoir leurs comptes rendus automatiquement ;
- le planning des sessions et leur état étaient visibles dans l'interface.

Aucune de ces fonctions n'existe dans les autres outils. Ne les promettre à personne. Ce qui se transporte, c'est la **mémoire par fichiers** : `profil.toml`, les fichiers d'instructions, `SUIVI.md`, `PLANNING.md`.

## La convention de remplacement

1. **Un dossier par cours.** Tout ce qui concerne un cours est dans son dossier : supports, résumés, fiches, entraînement, instructions, `SUIVI.md`.
2. **Une conversation par dossier.** On ouvre l'outil dans le dossier du cours. Un sujet par conversation (un cours, un chapitre, une tâche). Ne jamais ouvrir deux conversations en même temps sur le même cours.
3. **Une conversation principale, à la racine.** Elle lit les `SUIVI.md` de tous les cours, tient `PLANNING.md`, classe les priorités, prépare les informations pour les cours. Elle ne fait pas le travail d'un cours.
4. **L'état vit dans les fichiers, pas dans la conversation.** Une longue conversation est résumée et perd des détails ; les fichiers restent. Reprendre un travail = rouvrir une conversation dans le dossier et dire la phrase de départ.
5. **Un seul rédacteur par fichier.**

| Fichier | Qui l'écrit | Qui le lit |
|---|---|---|
| `PLANNING.md` (racine) | conversation principale seulement | tout le monde |
| fichier d'instructions de la racine (`CLAUDE.md`, `AGENTS.md`) | conversation principale seulement | tout le monde |
| `profil.toml` | conversation principale (mode 1) | tout le monde |
| `SUIVI.md`, section « Nouveau (à lire en premier) » | conversation principale seulement | conversation du cours |
| `SUIVI.md`, autres sections | conversation du cours seulement | tout le monde |
| fichier d'instructions du cours, résumés, fiches, entraînement | conversation du cours seulement | tout le monde |
| `Supports/` | personne : l'étudiant y dépose ses originaux, qui ne sont jamais modifiés | tout le monde |

6. **Le relais manuel.** Quand la principale apprend quelque chose pour un cours, elle l'écrit dans « Nouveau » du `SUIVI.md` du cours. La conversation du cours le lit à son démarrage, agit, puis **vide** la section en déplaçant l'information dans son fichier d'instructions ou dans son `SUIVI.md`. L'étudiant fait le lien : il rouvre la conversation du cours.

## Phrases types

- Début d'une conversation de cours : « Lis `CLAUDE.md` (ou `AGENTS.md`) et `SUIVI.md` de ce dossier. Dis-moi où on en est, puis on continue avec : [sujet]. »
- Fin de séance : « Mets à jour `SUIVI.md` : ce qu'on a fait, mes points faibles, la prochaine étape. »
- Conversation principale : « Fais le point de la semaine. »
- Conversation longue : en ouvrir une nouvelle dans le même dossier et redire la phrase de départ.

## Outils sans lecture de dossiers (ChatGPT, chat sans fichiers)

Rien n'est lu ni écrit sur le disque. L'étudiant joint les fichiers utiles à chaque conversation (supports du cours, `SUIVI.md`), l'assistant lui renvoie le nouveau `SUIVI.md` complet en fin de séance, et l'étudiant le recopie dans son dossier. Les instructions générales se collent dans les instructions d'un Projet ou dans les instructions personnalisées (fichier `INSTRUCTIONS_A_COLLER.md`).

## Ne pas oublier

- Les titres de section de `SUIVI.md` (« Nouveau (à lire en premier) », « Échéances », « Prochaine étape », « À vérifier ») sont lus par `point_semaine.py` : ne pas les traduire ni les renommer. Les échéances s'écrivent `- AAAA-MM-JJ : description`.
- Un document d'un tiers (CV d'un camarade, données personnelles) ne se range pas dans les supports.
