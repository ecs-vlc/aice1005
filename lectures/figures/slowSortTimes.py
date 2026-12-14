"""Fits the timings in slowSortTimes.dat (the output of code/slow_sorts.cc,
run on the 2026 laptop, Apple M4, -O2) and writes slowSortTimes_data.asy
for slowSortTimes.asy.  Fits log10 T = s log10 n + c for n >= 1000.
"""
import numpy as np

d = np.loadtxt("slowSortTimes.dat")
n, tins, tsel = d[:, 0], d[:, 1], d[:, 2]
big = n >= 1000
fits = {}
for name, t in (("ins", tins), ("sel", tsel)):
    s, c = np.polyfit(np.log10(n[big]), np.log10(t[big]), 1)
    fits[name] = (s, c)
    print(f"{name}: slope {s:.2f}, intercept {c:.2f}")


def arr(x):
    return "{" + ", ".join(f"{v:.6g}" for v in x) + "}"


with open("slowSortTimes_data.asy", "w") as f:
    f.write("// written by slowSortTimes.py from slowSortTimes.dat\n")
    f.write(f"real[] n = {arr(n)};\n")
    f.write(f"real[] tIns = {arr(tins)};\n")
    f.write(f"real[] tSel = {arr(tsel)};\n")
    for name, (s, c) in fits.items():
        f.write(f"real slope{name.capitalize()} = {s:.4f}, "
                f"icept{name.capitalize()} = {c:.4f};\n")
