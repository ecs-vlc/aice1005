"""Data for searchFigures.asy (search.tex), all computed rather than drawn
by hand:
  * the breadth-first search tree of an 8-puzzle, down to the goal
  * minimax values and alpha-beta pruning on a tic-tac-toe position
  * the dodecahedron (Hamilton's icosian game) and a Hamilton cycle on it
Writes search_data.asy.  Run with /opt/miniconda3/bin/python.
"""
from collections import deque
import numpy as np
import networkx as nx

out = ["// written by searchData.py -- do not edit"]

# ---- 8-puzzle BFS -----------------------------------------------------------
start = (2, 8, 3, 1, 6, 4, 7, 0, 5)
goal = (1, 2, 3, 8, 0, 4, 7, 6, 5)


def moves(s):
    i = s.index(0)
    r, c = divmod(i, 3)
    res = []
    for dr, dc in ((-1, 0), (0, -1), (0, 1), (1, 0)):
        rr, cc = r + dr, c + dc
        if 0 <= rr < 3 and 0 <= cc < 3:
            j = rr * 3 + cc
            t = list(s)
            t[i], t[j] = t[j], t[i]
            res.append(tuple(t))
    return res


parent, depth, order = {start: None}, {start: 0}, []
q = deque([start])
while q:
    s = q.popleft()
    order.append(s)
    if s == goal:
        break
    for t in moves(s):
        if t not in parent:
            parent[t] = s
            depth[t] = depth[s] + 1
            q.append(t)
# keep depths 0..4, and the goal
keep = [s for s in parent if depth[s] <= 4] + [goal]
num = {s: k + 1 for k, s in enumerate(order)}          # expansion order
path = []
s = goal
while s is not None:
    path.append(s)
    s = parent[s]
# layout: leaves left to right, parents centred over their children
children = {s: [t for t in keep if parent.get(t) == s] for s in keep}
x, nextx = {}, [0.0]


def place(s):
    kids = children[s]
    if not kids:
        x[s] = nextx[0]
        nextx[0] += 1.0
    else:
        for k in kids:
            place(k)
        x[s] = (x[kids[0]] + x[kids[-1]]) / 2


place(start)
idx = {s: k for k, s in enumerate(keep)}
out.append("pair[] pzPos = {" + ", ".join(
    f"({x[s]:.2f}, {-depth[s]*1.55:.2f})" for s in keep) + "};")
out.append("string[] pzTiles = {" + ", ".join(
    '"' + "".join(map(str, s)) + '"' for s in keep) + "};")
out.append("int[] pzParent = {" + ", ".join(
    str(idx[parent[s]]) if parent[s] is not None else "-1" for s in keep) + "};")
out.append("int[] pzNum = {" + ", ".join(str(num.get(s, 0)) for s in keep) + "};")
out.append("int[] pzPath = {" + ", ".join(str(idx[s]) for s in path) + "};")
print("8-puzzle: drew", len(keep), "states; goal at depth", depth[goal],
      "after expanding", len(order))

# ---- tic-tac-toe minimax with alpha-beta ----------------------------------
# the position of the old figure: O O X / X . O / . . X, X to move
board0 = "OOXX.O..X"
lines = [(0, 1, 2), (3, 4, 5), (6, 7, 8), (0, 3, 6), (1, 4, 7), (2, 5, 8),
         (0, 4, 8), (2, 4, 6)]


def winner(b):
    for a, c, d in lines:
        if b[a] != "." and b[a] == b[c] == b[d]:
            return b[a]
    return None


nodes = []          # (board, depth, parent, move, value, pruned)


def plain_minimax(b, player):
    w = winner(b)
    if w:
        return 1 if w == "X" else -1
    if "." not in b:
        return 0
    vals = [plain_minimax(b[:i] + player + b[i+1:], "O" if player == "X" else "X")
            for i in range(9) if b[i] == "."]
    return max(vals) if player == "X" else min(vals)


