"""Data for optFigures.asy (optimisation.tex), computed here:
  * greedy_tsp: the nearest-neighbour tour of 15 random cities, and the
    shortest tour (Held-Karp) for comparison
  * twopeaks: a landscape with a low and a high peak, and a steepest-ascent
    climb that gets stuck on the low one
  * simulated_annealing: 20 Metropolis steps on the lecture's 1-D energy
    landscape, starting in a poor local minimum, with the lecture's cooling
    schedule T = 1/(1.2t + 3); the seed is one where the walk climbs out
Writes opt_data.asy.  Run with /opt/miniconda3/bin/python.
"""
import math
import numpy as np

out = ["// written by optData.py -- do not edit"]


def arr(name, xs, fmt="{:.4f}"):
    out.append(f"real[] {name} = {{" + ", ".join(fmt.format(v) for v in xs) + "};")


# ---- greedy TSP ----------------------------------------------------------------
rng = np.random.default_rng(3)
n = 15
city = rng.random((n, 2)) * [1, 2]
d = np.linalg.norm(city[:, None] - city[None], axis=2)
tour, seen = [0], {0}
while len(tour) < n:
    last = tour[-1]
    nxt = min((j for j in range(n) if j not in seen), key=lambda j: d[last, j])
    tour.append(nxt)
    seen.add(nxt)
greedy = sum(d[tour[k], tour[(k + 1) % n]] for k in range(n))
# Held-Karp for the shortest tour
best = {}
for j in range(1, n):
    best[(1 << j, j)] = d[0, j]
for size in range(2, n):
    for S in range(1 << n):
        if S & 1 or bin(S).count("1") != size:
            continue
        for j in range(1, n):
            if S >> j & 1:
                R = S ^ (1 << j)
                best[(S, j)] = min(best[(R, k)] + d[k, j] for k in range(1, n) if R >> k & 1)
full = (1 << n) - 2
shortest = min(best[(full, j)] + d[j, 0] for j in range(1, n))
print(f"greedy tour {greedy:.3f}, shortest {shortest:.3f} ({100 * (greedy / shortest - 1):.0f}% longer)")
out.append("pair[] tspCity = {" + ", ".join(f"({x:.4f}, {y:.4f})" for x, y in city) + "};")
out.append("int[] tspTour = {" + ", ".join(map(str, tour)) + "};")
out.append(f"real tspGreedy = {greedy:.2f}, tspBest = {shortest:.2f};")

# ---- two peaks -----------------------------------------------------------------
peaks = [((-1.0, -0.6), 1.0, 0.9), ((1.3, 0.7), 2.4, 0.55)]     # centre, height, width


def h(x, y):
    return sum(A * math.exp(-((x - cx) ** 2 + (y - cy) ** 2) / (2 * s * s))
               for (cx, cy), A, s in peaks)


x, y, stepsize = -2.6, -2.4, 0.22
climb = [(x, y)]
while True:
    # steepest ascent among 16 directions; stop when no direction is higher
    moves = [(x + stepsize * math.cos(a), y + stepsize * math.sin(a))
             for a in np.linspace(0, 2 * math.pi, 16, endpoint=False)]
    nx, ny = max(moves, key=lambda p: h(*p))
    if h(nx, ny) <= h(x, y):
        break
    x, y = nx, ny
    climb.append((x, y))
top = max(peaks, key=lambda p: p[1])
print(f"climb: {len(climb)} steps to height {h(x, y):.2f}; the highest peak is {top[1]}")
assert h(x, y) < top[1] - 0.5                    # stuck on the low peak
out.append("triple[] climb = {" + ", ".join(f"({a:.3f}, {b:.3f}, {h(a, b):.3f})" for a, b in climb) + "};")
out.append("real[][] peak = {" + ", ".join(f"{{{c[0]}, {c[1]}, {A}, {s}}}" for c, A, s in peaks) + "};")

# ---- simulated annealing on the lecture's 1-D landscape ---------------------------
C = [1, 0.3, 0.2, 0.5, 0.2, 0.3, 0.4]
Y = [0, 0.1, 0.2, -0.2, 0.6, 0.8, -0.7]
A = [1, 5, 6, 12, 9, 7, 8]


def E(x):
    res = sum(-c * math.exp(-(a * (x - yy)) ** 2) for c, yy, a in zip(C, Y, A))
    return -math.log(1 - res)


def anneal(seed):
    r = np.random.default_rng(seed)
    x, steps = -0.8, []
    for t in range(20):
        T = 1 / (1.2 * t + 3)
        nx = min(max(x + 0.1 * r.normal(), -1), 1)
        ok = r.random() < math.exp(min(0, (E(x) - E(nx)) / T))
        steps.append((x, nx, ok, T))
        if ok:
            x = nx
    return steps, x


for seed in range(200):
    steps, final = anneal(seed)
    uphill = sum(1 for x0, x1, ok, T in steps if ok and E(x1) > E(x0))
    if abs(final + 0.194) < 0.05 and uphill >= 2:
        break
print(f"annealing: seed {seed}, {uphill} uphill moves accepted, ends at x = {final:.3f}")
arr("saX", [s[0] for s in steps])
arr("saNew", [s[1] for s in steps])
out.append("bool[] saAccept = {" + ", ".join("true" if s[2] else "false" for s in steps) + "};")
arr("saT", [s[3] for s in steps])

with open("opt_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
