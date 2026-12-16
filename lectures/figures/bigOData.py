"""Data for testhypothesis.asy (bigO.tex): the number of steps that the
lecture's probRelPrime(n) takes (the gcd iterations over all pairs
1 <= i < j <= n, plus one per pair for the loop), divided by n^2,
n^2 log n and n^3 and scaled to 1 at n = 1000.  If the time is
Theta(n^2 log n) only that curve stays flat.  Counting steps rather than
timing makes the figure exact and reproducible.
Writes testhypothesis_data.asy.  Run with /opt/miniconda3/bin/python.
"""
import math
import numpy as np

N = 4000
ns = list(range(250, N + 1, 250))


def gcd_steps(a, b):
    """Iterations of the lecture's gcd(a, b) (while n != 0 ...), vectorised."""
    a, b = a.astype(np.int64), b.astype(np.int64)
    steps = np.zeros_like(a)
    while True:
        live = b != 0
        if not live.any():
            return steps
        steps += live
        a, b = np.where(live, b, a), np.where(live, a % np.where(live, b, 1), 0)


# steps for every pair i < j <= N, accumulated by the larger index j
total_by_j = np.zeros(N + 1)
for j in range(2, N + 1):
    i = np.arange(1, j)
    total_by_j[j] = gcd_steps(i, np.full_like(i, j)).sum() + len(i)
T = np.cumsum(total_by_j)

out = ["// written by bigOData.py -- do not edit"]
for name, f in (("Sq", lambda n: n * n), ("SqLog", lambda n: n * n * math.log(n)),
                ("Cube", lambda n: n ** 3)):
    r = [T[n] / f(n) for n in ns]
    r0 = T[1000] / f(1000)
    out.append(f"real[] r{name} = {{" + ", ".join(f"{v / r0:.4f}" for v in r) + "};")
    print(name, [round(v / r0, 3) for v in r[::4]])
out.append("real[] ns = {" + ", ".join(map(str, ns)) + "};")
with open("testhypothesis_data.asy", "w") as fh:
    fh.write("\n".join(out) + "\n")
