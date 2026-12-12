// Computer scientists draw trees upside down (trees.tex, "Spot the
// Error"): frame 0 the tree, frame 1 the root at the top and the leaves at
// the bottom.  Cumulative frames of the same size, for \multipdf.
import bintree;
unitsize(1cm);

GNode t = g("", g("", g("", g(), g()), g()),
            g("", g(), g("", g(), g(), g())),
            g("", g("", g()), g("", g(), g())));
layout(t, 0.75, 1.1);
draw(box((-0.8, -4.9), (8.4, 1.5)), invisible);
drawTree(t);
shipout("tree-def3-0");
label("root", t.pos + (0, 0.25), N, hl);
pair at = (t.pos.x, -4.0);
label("leaves", at, S, hl);
for (GNode leaf : leaves(t))
  draw((at + (0, 0.05)) -- (leaf.pos - (0, 0.12)), hl + linewidth(0.5), Arrow(5));
shipout("tree-def3-1");
erase();
