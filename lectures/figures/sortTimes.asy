// Time to sort random 32-bit integers, log-log (sort.tex).  Data from
// sortTimes.py (code/sort_times.cc on the 2026 laptop).
// Replaces sort-times.pdf, which had no source.
import graph;
import myutil;
include "sortTimes_data.asy";

size(12cm, 10cm, IgnoreAspect);
scale(Log, Log);

void series(real[] n, real[] t, pen p, string name, path m = unitcircle) {
  draw(graph(n, t), p + linewidth(0.8), name, marker(scale(2.2)*m, p, Fill));
}
series(n_sel, t_sel, rgb(0.6, 0.6, 0.6), "selection sort", unitsquare);
series(n_ins, t_ins, rgb(0.6, 0.3, 0), "insertion sort", unitsquare);
series(n_merge, t_merge, red, "merge sort");
series(n_heap, t_heap, rgb(0.6, 0, 0.6), "heap sort");
series(n_quick, t_quick, blue, "quicksort");
series(n_std, t_std, black, "\texttt{std::sort}");
series(n_radix, t_radix, rgb(0, 0.55, 0), "radix sort (base 256)");

xaxis("size of array, $n$", BottomTop, LeftTicks);
yaxis("time per sort (s)", LeftRight, RightTicks);
attach(legend(), point(E), 20E, UnFill);   // attach: the legend does not shrink the plot
shipout("sortTimes");
erase();
