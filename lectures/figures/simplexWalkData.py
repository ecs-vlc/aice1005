"""The outline picture of linearprog.tex (replacing Simplex_description.png,
a web image): a polytope in 3-D and the path the simplex method takes along
its edges, from the worst vertex to the best, always moving to the
neighbouring vertex that improves the objective most.  The polytope is the
convex hull of random points; it is projected here and drawn in 2-D by
simplexWalk.asy, with hidden edges dashed.  Writes simplexWalk_data.asy.
Run with /opt/miniconda3/bin/python.
"""
import numpy as np
from scipy.spatial import ConvexHull

def polytope(seed):
    # random points on an ellipsoid: every one is a vertex of the hull
    r = np.random.default_rng(seed)
    p = r.normal(size=(22, 3))
    return p / np.linalg.norm(p, axis=1, keepdims=True) * [1.6, 1.1, 0.9]


SEED = 2                        # chosen so that the walk takes 4 steps
pts = polytope(SEED)
hull = ConvexHull(pts)
verts = sorted(set(hull.vertices))
# random points are in general position, so every facet is a triangle and
# every triangle side is an edge of the polytope
edges = set()
faceOf = {}
for k, f in enumerate(hull.simplices):
    for a, b in ((f[0], f[1]), (f[1], f[2]), (f[0], f[2])):
        e = (min(a, b), max(a, b))
        edges.add(e)
        faceOf.setdefault(e, []).append(k)
c = np.array([0.3, 0.5, 1.0])                 # maximise c . x
val = pts @ c
nbr = {v: set() for v in verts}
for a, b in edges:
    nbr[a].add(b)
    nbr[b].add(a)
v = min(verts, key=lambda u: val[u])
path = [v]
while True:
    better = [u for u in nbr[v] if val[u] > val[v] + 1e-12]
    if not better:
        break
    v = max(better, key=lambda u: val[u])     # the best improvement
    path.append(v)
assert v == max(verts, key=lambda u: val[u])  # convex: a local optimum is global
print(f"{len(verts)} vertices, {len(edges)} edges; simplex path of {len(path) - 1} steps")

# orthographic projection, viewed from a direction d at right angles to c,
# so that c lies in the picture: further along c on the page is better
d = np.array([1.0, -1.6, 0.9])
d -= (d @ c) / (c @ c) * c
d /= np.linalg.norm(d)
up = np.array([0, 0, 1.0])
ex = np.cross(up, d)
ex /= np.linalg.norm(ex)
ey = np.cross(d, ex)
P = np.stack([pts @ ex, pts @ ey], axis=1)
centre = pts[verts].mean(axis=0)
front = []
for k, f in enumerate(hull.simplices):
    n = np.cross(pts[f[1]] - pts[f[0]], pts[f[2]] - pts[f[0]])
    if n @ (pts[f[0]] - centre) < 0:
        n = -n                                     # outward normal
    front.append(n @ d > 0)
visible = [any(front[k] for k in faceOf[e]) for e in sorted(edges)]

with open("simplexWalk_data.asy", "w") as fh:
    fh.write("// written by simplexWalkData.py -- do not edit\n")
    fh.write("pair[] V = {" + ", ".join(f"({x:.4f}, {y:.4f})" for x, y in P) + "};\n")
    fh.write("int[][] edge = {" + ", ".join(f"{{{a}, {b}}}" for a, b in sorted(edges)) + "};\n")
    fh.write("bool[] seen = {" + ", ".join("true" if s else "false" for s in visible) + "};\n")
    fh.write("int[] walk = {" + ", ".join(map(str, path)) + "};\n")
    up2 = np.array([c @ ex, c @ ey])
    fh.write(f"pair cdir = ({up2[0]:.4f}, {up2[1]:.4f});\n")
