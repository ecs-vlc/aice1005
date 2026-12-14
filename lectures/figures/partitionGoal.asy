// What Partition achieves (sort.tex): the pivot in its final place, with
// nothing larger on its left and nothing smaller on its right.
// Replaces apartition.fig and anotherpartition.fig.
import myutil;
unitsize(1cm);
pen low = rgb(0.85, 0.92, 1), high = rgb(1, 0.9, 0.75), pivotPen = rgb(0.6, 0, 0.6);
filldraw(box((0, 0), (5, 0.8)), low);
filldraw(box((5, 0), (6, 0.8)), white);
filldraw(box((6, 0), (11, 0.8)), high);
label("elements $\le p$", (2.5, 0.4));
label("$p$", (5.5, 0.4), pivotPen);
label("elements $\ge p$", (8.5, 0.4));
label("left", (0, 0), S, gray(0.4));
label("right", (11, 0), S, gray(0.4));
shipout("partitionGoal");
erase();
