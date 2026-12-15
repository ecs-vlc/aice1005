"""Data for npFigures.asy (np.tex), all checked here:
  * the vertex cover example: a minimum cover (9 vertices, found by brute
    force) of the graph that VertexCover.mp used to draw
  * the reduction from 3-SAT to vertex cover for the lecture's formula:
    the graph, a failing and a satisfying assignment, and the covers they
    give; brute force confirms that the smallest cover has n + 2m vertices
    exactly because the formula is satisfiable
Writes np_data.asy.  Run with /opt/miniconda3/bin/python.
"""
import itertools

out = ["// written by npData.py -- do not edit"]


def covers(edges, chosen):
    return all(a in chosen or b in chosen for a, b in edges)


def min_cover(nodes, edges):
    for k in range(len(nodes) + 1):
        found = [set(s) for s in itertools.combinations(nodes, k) if covers(edges, set(s))]
        if found:
            return k, found


# ---- vertex cover example (positions from the old VertexCover.mp, in mm) ----
pos = [(189.822, 73.8316), (4.45207, 11.8466), (11.9753, 56.1887), (121.298, 89.7917),
       (101.131, 45.5083), (165.512, 36.5268), (32.7797, 52.7991), (165.464, 73.9053),
       (145.551, 5.7556), (104.401, 1.0191), (53.6885, 8.99899), (69.3849, 24.5456),
       (89.5291, 90.5091), (58.6544, 68.2558), (117.501, 25.4816)]
E = [(0, 7), (0, 5), (1, 2), (1, 10), (2, 6), (3, 8), (3, 12), (3, 4), (3, 5), (4, 11),
     (4, 13), (4, 14), (4, 7), (4, 12), (5, 7), (5, 14), (5, 8), (6, 11), (6, 10), (6, 13),
     (7, 14), (8, 14), (8, 9), (9, 14), (9, 11), (10, 11), (11, 13), (11, 14), (11, 12), (12, 13)]
k, found = min_cover(range(len(pos)), E)
shown = {1, 4, 5, 6, 7, 8, 9, 11, 12}        # the cover on the old slide
assert shown in found
print(f"vertex cover: minimum {k}, {len(found)} minimum covers")
out.append("pair[] vcPos = {" + ", ".join(f"({x/20:.3f}, {y/20:.3f})" for x, y in pos) + "};")
out.append("int[][] vcEdge = {" + ", ".join(f"{{{a}, {b}}}" for a, b in E) + "};")
out.append("int[] vcCover = {" + ", ".join(map(str, sorted(shown))) + "};")
out.append(f"int vcK = {k};")

# ---- 3-SAT to vertex cover --------------------------------------------------
# (x0 or not x1 or x2) and (not x0 or x2 or not x3) and (x1 or not x2 or x3)
clauses = [[(0, True), (1, False), (2, True)],
           [(0, False), (2, True), (3, False)],
           [(1, True), (2, False), (3, True)]]
n, m = 4, len(clauses)
# nodes: literal (i, b); clause corner (c, k)
lit = [(i, b) for i in range(n) for b in (True, False)]
corner = [(c, k) for c in range(m) for k in range(3)]
nodes = [("x",) + l for l in lit] + [("c",) + cc for cc in corner]
edges = [(("x", i, True), ("x", i, False)) for i in range(n)]
edges += [(("c", c, a), ("c", c, b)) for c in range(m) for a, b in ((0, 1), (1, 2), (0, 2))]
edges += [(("c", c, k), ("x",) + clauses[c][k]) for c in range(m) for k in range(3)]
K = n + 2 * m
kmin, _ = min_cover(nodes, edges)
sat = any(all(any(x[i] == b for i, b in cl) for cl in clauses)
          for x in itertools.product((True, False), repeat=n))
assert sat and kmin == K
print(f"3-SAT: n = {n}, m = {m}, smallest cover {kmin} = n + 2m")


def attempt(x):
    """The cover of size n + 2m that an assignment suggests: each true
    literal, and in each triangle every corner but one whose literal is
    true (or, if none is, every corner but the first).  Returns the cover
    and the edges it leaves uncovered."""
    chosen = {("x", i, x[i]) for i in range(n)}
    for c, cl in enumerate(clauses):
        true = [k for k, (i, b) in enumerate(cl) if x[i] == b]
        leave = true[0] if true else 0
        chosen |= {("c", c, k) for k in range(3) if k != leave}
    assert len(chosen) == K
    return chosen, [e for e in edges if e[0] not in chosen and e[1] not in chosen]


tries = [(True, False, False, True), (True, False, True, True)]
for t, x in enumerate(tries):
    chosen, bad = attempt(x)
    print(f"try {x}: uncovered {bad}")
    out.append(f"bool[] try{t}X = {{" + ", ".join("true" if v else "false" for v in x) + "};")
    out.append(f"int[][] try{t}Corner = {{" + ", ".join(
        f"{{{c}, {k}}}" for (_, c, k) in sorted(v for v in chosen if v[0] == "c")) + "};")
    out.append(f"int[][] try{t}Bad = {{" + ", ".join(
        f"{{{a[1]}, {a[2]}, {b[1]}, {int(b[2])}}}" for a, b in bad) + "};")
    out.append(f"int try{t}BadClause = {[c for c, cl in enumerate(clauses) if not any(x[i] == b for i, b in cl)][0] if bad else -1};")
assert attempt(tries[0])[1] and not attempt(tries[1])[1]
out.append("int[][][] clause = {" + ", ".join(
    "{" + ", ".join(f"{{{i}, {int(b)}}}" for i, b in cl) + "}" for cl in clauses) + "};")
out.append(f"int nVar = {n}, mClause = {m}, kCover = {K};")

with open("np_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
