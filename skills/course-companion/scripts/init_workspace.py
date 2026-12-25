#!/usr/bin/env python3
"""Crée l'arborescence d'un dossier de cours à partir de `profil.toml`.

Usage :
  python init_workspace.py [--profil profil.toml] [--racine DOSSIER] [--dry-run]

Ce que le script crée (il n'écrase JAMAIS un fichier existant : il le signale et passe) :
  <racine>/profil.toml                     (copié si le profil est ailleurs)
  <racine>/CLAUDE.md et/ou AGENTS.md       instructions générales (selon l'outil choisi)
  <racine>/INSTRUCTIONS_A_COLLER.md        si l'outil « chatgpt » est choisi
  <racine>/PLANNING.md                     une ligne par cours, cases inconnues = « ? »
  <racine>/00 - Comment travailler.md      mode d'emploi d'une page
  <racine>/_Modeles/styles/style_[abcd].typ  les 4 styles (couleur d'accent adaptée si `accent` est défini)
  <racine>/<Cours>/<supports|résumés|fiches|entraînement>/   un dossier par cours
  <racine>/<Cours>/CLAUDE.md ou AGENTS.md  instructions du cours (examen « inconnu » par défaut)
  <racine>/<Cours>/SUIVI.md                suivi du cours

Python 3.11 ou plus récent (module tomllib de la bibliothèque standard). Aucune autre dépendance.
"""
import argparse
import datetime
import re
import shutil
import sys
from pathlib import Path

for _f in (sys.stdout, sys.stderr):  # Windows : évite les erreurs d'accents
    if hasattr(_f, "reconfigure"):
        _f.reconfigure(encoding="utf-8")

try:
    import tomllib
except ImportError:  # Python < 3.11
    sys.exit("Python 3.11 ou plus récent est nécessaire (module tomllib).")

SKILL = Path(__file__).resolve().parent.parent
MODELES = SKILL / "modeles"
STYLES = SKILL / "styles"

CHOIX = {
    "langue": ("fr", "en"),
    "niveau": ("debutant", "intermediaire", "avance"),
    "facon": ("exemple-puis-methode", "definition-puis-exemple", "pas-a-pas"),
    "resume": ("pdf-typst", "images", "markdown", "word"),
    "style": ("A", "B", "C", "D"),
}
OUTILS = {"claude-code": "CLAUDE.md", "codex": "AGENTS.md", "autre": "AGENTS.md", "chatgpt": None}
DOSSIERS = {
    "fr": {"supports": "Supports", "resumes": "Résumés", "fiches": "Fiches", "entrainement": "Entraînement"},
    "en": {"supports": "Materials", "resumes": "Summaries", "fiches": "Cheatsheets", "entrainement": "Practice"},
}
INTERDITS = re.compile(r'[\\/:*?"<>|]')


class Erreur(Exception):
    pass


def valider(profil: dict) -> dict:
    p = dict(profil)
    p.setdefault("langue", "fr")
    p.setdefault("niveau", "debutant")
    p.setdefault("facon", "exemple-puis-methode")
    p.setdefault("resume", "pdf-typst")
    p.setdefault("style", "A")
    p.setdefault("outils", ["claude-code"])
    for cle, ok in CHOIX.items():
        if p[cle] not in ok:
            raise Erreur(f"`{cle}` = {p[cle]!r} : valeurs possibles : {', '.join(ok)}")
    for o in p["outils"]:
        if o not in OUTILS:
            raise Erreur(f"outil {o!r} inconnu : valeurs possibles : {', '.join(OUTILS)}")
    if "accent" in p and not re.fullmatch(r"#[0-9A-Fa-f]{6}", p["accent"]):
        raise Erreur("`accent` doit être une couleur hexadécimale, par exemple \"#B23A26\"")
    d = dict(DOSSIERS[p["langue"]])
    d.update({k: v for k, v in p.get("dossiers", {}).items() if v})
    for k, v in d.items():
        if INTERDITS.search(v):
            raise Erreur(f"nom de dossier invalide pour `{k}` : {v!r}")
    p["dossiers"] = d
    cours = p.get("cours", [])
    if not cours:
        raise Erreur("aucun cours : ajouter au moins un bloc [[cours]] avec `nom`")
    for c in cours:
        if "nom" not in c or not c["nom"].strip():
            raise Erreur("chaque [[cours]] doit avoir un `nom`")
        c["nom"] = c["nom"].strip()
        c.setdefault("style", p["style"])
        if c["style"] not in CHOIX["style"]:
            raise Erreur(f"style {c['style']!r} inconnu pour le cours {c['nom']!r} : A, B, C ou D")
    return p


def nom_dossier(nom: str) -> str:
    return INTERDITS.sub("-", nom).strip(" .") or "Cours"


def remplir(texte: str, v: dict) -> str:
    for k, val in v.items():
        texte = texte.replace("{{" + k + "}}", val)
    restes = re.findall(r"\{\{(\w+)\}\}", texte)
    if restes:
        raise Erreur(f"champs non remplis dans un modèle : {sorted(set(restes))}")
    return texte


