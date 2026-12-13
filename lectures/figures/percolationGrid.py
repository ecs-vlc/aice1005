"""Data for percolationGrid.asy: one L x L lattice whose sites open in a
random order, shown below the percolation threshold and at the moment an
open path first joins top to bottom.  Writes percolationGrid_data.asy.

Cell codes: 0 blocked, 1 open, 2 open and connected to the top row,
3 on the spanning cluster.  Run with /opt/miniconda3/bin/python.
"""
import numpy as np

L = 40
BELOW = 0.55          # fraction open in the left panel
SEED = None           # chosen below so percolation happens just above p_c


def clusters(is_open):
    """Union-find over open sites; returns a root label per site."""
    parent = list(range(L*L))

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for s in range(L*L):
        if not is_open[s]:
            continue
        r, c = divmod(s, L)
        for t in ((s + 1) if c < L-1 else None, (s + L) if r < L-1 else None):
            if t is not None and is_open[t]:
                parent[find(s)] = find(t)
    return [find(s) for s in range(L*L)]


def percolates(is_open):
    root = clusters(is_open)
    top = {root[c] for c in range(L) if is_open[c]}
    return any(is_open[(L-1)*L + c] and root[(L-1)*L + c] in top
               for c in range(L))


def first_percolation(order):
    """Number of sites open when the lattice first percolates (bisection:
    percolation only switches on as sites open)."""
    lo, hi = 0, L*L
    while hi - lo > 1:
        mid = (lo + hi) // 2
        is_open = np.zeros(L*L, bool)
        is_open[order[:mid]] = True
        if percolates(is_open):
            hi = mid
        else:
            lo = mid
    return hi


def codes(is_open):
    root = clusters(is_open)
    top = {root[c] for c in range(L) if is_open[c]}
    bottom = {root[(L-1)*L + c] for c in range(L) if is_open[(L-1)*L + c]}
    out = []
    for s in range(L*L):
        if not is_open[s]:
            out.append(0)
        elif root[s] in top and root[s] in bottom:
            out.append(3)
        elif root[s] in top:
            out.append(2)
        else:
            out.append(1)
    return out


# first seed whose run percolates between 0.595 and 0.61 open
for seed in range(1000):
    order = np.random.default_rng(seed).permutation(L*L)
    k = first_percolation(order)
    if 0.595 <= k / (L*L) <= 0.61:
        SEED = seed
        break

below = np.zeros(L*L, bool)
below[order[:round(BELOW*L*L)]] = True
at = np.zeros(L*L, bool)
at[order[:k]] = True
assert not percolates(below) and percolates(at)

with open("percolationGrid_data.asy", "w") as f:
    f.write(f"// written by percolationGrid.py (seed {SEED})\n")
    f.write(f"int L = {L};\n")
    f.write(f"real fracBelow = {below.sum()/(L*L):.4f};\n")
    f.write(f"real fracAt = {k/(L*L):.4f};\n")
    for name, grid in (("below", below), ("at", at)):
        f.write(f"int[] {name} = {{{', '.join(map(str, codes(grid)))}}};\n")
print(f"seed {SEED}: percolates at {k} of {L*L} = {k/(L*L):.4f}")
