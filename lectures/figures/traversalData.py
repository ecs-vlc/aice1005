"""Simulates the pseudo-code of traversal.tex (bfs, dfs, topological sort)
step by step on fixed graphs and records every frame for
traversalFigures.asy, so the animations show exactly what the code does.
Also computes the articulation-vertex, edge-type and strongly-connected-
component figures.  Writes traversal_data.asy.

Run with /opt/miniconda3/bin/python (needs networkx).
"""
import networkx as nx

out = ["// written by traversalData.py -- do not edit"]


def arr(name, typ, v):
    out.append(f"{typ}[] {name} = {{" + ", ".join(map(str, v)) + "};")


def arr2(name, typ, vv):
    out.append(f"{typ}[][] {name} = {{" +
               ", ".join("{" + ", ".join(map(str, v)) + "}" for v in vv) + "};")


def strs(name, v):
    out.append(f"string[] {name} = {{" + ", ".join(f'"{x}"' for x in v) + "};")


def pairs(name, v):
    out.append(f"pair[] {name} = {{" +
               ", ".join(f"({x:.2f}, {y:.2f})" for x, y in v) + "};")


# ---- the graph searched by BFS and DFS -----------------------------------
pos = [(0, 2), (1.6, 3.4), (1.6, 0.6), (3.2, 2.0), (4.8, 3.4), (4.8, 0.6),
       (6.4, 2.0), (3.2, 4.4)]
edges = [(0, 1), (0, 2), (1, 3), (2, 3), (1, 7), (3, 4), (3, 5), (4, 6),
         (5, 6), (4, 7)]
n = len(pos)
adj = [sorted(v for e in edges for v in e if u in e and v != u) for u in range(n)]
pairs("gPos", pos)
arr2("gEdges", "int", edges)

U, D, P = "u", "d", "p"


def bfs_frames():
    frames = []
    state = [U] * n
    parent = [-1] * n
    q = []

    def snap(lines, cur=-1, nb=-1, note=""):
        frames.append(dict(lines=lines, cur=cur, nb=nb, state="".join(state),
                           q=list(q), parent=list(parent), note=note))

    snap((0, 0))
    state[0] = D
    q.append(0)
    snap((1, 2), note="start at 0")
    while q:
        node = q.pop(0)
        state[node] = P
        snap((3, 6), cur=node, note=f"take {node} from the front of the queue")
        for nb in adj[node]:
            if state[nb] == P:
                snap((7, 8), node, nb, f"{nb} already processed: skip")
            elif state[nb] == U:
                state[nb] = D
                parent[nb] = node
                q.append(nb)
                snap((8, 13), node, nb, f"discover {nb}: parent {node}, join the queue")
            else:
                snap((8, 10), node, nb, f"{nb} already in the queue: just processEdge")
        snap((16, 16), cur=node, note=f"finished with {node}")
    snap((17, 18), note="queue empty: done")
    return frames


def dfs_frames():
    frames = []
    state = [U] * n
    parent = [-1] * n
    entry = [0] * n
    exit_ = [0] * n
    time = [0]
    stack = []
    back = []

    def snap(lines, cur=-1, nb=-1, note=""):
        frames.append(dict(lines=lines, cur=cur, nb=nb, state="".join(state),
                           q=list(stack), parent=list(parent), entry=list(entry),
                           exit=list(exit_), back=[list(b) for b in back], note=note))

    def dfs(node):
        state[node] = D
        time[0] += 1
        entry[node] = time[0]
        stack.append(node)
        snap((1, 3), node, note=f"enter {node} at time {time[0]}")
        for nb in adj[node]:
            if state[nb] == U:
                parent[nb] = node
                snap((5, 8), node, nb, f"tree edge {node}--{nb}: go deeper")
                dfs(nb)
                snap((4, 4), node, note=f"back in {node}")
            elif state[nb] == D and nb != parent[node]:
                back.append((node, nb))
                snap((9, 11), node, nb, f"back edge {node}--{nb}")
            else:
                why = "the parent" if nb == parent[node] else "processed"
                snap((9, 10), node, nb, f"{nb} is {why}: skip")
        state[node] = P
        time[0] += 1
        exit_[node] = time[0]
        stack.pop()
        snap((14, 16), node, note=f"leave {node} at time {time[0]}")

    snap((0, 0))
    dfs(0)
    return frames


