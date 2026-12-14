// Why selection sort is not stable (analysis.tex): the first swap carries
// 7_a past 7_b.  Replaces unstable.fig.
import arrayfig;

string[] before = {"7_a", "7_b", "2"}, after = {"2", "7_b", "7_a"};
cells(before);
hop(0, 2, hl, h = 0.5);
hop(2, 0, hl, h = 0.5);
draw((3.4, cellH/2) -- (4.6, cellH/2), Arrow(6));
for (int i = 0; i < 3; ++i) {
  draw(box((5 + i, 0), (6 + i, cellH)));
  label("$" + after[i] + "$", (5.5 + i, cellH/2));
}
shipout("unstable");
erase();
