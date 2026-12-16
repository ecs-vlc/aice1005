"""Draw a graph colouring written by graph_colouring.cc.

Usage:  python3 plot_colouring.py colouring.txt

The file holds "n cost" on the first line, then "x y colour" for each
vertex, then "i j" for each edge.  Edges joining two vertices of the same
colour (colour conflicts) are drawn in red.
"""
import sys
import matplotlib.pyplot as plt

colours = ["red", "yellow", "blue", "green", "cyan", "magenta", "orange", "brown"]

with open(sys.argv[1] if len(sys.argv) > 1 else "colouring.txt") as f:
    n, cost = map(int, f.readline().split())
    x, y, colour = [], [], []
    for _ in range(n):
        xi, yi, ci = f.readline().split()
        x.append(float(xi))
        y.append(float(yi))
        colour.append(int(ci))
    edges = [tuple(map(int, line.split())) for line in f if line.strip()]

fig, ax = plt.subplots()
for i, j in edges:
    conflict = colour[i] == colour[j]
    ax.plot([x[i], x[j]], [y[i], y[j]], color="red" if conflict else "black",
            lw=2 if conflict else 1, zorder=1)
ax.scatter(x, y, s=300, c=[colours[c] for c in colour], edgecolors="black", zorder=2)
for i in range(n):
    ax.text(x[i], y[i], str(i), ha="center", va="center", fontsize=8, zorder=3)
ax.set_title(f"{n} vertices, {cost} colour conflicts")
ax.set_aspect("equal")
ax.axis("off")
plt.show()
