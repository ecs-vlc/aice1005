// Levels and height (trees.tex, "Level of Nodes").  Frames: 0 the tree;
// 1 the level of each row (its distance from the root); 2 the height, the
// number of levels.  Cumulative frames of the same size, for \multipdf.
import bintree;
unitsize(1cm);

GNode t = g("", g("", g("", g(), g()), g()),
            g("", g(), g(), g("", g())),
            g("", g("", g(), g())));
layout(t, 0.9, 1.1);
draw(box((-0.6, -4.0), (14.4, 1.2)), invisible);
drawTree(t);
shipout("tree-depth-0");
real x = 9.0;
label("level", (x, 0.7), hl);
for (int l = 0; l <= height(t); ++l)
  label(string(l), (x, -1.1*l), hl);
shipout("tree-depth-1");
draw((x + 1.2, 0.2) -- (x + 1.2, -3.5), hl + linewidth(1), Arrows(7));
label("height = 4 levels", (x + 1.4, -1.65), E, hl);
shipout("tree-depth-2");
erase();
