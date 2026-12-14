"""Graphs for graphs.tex, with the answers each figure claims computed here
rather than drawn by hand: minimum spanning tree, minimum vertex cover,
colourings with the fewest colours, a Hamilton cycle, a maximum clique,
and an isomorphic relabelling.  Writes graphs_data.asy for graphFigures.asy.

Run with /opt/miniconda3/bin/python (needs numpy and networkx).  Seeds are
fixed, so the figures are reproducible.
"""
import itertools
import math
import numpy as np
import networkx as nx

out = ["// written by graphsData.py -- do not edit"]


def write_pairs(name, pos):
    out.append(f"pair[] {name} = {{" +
               ", ".join(f"({x:.2f}, {y:.2f})" for x, y in pos) + "};")


def write_edges(name, edges):
    out.append(f"int[][] {name} = {{" +
               ", ".join(f"{{{a}, {b}}}" for a, b in edges) + "};")


def write_ints(name, v):
    out.append(f"int[] {name} = {{" + ", ".join(str(int(x)) for x in v) + "};")


def write_strings(name, v):
    out.append(f"string[] {name} = {{" + ", ".join(f'"{x}"' for x in v) + "};")


def spread_points(n, w, h, dmin, rng):
    """n points in a w x h box, no two closer than dmin."""
    pts = []
    while len(pts) < n:
        p = rng.uniform((0, 0), (w, h))
        if all(np.hypot(*(p - q)) >= dmin for q in pts):
            pts.append(p)
    return np.array(pts)


def near_graph(pts, k):
    """Each point joined to its k nearest neighbours (a sparse, roughly
    planar graph)."""
    G = nx.Graph()
    G.add_nodes_from(range(len(pts)))
    for i, p in enumerate(pts):
        d = np.hypot(*(pts - p).T)
        for j in np.argsort(d)[1:k + 1]:
            G.add_edge(i, int(j))
    return G


def min_colouring(G):
    """A colouring with the fewest colours, by trying k = 1, 2, ... with
    backtracking (fine for the small graphs here)."""
    order = sorted(G, key=G.degree, reverse=True)
    for k in range(1, len(G) + 1):
        col = {}

        def place(i):
            if i == len(order):
                return True
            v = order[i]
            used = {col[u] for u in G[v] if u in col}
            for c in range(k):
                if c not in used:
                    col[v] = c
                    if place(i + 1):
                        return True
                    del col[v]
            return False

        if place(0):
            return [col[v] for v in range(len(G))], k


def min_vertex_cover(G):
    for k in range(len(G) + 1):
        for S in itertools.combinations(G, k):
            s = set(S)
            if all(u in s or v in s for u, v in G.edges):
                return sorted(s)


def hamilton_cycle(G):
    n = len(G)
    path = [0]

    def extend():
        if len(path) == n:
            return path[0] in G[path[-1]]
        for v in sorted(G[path[-1]]):
            if v not in path:
                path.append(v)
                if extend():
                    return True
                path.pop()
        return False

    return path if extend() else None


# ---- a small graph for the definitions and the representations ----------
pos_small = [(0, 2.2), (1.6, 3.0), (3.2, 2.4), (0.6, 0.6), (2.2, 1.2),
             (3.8, 0.4), (4.6, 1.8)]
edges_small = [(0, 1), (0, 3), (1, 2), (1, 4), (2, 4), (2, 6), (3, 4),
               (4, 5), (5, 6), (1, 3)]
# directions for the digraph version (each pair as written, plus one back)
arcs_small = edges_small + [(6, 2)]
weights_small = [7, 4, 5, 6, 3, 8, 5, 4, 2, 6]
write_pairs("posSmall", pos_small)
write_edges("edgesSmall", edges_small)
write_edges("arcsSmall", arcs_small)
write_ints("weightsSmall", weights_small)

# ---- disconnected: two components ----------------------------------------
pos_dis = [(0, 0), (1.4, 0.8), (0.4, 2.0), (1.8, 2.4), (3.6, 0.2), (4.8, 1.2),
           (3.8, 2.2), (5.2, 2.8)]
edges_dis = [(0, 1), (0, 2), (1, 2), (1, 3), (2, 3), (4, 5), (4, 6), (5, 6),
             (5, 7), (6, 7)]
G = nx.Graph(edges_dis)
assert nx.number_connected_components(G) == 2
write_pairs("posDis", pos_dis)
write_edges("edgesDis", edges_dis)
write_ints("compDis", [0 if v < 4 else 1 for v in range(8)])

# ---- a tree with 9 nodes --------------------------------------------------
pos_tree = [(2.4, 3.0), (1.0, 2.0), (3.8, 2.1), (0.2, 0.9), (1.5, 0.8),
            (2.9, 1.0), (4.8, 1.1), (4.0, 0.0), (5.6, 0.1)]
edges_tree = [(0, 1), (0, 2), (1, 3), (1, 4), (2, 5), (2, 6), (6, 7), (6, 8)]
T = nx.Graph(edges_tree)
assert nx.is_tree(T) and len(T) == 9
write_pairs("posTree", pos_tree)
write_edges("edgesTree", edges_tree)

