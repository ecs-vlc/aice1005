// Testing a time-complexity hypothesis for bigO.tex: probRelPrime's step
// count divided by three candidate functions (data from bigOData.py).
// Replaces a figure of the same name that had no source.
import graph;
import myutil;
include "testhypothesis_data.asy";

size(11cm, 6cm, IgnoreAspect);
pen[] pens = {red, heavygreen, blue};
string[] names = {"$f(n) = n^2$", "$f(n) = n^2\log n$", "$f(n) = n^3$"};
real[][] ratios = {rSq, rSqLog, rCube};
for (int k = 0; k < 3; ++k) {
  draw(graph(ns, ratios[k]), pens[k] + linewidth(1), marker(scale(2.5)*unitcircle, pens[k], Fill));
  label(names[k], (ns[ns.length - 1], ratios[k][ratios[k].length - 1]), E, pens[k]);
}
ylimits(0, 1.6, Crop);
xaxis("$n$", BottomTop, LeftTicks);
yaxis("$T(n)/f(n)$, scaled to 1 at $n=1000$", LeftRight, RightTicks);
