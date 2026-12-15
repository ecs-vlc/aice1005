"""The toy dynamic-programming problem of dynamic_programming.tex: the
cheapest path from (0,0) to (8,0) on a diamond lattice, each step going
diagonally up or down to the next column.  Writes lattice_data.asy for
lattice.asy.

The weights are those of the old MetaPost animation (dynamicprog.mp, which
drew them at random); the old problem slide (lattice_prob.mp) had drawn a
different random set by mistake.  Run with /opt/miniconda3/bin/python.
"""
import itertools

n = 8
# (i, j, 'u') is the link (i,j) -> (i+1,j+1); (i, j, 'd') is (i,j) -> (i+1,j-1)
w = {
    (0,  0, 'd'): 2, (0,  0, 'u'): 8,
    (1, -1, 'd'): 6, (1, -1, 'u'): 4, (1,  1, 'd'): 7, (1,  1, 'u'): 1,
    (2, -2, 'd'): 9, (2, -2, 'u'): 8, (2,  0, 'd'): 6, (2,  0, 'u'): 5, (2,  2, 'd'): 3, (2,  2, 'u'): 4,
    (3, -3, 'd'): 3, (3, -3, 'u'): 5, (3, -1, 'd'): 1, (3, -1, 'u'): 5, (3,  1, 'd'): 4, (3,  1, 'u'): 5, (3,  3, 'd'): 4, (3,  3, 'u'): 4,
    (4, -4, 'u'): 6, (4, -2, 'd'): 7, (4, -2, 'u'): 6, (4,  0, 'd'): 9, (4,  0, 'u'): 5, (4,  2, 'd'): 2, (4,  2, 'u'): 5, (4,  4, 'd'): 3,
    (5, -3, 'u'): 1, (5, -1, 'd'): 6, (5, -1, 'u'): 1, (5,  1, 'd'): 1, (5,  1, 'u'): 2, (5,  3, 'd'): 4,
    (6, -2, 'u'): 5, (6,  0, 'd'): 6, (6,  0, 'u'): 9, (6,  2, 'd'): 5,
    (7, -1, 'u'): 2, (7,  1, 'd'): 1,
}


def end(i, j, d):
    return (i + 1, j + 1) if d == 'u' else (i + 1, j - 1)


sites = sorted({(0, 0)} | {end(*k) for k in w})
assert len(sites) == (n // 2 + 1) ** 2

# forward pass
c = {(0, 0): 0}
for i in range(1, n + 1):
    for (a, b, d), v in w.items():
        q = end(a, b, d)
        if q[0] == i:
            c[q] = min(c.get(q, float('inf')), c[(a, b)] + v)

# backward pass from (n,0): step back along a link that achieves the cost
path = [(n, 0)]
while path[-1] != (0, 0):
    i, j = path[-1]
    for d, pj in (('u', j - 1), ('d', j + 1)):
        if (i - 1, pj, d) in w and c.get((i - 1, pj), 1e9) + w[(i - 1, pj, d)] == c[(i, j)]:
            path.append((i - 1, pj))
            break
path.reverse()

# check against brute force over every path
best = min(sum(w[(i, j, d)] for i, (j, d) in enumerate(zip(js, ds)))
           for ds in itertools.product('ud', repeat=n) if ds.count('u') == n // 2
           for js in [list(itertools.accumulate([0] + [1 if x == 'u' else -1 for x in ds]))[:-1]])
assert best == c[(n, 0)]
print("optimal cost", c[(n, 0)], "path", path)

with open("lattice_data.asy", "w") as f:
    f.write("// written by latticeData.py -- do not edit\n")
    f.write(f"int n = {n};\n")
    keys = sorted(w)
    f.write("int[][] link = {" + ", ".join(
        f"{{{i}, {j}, {1 if d == 'u' else -1}, {w[(i, j, d)]}}}" for i, j, d in keys) + "};\n")
    f.write("int[][] site = {" + ", ".join(
        f"{{{i}, {j}, {c[(i, j)]}}}" for i, j in sites) + "};\n")
    f.write("int[][] path = {" + ", ".join(f"{{{i}, {j}}}" for i, j in path) + "};\n")
