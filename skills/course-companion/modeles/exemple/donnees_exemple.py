"""Exemple de la méthode « les chiffres viennent d'un programme ».

Ce script calcule TOUS les nombres du document exemple.typ et les écrit dans donnees.typ.
Le document ne recopie aucun chiffre à la main. Il écrit aussi la figure fig/couts.svg.
Il n'utilise que la bibliothèque standard de Python.

Sujet fictif : deux forfaits mobiles.
  Libre : 0,60 EUR par Go consommé.
  Fixe  : 8 EUR pour 10 Go, puis 0,25 EUR par Go au-delà.
Question : à partir de quelle consommation le forfait Fixe est-il moins cher ?
"""
from fractions import Fraction as Fr
import sys
from pathlib import Path

ici = Path(__file__).parent
# Couleur d'accent de la figure : python donnees_exemple.py "#1F4E8C" (par défaut : celle du style A).
ACC = sys.argv[1] if len(sys.argv) > 1 else "#B23A26"


def libre(g):
    return Fr(6, 10) * g


def fixe(g):
    return Fr(8) + Fr(25, 100) * max(0, g - 10)


def virg(x, n=2):
    """Format français : virgule décimale."""
    return f"{float(x):.{n}f}".replace(".", ",")


# Point d'égalité, calculé à la main : 0,60 g = 8 + 0,25 (g - 10)  =>  0,35 g = 5,5
g_egal = Fr(11, 2) / Fr(35, 100)
assert libre(g_egal) == fixe(g_egal)

# Vérification indépendante : on balaie une grille fine et on cherche le premier g où Fixe <= Libre.
pas = Fr(1, 100)
g = Fr(0)
while fixe(g) > libre(g):
    g += pas
assert abs(g - g_egal) <= pas, (g, g_egal)

# Plus petit entier de Go à partir duquel Fixe est moins cher (utile pour la conclusion).
n_entier = int(g_egal) + 1
assert fixe(n_entier) < libre(n_entier) and fixe(n_entier - 1) > libre(n_entier - 1)

valeurs = [5, 10, 15, 20, 25, 30]
lignes = [(str(v), virg(libre(v)), virg(fixe(v)), "Libre" if libre(v) < fixe(v) else "Fixe") for v in valeurs]

out = []
out.append(f'#let g_egal = "{virg(g_egal)}"')
out.append(f'#let g_egal_frac = "{g_egal.numerator}/{g_egal.denominator}"')
out.append(f'#let n_entier = "{n_entier}"')
out.append(f'#let cout_egal = "{virg(libre(g_egal))}"')
out.append("#let lignes = (" + ", ".join("(" + ", ".join(f'"{c}"' for c in l) + ")" for l in lignes) + ",)")
(ici / "donnees.typ").write_text("\n".join(out) + "\n", encoding="utf-8")

# Figure : deux courbes, tracées à la main en SVG (aucune dépendance).
W, H, ml, mb, mt, mr = 520, 256, 42, 34, 18, 70
gmax, cmax = 30, 20


def X(g):
    return ml + float(g) / gmax * (W - ml - mr)


def Y(c):
    return H - mb - float(c) / cmax * (H - mb - mt)


def chemin(f, couleur, dash=""):
    pts = " ".join(f"{X(g):.1f},{Y(f(g)):.1f}" for g in range(0, gmax + 1))
    return f'<polyline points="{pts}" fill="none" stroke="{couleur}" stroke-width="1.6" {dash}/>'


svg = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" font-family="sans-serif" font-size="10">']
for c in range(0, cmax + 1, 5):
    svg.append(f'<line x1="{ml}" y1="{Y(c):.1f}" x2="{W - mr}" y2="{Y(c):.1f}" stroke="#CFCBC2" stroke-width="0.5"/>')
    svg.append(f'<text x="{ml - 6}" y="{Y(c) + 3:.1f}" text-anchor="end" fill="#555">{c}</text>')
for g in range(0, gmax + 1, 5):
    svg.append(f'<text x="{X(g):.1f}" y="{H - mb + 14}" text-anchor="middle" fill="#555">{g}</text>')
svg.append(f'<text x="{(ml + W - mr) / 2}" y="{H - 4}" text-anchor="middle" fill="#555">Go consommés par mois</text>')
svg.append(f'<text x="{ml}" y="9" fill="#555">EUR</text>')
svg.append(chemin(libre, "#1C1B19"))
svg.append(chemin(fixe, ACC))
svg.append(f'<circle cx="{X(g_egal):.1f}" cy="{Y(libre(g_egal)):.1f}" r="3.5" fill="{ACC}"/>')
svg.append(f'<text x="{X(g_egal) + 7:.1f}" y="{Y(libre(g_egal)) + 14:.1f}" fill="{ACC}">{virg(g_egal)} Go</text>')
svg.append(f'<text x="{X(30) + 5:.1f}" y="{Y(libre(30)) + 3:.1f}" fill="#1C1B19">Libre</text>')
svg.append(f'<text x="{X(30) + 5:.1f}" y="{Y(fixe(30)) + 3:.1f}" fill="{ACC}">Fixe</text>')
svg.append("</svg>")
(ici / "fig").mkdir(exist_ok=True)
(ici / "fig" / "couts.svg").write_text("\n".join(svg), encoding="utf-8")
print("ok : g_egal =", g_egal, "=", virg(g_egal, 4), "Go ; n_entier =", n_entier)