# ---- the bridges of Koenigsberg -------------------------------------------
# land masses: 0 north bank, 1 Kneiphof island, 2 south bank, 3 east island
write_pairs("posKb", [(2.0, 4.0), (2.0, 2.0), (2.0, 0.0), (4.6, 2.0)])
edges_kb = [(0, 1), (0, 1), (1, 2), (1, 2), (0, 3), (1, 3), (2, 3)]
write_edges("edgesKb", edges_kb)
deg = [sum(v in e for e in edges_kb) for v in range(4)]
assert deg == [3, 5, 3, 3]
write_ints("degKb", deg)

# ---- multigraph -------------------------------------------------------------
write_pairs("posMulti", [(0, 0), (2.4, 0), (1.2, 2.0), (3.6, 2.0), (4.8, 0)])
write_edges("edgesMulti", [(0, 1), (0, 1), (0, 2), (1, 2), (1, 2), (1, 2),
                           (2, 3), (1, 3), (3, 4), (3, 4), (1, 4)])

# ---- Christmas cards / colouring -----------------------------------------
rng = np.random.default_rng(11)
pts = spread_points(14, 7.0, 5.0, 1.25, rng)
G = near_graph(pts, 3)
assert nx.is_connected(G)
col, k = min_colouring(G)
names = ["Ann", "Ben", "Cat", "Dan", "Eve", "Fay", "Gus", "Hal", "Ivy", "Jo",
         "Kim", "Liz", "Max", "Ned"]
write_pairs("posFriends", pts)
write_edges("edgesFriends", sorted(G.edges))
write_ints("colFriends", col)
write_strings("namesFriends", names)
out.append(f"int coloursFriends = {k};")
print("friends:", len(G), "people,", G.number_of_edges(), "edges,", k, "colours")

# ---- frequency assignment: transmitters that interfere if close -----------
rng = np.random.default_rng(5)
pts = spread_points(18, 9.0, 5.5, 1.0, rng)
G = nx.Graph()
G.add_nodes_from(range(len(pts)))
reach = 2.3
for i, j in itertools.combinations(range(len(pts)), 2):
    if np.hypot(*(pts[i] - pts[j])) < reach:
        G.add_edge(i, j)
col, k = min_colouring(G)
write_pairs("posFreq", pts)
write_edges("edgesFreq", sorted(G.edges))
write_ints("colFreq", col)
out.append(f"int coloursFreq = {k};")
out.append(f"real reachFreq = {reach};")
print("frequency:", len(G), "transmitters,", G.number_of_edges(),
      "interfering pairs,", k, "frequencies")

# ---- Hamilton cycle --------------------------------------------------------
rng = np.random.default_rng(3)
while True:
    pts = spread_points(10, 6.0, 4.5, 1.2, rng)
    G = near_graph(pts, 3)
    cyc = hamilton_cycle(G) if nx.is_connected(G) else None
    if cyc:
        break
write_pairs("posHam", pts)
write_edges("edgesHam", sorted(G.edges))
write_ints("cycleHam", cyc)
print("hamilton:", cyc)

# ---- minimum spanning tree (cable between cities) --------------------------
rng = np.random.default_rng(8)
pts = spread_points(11, 8.0, 5.0, 1.4, rng)
G = near_graph(pts, 3)
assert nx.is_connected(G)
for u, v in G.edges:
    G[u][v]["weight"] = round(10 * np.hypot(*(pts[u] - pts[v])))
mst = nx.minimum_spanning_tree(G)
edges = sorted(G.edges)
write_pairs("posMst", pts)
write_edges("edgesMst", edges)
write_ints("weightsMst", [G[u][v]["weight"] for u, v in edges])
write_ints("inMst", [1 if mst.has_edge(u, v) else 0 for u, v in edges])
print("mst: total", int(mst.size(weight="weight")), "of",
      int(G.size(weight="weight")))

# ---- vertex cover (guards at corridor junctions) ---------------------------
rng = np.random.default_rng(21)
pts = spread_points(13, 8.0, 5.0, 1.3, rng)
G = near_graph(pts, 2)
assert nx.is_connected(G)
cover = min_vertex_cover(G)
write_pairs("posCover", pts)
write_edges("edgesCover", sorted(G.edges))
write_ints("coverSet", cover)
print("vertex cover:", len(cover), "of", len(G), "junctions")

# ---- isomorphism: one graph, two drawings ---------------------------------
rng = np.random.default_rng(4)
n = 8
while True:
    G = nx.gnm_random_graph(n, 13, seed=int(rng.integers(1 << 30)))
    if nx.is_connected(G):
        break
perm = rng.permutation(n)
H = nx.relabel_nodes(G, {i: int(perm[i]) for i in range(n)})
assert nx.is_isomorphic(G, H)
circle = [(1.6 * math.cos(2 * math.pi * i / n + 0.3),
           1.6 * math.sin(2 * math.pi * i / n + 0.3)) for i in range(n)]
spring = nx.kamada_kawai_layout(H)
write_pairs("posIsoA", circle)
write_edges("edgesIsoA", sorted(G.edges))
write_pairs("posIsoB", [2.0 * spring[i] for i in range(n)])
write_edges("edgesIsoB", sorted(H.edges))

# ---- maximum clique --------------------------------------------------------
rng = np.random.default_rng(9)
pts = spread_points(12, 7.0, 4.5, 1.1, rng)
G = near_graph(pts, 4)
clique = max(nx.find_cliques(G), key=len)
write_pairs("posClique", pts)
write_edges("edgesClique", sorted(G.edges))
write_ints("cliqueSet", sorted(clique))
print("max clique:", sorted(clique), "size", len(clique))

with open("graphs_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
