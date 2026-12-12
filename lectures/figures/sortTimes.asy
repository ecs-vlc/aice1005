// Empirical run times of insertion, Shell and quick sort (time_complexity.tex).
// Data from sortTimes.py, which runs sortTimes.cc.  Ships two pictures:
//   sortTimesLinear  linear axes, n up to 200 000
//   sortTimesLog     log-log axes, all sizes, with n^2 and n log n guides
settings.outformat = "pdf";
import graph;
include "sortTimes_data.asy";

pen pIns = black + linewidth(1.2);
pen pShell = red + linewidth(1.2);
pen pQuick = heavygreen + linewidth(1.2);

// ---- linear axes -----------------------------------------------------------
size(11cm, 7cm, IgnoreAspect);
// n in thousands, keeping only n <= 200 000 (xlimits does not clip curves)
void plot(real[] n, real[] t, pen p, string name) {
  real[] x, y;
  for (int i = 0; i < n.length; ++i)
    if (n[i] <= 200000) { x.push(n[i]/1000); y.push(t[i]); }
  draw(graph(x, y), p, name);
}
plot(insertionN, insertionT, pIns, "Insertion sort");
plot(shellN, shellT, pShell, "Shell sort");
plot(quickN, quickT, pQuick, "Quick sort");
xlimits(0, 200);
xaxis("$n$ (thousands)", BottomTop, LeftTicks(Step=50));
yaxis("time (seconds)", LeftRight, RightTicks(Step=0.5));
add(legend(), point(NW) + (0.5, -0.1), SE, UnFill);
label(machine, point(SE), NW, fontsize(8pt));
shipout("sortTimesLinear");
erase();

// ---- log-log axes ----------------------------------------------------------
size(15cm, 7cm, IgnoreAspect);
scale(Log, Log);
draw(graph(insertionN, insertionT), pIns, "Insertion sort");
draw(graph(shellN, shellT), pShell, "Shell sort");
draw(graph(quickN, quickT), pQuick, "Quick sort");
// guides through the n = 10^4 points
real c2 = insertionT[3] / insertionN[3]^2;
real c1 = quickT[3] / (quickN[3]*log(quickN[3]));
draw(graph(new real(real n) {return c2*n^2;}, 1e3, 1e6), gray + dashed, "$\propto n^2$");
draw(graph(new real(real n) {return c1*n*log(n);}, 1e3, 1e6), gray + dotted + linewidth(1), "$\propto n\log(n)$");
ylimits(1e-5, 100);
xaxis("$n$", BottomTop, LeftTicks);
yaxis("time (seconds)", LeftRight, RightTicks);
// legend beside the plot: inside, it would hide some of the data
add(legend(linelength=15), point(E), 5E);
label(machine, point(SE), NW, fontsize(8pt));
shipout("sortTimesLog");
erase();
