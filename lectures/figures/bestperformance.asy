// Upper and lower bounds on the cost of the best possible algorithm
// (analysis.tex, How Well Can You Do?): a sketch, not data.
// Replaces bestperformance.fig.
import graph;
import myutil;

size(11cm, 6cm, IgnoreAspect);
pen upper = rgb(0, 0.5, 0), best = blue, lower = red;

real fu(real n) { return 0.5*n^2; }
real fb(real n) { return 0.35*n^1.7; }
real fl(real n) { return 0.25*n^1.3; }

path pu = graph(fu, 0, 10), pb = graph(fb, 0, 10), pl = graph(fl, 0, 10);
fill(pu -- reverse(pl) -- cycle, gray(0.92));
draw(pu, upper + linewidth(1), "upper bound: best known algorithm");
draw(pb, best + dashed + linewidth(1), "best possible algorithm (unknown)");
draw(pl, lower + linewidth(1), "proven lower bound");
label("the truth lies here", (9.9, 24), W, gray(0.3) + fontsize(9pt));
xaxis("problem size, $n$", 0, 10.5, Arrow);
yaxis("time, $T$", 0, 52, Arrow);
add(legend(), point(NW), 10E + 5S, UnFill);
shipout("bestperformance");
erase();
