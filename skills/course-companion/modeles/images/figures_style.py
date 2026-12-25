# Style commun des figures des « cours en images ». ACC = couleur d'accent du style du cours, T1 = sa version claire.
# Demande matplotlib (pip install matplotlib).
import os, matplotlib
matplotlib.use("svg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fig")
INK, MID, GREY, RULE, ACC, T1, T0 = "#1C1B19", "#4A4843", "#8A877F", "#CFCBC2", "#B23A26", "#F4DED8", "#ECE9E1"
CM, W = 1 / 2.54, 17.4
os.makedirs(OUT, exist_ok=True)
plt.rcParams.update({"font.family": ["Bahnschrift", "DejaVu Sans"], "font.size": 10, "mathtext.fontset": "cm", "axes.edgecolor": INK,
    "axes.labelcolor": INK, "text.color": INK, "xtick.color": MID, "ytick.color": MID, "axes.spines.top": False,
    "axes.spines.right": False, "axes.linewidth": .8, "axes.titlesize": 10.5, "axes.titlelocation": "left", "axes.titlepad": 7,
    "xtick.labelsize": 9.5, "ytick.labelsize": 9.5, "svg.fonttype": "path", "savefig.transparent": True, "axes.facecolor": "none"})

def save(f, n, **k): f.savefig(f"{OUT}/{n}.svg", **k); plt.close(f)
def arrow(ax, a, b, c=INK, lw=1.5, m=13, z=4, **k): ax.add_patch(FancyArrowPatch(a, b, arrowstyle="-|>", mutation_scale=m, color=c, lw=lw, shrinkA=0, shrinkB=0, zorder=z, **k))
def fr(v, d=2): return f"{round(v, d) + 0:g}".replace("-", "−")