def alphabeta(b, player, alpha, beta, par, d):
    me = len(nodes)
    nodes.append([b, d, par, 0, 0])
    w = winner(b)
    if w or "." not in b:
        v = (1 if w == "X" else -1) if w else 0
        nodes[me][3] = v
        return v
    kids = [i for i in range(9) if b[i] == "."]
    best = -2 if player == "X" else 2
    for k, i in enumerate(kids):
        child = b[:i] + player + b[i+1:]
        v = alphabeta(child, "O" if player == "X" else "X", alpha, beta, me, d + 1)
        if player == "X":
            best = max(best, v)
            alpha = max(alpha, v)
        else:
            best = min(best, v)
            beta = min(beta, v)
        if alpha >= beta:
            # the remaining children are pruned: record them unexplored
            for j in kids[k + 1:]:
                nodes.append([b[:j] + player + b[j+1:], d + 1, me, None, 1])
            break
    nodes[me][3] = best
    return best


root = alphabeta(board0, "X", -2, 2, -1, 0)
assert root == plain_minimax(board0, "X")
for nd in nodes:
    if len(nd) == 5 and nd[3] is None:
        pass
pruned = [1 if (len(n) == 5 and n[3] is None) else 0 for n in nodes]
# full tree values (for the pruned subtrees, shown greyed) come from minimax
vals = [n[3] if n[3] is not None else 99 for n in nodes]
# layout
kids = {k: [j for j, n in enumerate(nodes) if n[2] == k] for k in range(len(nodes))}
xx, nx_ = {}, [0.0]


def place2(k):
    if not kids[k]:
        xx[k] = nx_[0]
        nx_[0] += 1.0
    else:
        for j in kids[k]:
            place2(j)
        xx[k] = (xx[kids[k][0]] + xx[kids[k][-1]]) / 2


place2(0)
out.append("pair[] ttPos = {" + ", ".join(
    f"({xx[k]*1.8:.2f}, {-nodes[k][1]*2.1:.2f})" for k in range(len(nodes))) + "};")
out.append("string[] ttBoard = {" + ", ".join('"' + n[0] + '"' for n in nodes) + "};")
out.append("int[] ttParent = {" + ", ".join(str(n[2]) for n in nodes) + "};")
out.append("int[] ttValue = {" + ", ".join(map(str, vals)) + "};")
out.append("int[] ttPruned = {" + ", ".join(map(str, pruned)) + "};")
print("tic-tac-toe: value", root, "nodes", len(nodes), "pruned", sum(pruned))

# ---- dodecahedron and a Hamilton cycle --------------------------------------
D = nx.dodecahedral_graph()
ok, emb = nx.check_planarity(D)
faces, seen = [], set()
for u, v in emb.edges():
    if (u, v) not in seen:
        f = emb.traverse_face(u, v, mark_half_edges=seen)
        faces.append(f)
outer = next(f for f in faces if len(f) == 5)
n = len(D)
P = np.zeros((n, 2))
for k, v in enumerate(outer):
    a = np.pi / 2 + 2 * np.pi * k / 5
    P[v] = 3 * np.array([np.cos(a), np.sin(a)])
# rings by distance from the outer face: 5 + 5 + 5 + 5 vertices; each
# vertex sits at the (circular) mean angle of its neighbours one ring out
layer = {v: 0 for v in outer}
frontier = list(outer)
while len(layer) < n:
    nxt = []
    for v in frontier:
        for w in D[v]:
            if w not in layer:
                layer[w] = layer[v] + 1
                nxt.append(w)
    frontier = nxt
radius = [3.0, 2.1, 1.45, 0.8]
angle = {v: np.pi / 2 + 2 * np.pi * k / 5 for k, v in enumerate(outer)}
for L in range(1, 4):
    for v in [u for u in D if layer[u] == L]:
        outs = [w for w in D[v] if layer[w] == L - 1]
        angle[v] = np.angle(sum(np.exp(1j * angle[w]) for w in outs))
for v in D:
    P[v] = radius[layer[v]] * np.array([np.cos(angle[v]), np.sin(angle[v])])
assert len(set(map(tuple, np.round(P, 3)))) == n
cyc = [0]


def ham():
    if len(cyc) == n:
        return cyc[0] in D[cyc[-1]]
    for w in sorted(D[cyc[-1]]):
        if w not in cyc:
            cyc.append(w)
            if ham():
                return True
            cyc.pop()
    return False


assert ham()
out.append("pair[] dPos = {" + ", ".join(f"({x:.3f}, {y:.3f})" for x, y in P) + "};")
out.append("int[][] dEdges = {" + ", ".join(f"{{{u}, {v}}}" for u, v in D.edges()) + "};")
out.append("int[] dCycle = {" + ", ".join(map(str, cyc)) + "};")

with open("search_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