def emit(prefix, frames, extra=()):
    arr(prefix + "Lo", "int", [f["lines"][0] for f in frames])
    arr(prefix + "Hi", "int", [f["lines"][1] for f in frames])
    arr(prefix + "Cur", "int", [f["cur"] for f in frames])
    arr(prefix + "Nb", "int", [f["nb"] for f in frames])
    strs(prefix + "State", [f["state"] for f in frames])
    arr2(prefix + "Q", "int", [f["q"] for f in frames])
    arr2(prefix + "Parent", "int", [f["parent"] for f in frames])
    strs(prefix + "Note", [f["note"] for f in frames])
    for key in extra:
        if key == "back":
            out.append(f"int[][][] {prefix}Back = {{" + ", ".join(
                "{" + ", ".join("{%d, %d}" % tuple(b) for b in f["back"]) + "}"
                for f in frames) + "};")
        else:
            arr2(prefix + key.capitalize(), "int", [f[key] for f in frames])


bf = bfs_frames()
df = dfs_frames()
emit("bfs", bf)
emit("dfs", df, ("entry", "exit", "back"))
print("bfs frames", len(bf), " dfs frames", len(df))

# BFS distances must equal the tree depths (shortest paths)
G = nx.Graph(edges)
dist = nx.single_source_shortest_path_length(G, 0)
par = bf[-1]["parent"]
for v in range(n):
    d, u = 0, v
    while par[u] >= 0:
        u, d = par[u], d + 1
    assert d == dist[v], (v, d, dist[v])

# ---- articulation vertices -----------------------------------------------
apos = [(0, 1.5), (1.4, 2.6), (1.4, 0.4), (2.8, 1.5), (4.2, 2.6), (4.2, 0.4),
        (5.6, 1.5), (7.0, 2.6), (7.0, 0.4), (8.4, 1.5)]
aedges = [(0, 1), (0, 2), (1, 3), (2, 3), (3, 4), (3, 5), (4, 5), (5, 6),
          (6, 7), (6, 8), (7, 9), (8, 9)]
A = nx.Graph(aedges)
cut = sorted(nx.articulation_points(A))
aadj = [sorted(A[v]) for v in range(len(apos))]
entry, low, parent, tree, back = {}, {}, {}, [], []
t = [0]


def dfs_low(v, p):
    t[0] += 1
    entry[v] = low[v] = t[0]
    parent[v] = p
    for w in aadj[v]:
        if w not in entry:
            tree.append((v, w))
            dfs_low(w, v)
            low[v] = min(low[v], low[w])
        elif w != p and entry[w] < entry[v]:
            back.append((v, w))
            low[v] = min(low[v], entry[w])


dfs_low(0, -1)
mine = sorted(v for v in range(len(apos)) if parent[v] >= 0 and False) or []
for v in range(1, len(apos)):
    p = parent[v]
    if p != 0 and low[v] >= entry[p]:
        mine.append(p)
if sum(1 for (a, b) in tree if a == 0) > 1:
    mine.append(0)
assert sorted(set(mine)) == cut, (mine, cut)
pairs("aPos", apos)
arr2("aTree", "int", tree)
arr2("aBack", "int", back)
arr("aEntry", "int", [entry[v] for v in range(len(apos))])
arr("aLow", "int", [low[v] for v in range(len(apos))])
arr("aCut", "int", cut)
print("articulation vertices", cut)

# ---- topological sort: a build ---------------------------------------------
names = ["zig.cc", "boz.h", "zag.cc", "yow.h", "daz.h", "bar.cc", "zow.h",
         "foo.cc", "zig.o", "zag.o", "bar.o", "foo.o", "libfoo.a",
         "libzigzag.a"]
