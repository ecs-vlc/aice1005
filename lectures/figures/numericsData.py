"""Data for numericsFigures.asy (numerics.tex), computed in double precision:
  * convergence: the error |x_i - sqrt(2)| of bisection on [1, 2] and of
    Newton-Raphson, x <- (x^2 + 2)/(2x), from x = 2
  * logTaylor: the error of the partial sums of
    log 2 = 1 - 1/2 + 1/3 - ..., which falls only like 1/n
Writes numerics_data.asy.  Run with /opt/miniconda3/bin/python.
"""
import math

out = ["// written by numericsData.py -- do not edit"]
r2 = math.sqrt(2)
eps = 2.0 ** -52                     # spacing of doubles near 1


def lg(e):
    # an error of exactly 0 is drawn at the rounding floor
    return math.log10(max(e, eps))


lo, hi, bis = 1.0, 2.0, []
for i in range(26):
    mid = (lo + hi) / 2
    bis.append(lg(abs(mid - r2)))
    if mid * mid - 2 > 0:
        hi = mid
    else:
        lo = mid
x, newton = 2.0, []
for i in range(7):
    newton.append(lg(abs(x - r2)))
    x = (x * x + 2) / (2 * x)
print("bisection:", [round(v, 1) for v in bis[:8]], "...", round(bis[-1], 1))
print("Newton:   ", [round(v, 1) for v in newton])
out.append("real[] bisErr = {" + ", ".join(f"{v:.3f}" for v in bis) + "};")
out.append("real[] nrErr = {" + ", ".join(f"{v:.3f}" for v in newton) + "};")
out.append(f"real floorErr = {math.log10(eps):.3f};")

s, logerr = 0.0, []
for n in range(1, 501):
    s += (-1) ** (n + 1) / n
    logerr.append(math.log10(abs(s - math.log(2))))
print("log 2 series: error after 10, 100, 500 terms:",
      [f"{10 ** logerr[k - 1]:.1e}" for k in (10, 100, 500)])
out.append("real[] logErr = {" + ", ".join(f"{v:.4f}" for v in logerr) + "};")

with open("numerics_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
