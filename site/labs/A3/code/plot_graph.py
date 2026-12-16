"""Draw a graph written by graph.cc.

Usage:  python3 plot_graph.py graph.txt

The file holds a title on the first line, then "V x y" for each vertex and
"E v1 v2 h" for each edge, where h = 1 marks edges to highlight (for
example a minimum spanning tree), drawn thick and blue.
"""
import sys
import matplotlib.pyplot as plt

with open(sys.argv[1] if len(sys.argv) > 1 else "graph.txt") as f:
    title = f.readline().strip()
    x, y, edges = [], [], []
    for line in f:
        parts = line.split()
        if parts and parts[0] == "V":
            x.append(float(parts[1]))
            y.append(float(parts[2]))
        elif parts and parts[0] == "E":
            edges.append((int(parts[1]), int(parts[2]), parts[3] == "1"))

fig, ax = plt.subplots()
for v1, v2, highlight in edges:
    ax.plot([x[v1], x[v2]], [y[v1], y[v2]], color="blue" if highlight else "red",
            lw=3 if highlight else 1, zorder=2 if highlight else 1)
ax.scatter(x, y, s=250, color="salmon", edgecolors="black", zorder=3)
for i in range(len(x)):
    ax.text(x[i], y[i], str(i), ha="center", va="center", fontsize=8, zorder=4)
if title:
    ax.set_title(title)
ax.set_aspect("equal")
ax.axis("off")
plt.show()
