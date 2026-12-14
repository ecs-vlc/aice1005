// Times of insertion and selection sort on random arrays, log-log, for
// analysis.tex.  Data and fits from slowSortTimes.py (code/slow_sorts.cc
// on the 2026 laptop).
import graph;
import myutil;
include "slowSortTimes_data.asy";

size(12cm, 9cm, IgnoreAspect);
scale(Log, Log);
pen ins = blue, sel = red;

void series(real[] t, pen p, real s, real c, string name) {
  draw(graph(n, t), p + linewidth(0.8),
       name + format(": slope %#.2f", s), marker(scale(2.5)*unitcircle, p, Fill));
  real lo = 1000, hi = 20000;           // the fitted range
  draw((log10(lo), s*log10(lo) + c) -- (log10(hi), s*log10(hi) + c),
       p + dashed + linewidth(1.2));
}
series(tSel, sel, slopeSel, iceptSel, "selection sort");
series(tIns, ins, slopeIns, iceptIns, "insertion sort");

xaxis("size of array, $n$", BottomTop, LeftTicks);
yaxis("time per sort (s)", LeftRight, RightTicks);
add(legend(), point(NW), 10E + 10S, UnFill);
shipout("slowSortTimes");
erase();
