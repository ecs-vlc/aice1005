"""Writes sortTimes_data.asy from sortTimes.dat, the output of
code/sort_times.cc run on the 2026 laptop (Apple M4, -O2).  Columns: n,
then seconds per sort for insertion, selection, merge, quick, heap,
radix, std::sort; -1 means not measured.
"""
import numpy as np

d = np.loadtxt("sortTimes.dat")
names = ["ins", "sel", "merge", "quick", "heap", "radix", "std"]
with open("sortTimes_data.asy", "w") as f:
    f.write("// written by sortTimes.py from sortTimes.dat\n")
    for k, name in enumerate(names):
        ok = d[:, k + 1] > 0
        f.write(f"real[] n_{name} = {{{', '.join(f'{v:g}' for v in d[ok, 0])}}};\n")
        f.write(f"real[] t_{name} = {{{', '.join(f'{v:.4g}' for v in d[ok, k + 1])}}};\n")
print("ratio std::sort / radix at n = 1e6:", d[-1, 7] / d[-1, 6])
