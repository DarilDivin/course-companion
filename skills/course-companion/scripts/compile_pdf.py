#!/usr/bin/env python3
"""Compile un fichier Typst en PDF, avec ou sans la commande `typst`.

Usage :
  python compile_pdf.py source.typ [-o sortie.pdf] [--root DOSSIER] [--style A|B|C|D]
                        [--font-path DOSSIER] [--ignore-system-fonts]

Ordre d'essai :
  1. la commande `typst` (si elle est installée) ;
  2. le module Python `typst` (pip install typst) ;
  3. sinon, le script s'arrête avec le code 3 et explique comment installer Typst.
     Dans ce cas, l'agent produit la version Markdown ou Word (voir references/sorties.md).

La racine du projet (--root) est, par défaut, le dossier le plus proche qui contient `profil.toml`
(ou `SKILL.md`, pour les exemples du skill) en remontant depuis le fichier source, sinon le dossier du fichier. Les imports absolus
(#import "/_Modeles/styles/style_b.typ": *) partent de cette racine.
"""
import argparse
import shutil
import subprocess
import sys
from pathlib import Path

for _f in (sys.stdout, sys.stderr):  # Windows : évite les erreurs d'accents
    if hasattr(_f, "reconfigure"):
        _f.reconfigure(encoding="utf-8")

INSTALL = """Typst n'est pas installé. Pour l'installer (une seule fois) :
  Windows : winget install --id Typst.Typst
  macOS   : brew install typst
  Autre   : cargo install --locked typst-cli   (ou https://github.com/typst/typst/releases)
  Ou, avec Python : pip install typst
Sans Typst, produire la version Markdown ou Word (voir references/sorties.md)."""


def trouver_racine(source: Path) -> Path:
    for d in [source.parent, *source.parent.parents]:
        if (d / "profil.toml").exists() or (d / "SKILL.md").exists():
            return d
    return source.parent


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("source")
    ap.add_argument("-o", "--output")
    ap.add_argument("--root")
    ap.add_argument("--style", help="lettre du style, transmise au document par sys.inputs.style")
    ap.add_argument("--font-path", action="append", default=[])
    ap.add_argument("--ignore-system-fonts", action="store_true")
    a = ap.parse_args()

    src = Path(a.source).resolve()
    if not src.exists():
        print(f"Fichier introuvable : {src}", file=sys.stderr)
        return 2
    out = Path(a.output).resolve() if a.output else src.with_suffix(".pdf")
    root = Path(a.root).resolve() if a.root else trouver_racine(src)
    inputs = {"style": a.style} if a.style else {}

    cli = shutil.which("typst")
    if cli:
        cmd = [cli, "compile", "--root", str(root), str(src), str(out)]
        for k, v in inputs.items():
            cmd += ["--input", f"{k}={v}"]
        for p in a.font_path:
            cmd += ["--font-path", p]
        if a.ignore_system_fonts:
            cmd.append("--ignore-system-fonts")
        r = subprocess.run(cmd)
        if r.returncode == 0:
            print(f"PDF écrit : {out}")
        return r.returncode

    try:
        import typst  # type: ignore
    except ImportError:
        print(INSTALL, file=sys.stderr)
        return 3
    typst.compile(
        str(src), output=str(out), root=str(root),
        font_paths=a.font_path, ignore_system_fonts=a.ignore_system_fonts, sys_inputs=inputs,
    )
    print(f"PDF écrit : {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