class Journal:
    def __init__(self, dry: bool):
        self.dry = dry
        self.cree, self.saute = [], []

    def dossier(self, p: Path):
        if not p.exists():
            self.cree.append(f"{p}/")
            if not self.dry:
                p.mkdir(parents=True, exist_ok=True)

    def fichier(self, p: Path, contenu: str):
        if p.exists():
            self.saute.append(str(p))
            return
        self.cree.append(str(p))
        if not self.dry:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(contenu, encoding="utf-8")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--profil", default="profil.toml")
    ap.add_argument("--racine")
    ap.add_argument("--dry-run", action="store_true", help="montre ce qui serait créé, sans rien écrire")
    a = ap.parse_args()

    profil_path = Path(a.profil).resolve()
    if not profil_path.exists():
        print(f"Profil introuvable : {profil_path}\nCopier {MODELES / 'profil.exemple.toml'} en profil.toml puis l'adapter.", file=sys.stderr)
        return 2
    try:
        p = valider(tomllib.loads(profil_path.read_text(encoding="utf-8")))
    except (Erreur, tomllib.TOMLDecodeError) as e:
        print(f"Profil invalide : {e}", file=sys.stderr)
        return 2

    racine = Path(a.racine).resolve() if a.racine else profil_path.parent
    lang = p["langue"]
    textes = tomllib.loads((MODELES / lang / "textes.toml").read_text(encoding="utf-8"))
    d = p["dossiers"]
    fichiers_instr = [OUTILS[o] for o in p["outils"] if OUTILS[o]]
    fichiers_instr = list(dict.fromkeys(fichiers_instr)) or ["COURS.md"]  # chatgpt seul : COURS.md par cours
    j = Journal(a.dry_run)
    aujourd_hui = datetime.date.today().isoformat()

    j.dossier(racine)
    if profil_path.parent != racine:
        j.fichier(racine / "profil.toml", profil_path.read_text(encoding="utf-8"))

    # Styles : les quatre, avec la couleur d'accent éventuelle.
    for lettre in "abcd":
        src = (STYLES / f"style_{lettre}.typ").read_text(encoding="utf-8")
        if "accent" in p:
            src, n = re.subn(r'(#let acc = rgb\(")#[0-9A-Fa-f]{6}("\))', rf"\g<1>{p['accent']}\g<2>", src)
            if n != 1:
                raise Erreur(f"ligne `#let acc` introuvable dans style_{lettre}.typ")
        j.fichier(racine / "_Modeles" / "styles" / f"style_{lettre}.typ", src)

    cours = p["cours"]
    liste = "\n".join(f"- {c['nom']} (style {c['style']})" for c in cours)
    lignes = "\n".join(f"| {c['nom']} | ? | ? | ? | |" for c in cours)
    base = {
        "langue_nom": textes["langue"][lang],
        "niveau": textes["niveau"][p["niveau"]],
        "facon": textes["facon"][p["facon"]],
        "resume": textes["resume"][p["resume"]],
        "style": p["style"],
        "style_fichier": f"style_{p['style'].lower()}.typ",
        "d_supports": d["supports"], "d_resumes": d["resumes"], "d_fiches": d["fiches"], "d_entrainement": d["entrainement"],
        "fichier_instr": "` ou `".join(fichiers_instr),
        "liste_cours": liste, "lignes_planning": lignes, "date": aujourd_hui, "cours": "",
    }

    tpl = lambda nom: (MODELES / lang / nom).read_text(encoding="utf-8")
    racine_txt = remplir(tpl("CLAUDE_racine.md"), base)
    for f in fichiers_instr if any(OUTILS[o] for o in p["outils"]) else []:
        j.fichier(racine / f, racine_txt)
    if "chatgpt" in p["outils"]:
        entete = ("# Instructions à coller dans ChatGPT\n\nColler le texte ci-dessous dans les instructions d'un Projet ChatGPT (ou dans les instructions personnalisées). "
                  "ChatGPT ne lit pas les dossiers de ton ordinateur : à chaque conversation, joindre le cours (PDF) et le `SUIVI.md` du cours.\n\n---\n\n") if lang == "fr" else \
                 ("# Instructions to paste into ChatGPT\n\nPaste the text below into the instructions of a ChatGPT Project (or into custom instructions). "
                  "ChatGPT cannot read folders on your computer: in each conversation, attach the course (PDF) and the course's `SUIVI.md`.\n\n---\n\n")
        j.fichier(racine / "INSTRUCTIONS_A_COLLER.md", entete + racine_txt)
    j.fichier(racine / "PLANNING.md", remplir(tpl("PLANNING.md"), base))
    comment = "00 - Comment travailler.md" if lang == "fr" else "00 - How to work.md"
    j.fichier(racine / comment, remplir(tpl("COMMENT_TRAVAILLER.md"), base))

    for c in cours:
        dossier = racine / nom_dossier(c["nom"])
        for k in ("supports", "resumes", "fiches", "entrainement"):
            j.dossier(dossier / d[k])
        j.dossier(dossier / d["resumes"] / "_source")
        v = dict(base, cours=c["nom"], style=c["style"], style_fichier=f"style_{c['style'].lower()}.typ")
        cours_txt = remplir(tpl("CLAUDE_cours.md"), v)
        for f in fichiers_instr:
            j.fichier(dossier / f, cours_txt)
        j.fichier(dossier / "SUIVI.md", remplir(tpl("SUIVI.md"), v))

    titre = "À créer (simulation)" if a.dry_run else "Créé"
    print(f"{titre} : {len(j.cree)} éléments sous {racine}")
    for x in j.cree:
        print("  +", x)
    for x in j.saute:
        print("  = existe déjà, laissé tel quel :", x)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Erreur as e:
        print(f"Erreur : {e}", file=sys.stderr)
        sys.exit(2)