idx = {s: i for i, s in enumerate(names)}
deps = [("zig.cc", "zig.o"), ("boz.h", "zig.o"), ("boz.h", "zag.o"),
        ("boz.h", "bar.o"), ("zag.cc", "zag.o"), ("yow.h", "zag.o"),
        ("yow.h", "bar.o"), ("daz.h", "bar.o"), ("daz.h", "foo.o"),
        ("bar.cc", "bar.o"), ("zow.h", "foo.o"), ("foo.cc", "foo.o"),
        ("bar.o", "libfoo.a"), ("foo.o", "libfoo.a"), ("zig.o", "libzigzag.a"),
        ("zag.o", "libzigzag.a"), ("libfoo.a", "libzigzag.a")]
tedges = [(idx[a], idx[b]) for a, b in deps]
m = len(names)
tadj = [sorted(b for a, b in tedges if a == u) for u in range(m)]
tpos = [(1.55 * k, 3.0) for k in range(8)] + \
       [(0.75, 1.8), (3.1, 1.8), (7.0, 1.8), (10.0, 1.8), (8.5, 0.9), (4.5, 0.0)]
tf = []
state = [U] * m
finished = []


def tsnap(cur, note):
    tf.append(dict(cur=cur, state="".join(state), fin=list(finished), note=note))


tsnap(-1, "")


def tdfs(v):
    state[v] = D
    tsnap(v, f"enter {names[v]}")
    for w in tadj[v]:
        if state[w] == U:
            tdfs(w)
        elif state[w] == D:
            raise ValueError("cycle")
    state[v] = P
    finished.append(v)
    tsnap(v, f"{names[v]} finished: push it")


for v in range(m):
    if state[v] == U:
        tdfs(v)
order = finished[::-1]
pos_in = {v: k for k, v in enumerate(order)}
assert all(pos_in[a] < pos_in[b] for a, b in tedges)
strs("tNames", names)
pairs("tPos", tpos)
arr2("tEdges", "int", tedges)
arr("tCur", "int", [f["cur"] for f in tf])
strs("tState", [f["state"] for f in tf])
arr2("tFin", "int", [f["fin"] for f in tf])
strs("tNote", [f["note"] for f in tf])
print("topological frames", len(tf))

# ---- DFS edge types in a digraph -------------------------------------------
dpos = [(0, 2), (2, 3.2), (2, 0.8), (4, 3.2), (4, 0.8), (6, 2)]
dedges = [(0, 1), (0, 2), (1, 3), (3, 0), (1, 4), (2, 4), (4, 5), (0, 5),
          (5, 3)]
dadj = [sorted(b for a, b in dedges if a == u) for u in range(6)]
ent, ext, kind, tm = {}, {}, {}, [0]


def ddfs(v):
    tm[0] += 1
    ent[v] = tm[0]
    for w in dadj[v]:
        if w not in ent:
            kind[(v, w)] = 0                     # tree
            ddfs(w)
        elif w not in ext:
            kind[(v, w)] = 1                     # back
        elif ent[w] > ent[v]:
            kind[(v, w)] = 2                     # forward
        else:
            kind[(v, w)] = 3                     # cross
    tm[0] += 1
    ext[v] = tm[0]


ddfs(0)
pairs("dPos", dpos)
arr2("dEdges", "int", dedges)
arr("dKind", "int", [kind[e] for e in dedges])
arr("dEntry", "int", [ent[v] for v in range(6)])
arr("dExit", "int", [ext[v] for v in range(6)])
print("edge kinds", [kind[e] for e in dedges])
assert {0, 1, 2, 3} <= set(kind.values())

# ---- strongly connected components -----------------------------------------
spos = [(0, 0), (1.5, 1.2), (1.5, -1.2), (3.6, 1.2), (3.6, -1.2), (5.4, 0),
        (6.9, 1.2), (6.9, -1.2), (8.4, 0)]
sedges = [(0, 1), (1, 2), (2, 0), (1, 3), (2, 4), (3, 4), (4, 3), (4, 5),
          (5, 6), (6, 7), (7, 5), (6, 8)]
S = nx.DiGraph(sedges)
comps = list(nx.strongly_connected_components(S))
comp = [next(k for k, c in enumerate(comps) if v in c) for v in range(len(spos))]
pairs("sPos", spos)
arr2("sEdges", "int", sedges)
arr("sComp", "int", comp)
print("scc", comps)

with open("traversal_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
