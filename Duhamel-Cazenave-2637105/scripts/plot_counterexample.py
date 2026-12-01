"""Draw the labelled witness as PNG and vector PDF. Run from any directory."""

from itertools import combinations
from math import cos, pi, sin
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection

OUT = Path(__file__).resolve().parents[1] / "figures"


def main():
    OUT.mkdir(exist_ok=True)
    fig, ax = plt.subplots(figsize=(7.0, 3.35), layout="constrained")
    ax.set_aspect("equal")
    ax.axis("off")
    # Each heptagon has vertex 0 at the origin. The two drawings are mirror images.
    for side, start, color in [(-1, 1, "#27648B"), (1, 7, "#9C4A2B")]:
        vertices = {0: (0.0, 0.0)}
        for k in range(1, 7):
            angle = 2*pi*k/7
            vertices[start+k-1] = (side*(1-cos(angle)), sin(angle))
        segments = [(vertices[i], vertices[j]) for i, j in combinations(vertices, 2)]
        ax.add_collection(LineCollection(segments, colors=color, alpha=0.6, linewidths=0.95))
        for label, (x, y) in vertices.items():
            if label:
                ax.scatter(x, y, s=210, color=color, zorder=3)
                ax.text(x, y, str(label), ha="center", va="center", color="white",
                        fontsize=8.5, zorder=4)
    ax.scatter(0, 0, s=250, color="#202630", zorder=5)
    ax.text(0, 0, "0", ha="center", va="center", color="white", fontsize=9, zorder=6)
    ax.set(xlim=(-2.13, 2.13), ylim=(-1.13, 1.13))
    for ext in ("pdf", "png", "svg"):
        fig.savefig(OUT / f"counterexample.{ext}", dpi=200, bbox_inches="tight", pad_inches=0.03)
    plt.close(fig)


if __name__ == "__main__":
    main()
