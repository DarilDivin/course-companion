#!/usr/bin/env python3
"""Point de la semaine : lit les SUIVI.md de tous les cours et affiche un état des lieux.

Usage :
  python point_semaine.py [--racine DOSSIER] [--jours 14] [--today AAAA-MM-JJ]

Ce que le script lit dans chaque `<cours>/SUIVI.md` (les titres de section sont lus tels quels, ne pas les traduire) :
  - « Dernière mise à jour : AAAA-MM-JJ » ou « Last updated: AAAA-MM-JJ »
  - section « Nouveau (à lire en premier) » : signalée si elle n'est pas vide
  - section « Échéances » : une ligne `- AAAA-MM-JJ : description` par échéance
  - section « Prochaine étape »
  - section « À vérifier » ou « To check » : comptée

Il n'écrit rien. C'est l'assistant qui met ensuite PLANNING.md à jour (voir references/point-semaine.md).
Il ne devine aucune date : une ligne d'échéance sans date valide est listée à part.
"""
import argparse
import datetime
import re
import sys
from pathlib import Path

for _f in (sys.stdout, sys.stderr):
    if hasattr(_f, "reconfigure"):
        _f.reconfigure(encoding="utf-8")

DATE = r"(\d{4}-\d{2}-\d{2})"
VIDE = re.compile(r"^\s*(\(.*\)|vide|empty|aucun\w*|none|-|\.\.\.)?\s*$", re.I | re.S)


def sections(texte: str) -> dict:
    """Découpe un fichier Markdown en {titre de niveau 2: contenu}."""
    out, titre, buf = {}, None, []
    for ligne in texte.splitlines():
        m = re.match(r"^##\s+(.*?)\s*$", ligne)
        if m:
            if titre is not None:
                out[titre] = "\n".join(buf).strip()
            titre, buf = m.group(1), []
        elif titre is not None:
            buf.append(ligne)
    if titre is not None:
        out[titre] = "\n".join(buf).strip()
    return out


def trouver(secs: dict, *debuts: str) -> str:
    for t, c in secs.items():
        if any(t.lower().startswith(d.lower()) for d in debuts):
            return c
    return ""


def lire_suivi(chemin: Path) -> dict:
    texte = chemin.read_text(encoding="utf-8")
    secs = sections(texte)
    maj = re.search(r"(?:Dernière mise à jour|Last updated)\s*:\s*" + DATE, texte)
    nouveau = trouver(secs, "Nouveau")
    echeances, sans_date = [], []
    for ligne in trouver(secs, "Échéances", "Echeances", "Deadlines").splitlines():
        ligne = ligne.strip()
        if not ligne.startswith("-"):
            continue
        m = re.match(r"^-\s*" + DATE + r"\s*[:\-]?\s*(.*)$", ligne)
        if m:
            try:
                echeances.append((datetime.date.fromisoformat(m.group(1)), m.group(2).strip()))
            except ValueError:
                sans_date.append(ligne)
        elif ligne.strip("- ").strip():
            sans_date.append(ligne)
    verif = [l for l in trouver(secs, "À vérifier", "A vérifier", "To check").splitlines() if l.strip().startswith("-")]
    return {
        "maj": datetime.date.fromisoformat(maj.group(1)) if maj else None,
        "nouveau": "" if VIDE.match(nouveau) else nouveau,
        "echeances": echeances,
        "sans_date": sans_date,
        "prochaine": "" if trouver(secs, "Prochaine étape", "Prochaine etape", "Next step").strip().startswith("(") else trouver(secs, "Prochaine étape", "Prochaine etape", "Next step").strip(),
        "verif": len(verif),
    }


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--racine", default=".")
    ap.add_argument("--jours", type=int, default=14, help="horizon des échéances à venir (défaut : 14)")
    ap.add_argument("--today", help="date du jour AAAA-MM-JJ (pour les tests)")
    a = ap.parse_args()

    racine = Path(a.racine).resolve()
    today = datetime.date.fromisoformat(a.today) if a.today else datetime.date.today()
    suivis = sorted(p for p in racine.glob("*/SUIVI.md"))
    if not suivis:
        print(f"Aucun SUIVI.md trouvé dans les sous-dossiers de {racine}. Lancer d'abord init_workspace.py.", file=sys.stderr)
        return 2

    data = {p.parent.name: lire_suivi(p) for p in suivis}
    tout = sorted((d, cours, txt) for cours, v in data.items() for d, txt in v["echeances"])

    print(f"# Point de la semaine : {today.isoformat()}\n")
    en_retard = [e for e in tout if e[0] < today]
    a_venir = [e for e in tout if today <= e[0] <= today + datetime.timedelta(days=a.jours)]
    plus_tard = [e for e in tout if e[0] > today + datetime.timedelta(days=a.jours)]

    def ligne(e):
        d, cours, txt = e
        n = (d - today).days
        qd = "aujourd'hui" if n == 0 else (f"dans {n} j" if n > 0 else f"en retard de {-n} j")
        return f"- {d.isoformat()} ({qd}) : {cours} : {txt}"

    print("## En retard ou dépassé")
    print("\n".join(ligne(e) for e in en_retard) or "(rien)")
    print(f"\n## Dans les {a.jours} jours")
    print("\n".join(ligne(e) for e in a_venir) or "(rien)")
    print("\n## Plus tard")
    print("\n".join(ligne(e) for e in plus_tard) or "(rien)")

    print("\n## Par cours")
    for cours, v in data.items():
        maj = v["maj"].isoformat() if v["maj"] else "date inconnue"
        age = f" ({(today - v['maj']).days} j)" if v["maj"] else ""
        vieux = " ← pas mis à jour depuis plus de 14 jours" if v["maj"] and (today - v["maj"]).days > 14 else ""
        print(f"\n### {cours}\n- Dernière mise à jour : {maj}{age}{vieux}")
        if v["nouveau"]:
            print("- « Nouveau » NON VIDE : à lire en premier par la conversation du cours")
        print(f"- Prochaine étape : {v['prochaine'] or '(non renseignée)'}")
        if v["verif"]:
            print(f"- À vérifier : {v['verif']} point(s) ouvert(s)")
        for l in v["sans_date"]:
            print(f"- Échéance sans date valide (ne pas deviner) : {l}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
