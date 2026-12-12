// The fewest nodes in an AVL tree of height h (balanced_trees.tex,
// "Minimum Number of Nodes"): a root, one subtree of height h-1 and one of
// height h-2, each as small as possible.
import bintree;
unitsize(1cm);

pair r = (0, 0);
real top = 0.9, d1 = 2.0, d2 = 1.3;     // depths of the two subtrees
draw(edge(r, r + (-1.4, -top), nodeR, 0), edgePen);
subtree(r + (-1.4, -top), d1, magentaT, "$m(h-1)$");
draw(edge(r, r + (1.4, -top), nodeR, 0), edgePen);
subtree(r + (1.4, -top), d2, greenT, "$m(h-2)$");
filldraw(circle(r, nodeR), white, linewidth(0.8));

void measure(real x, real y0, real y1, string text, align a) {
  draw((x, y0) -- (x, y1), linewidth(0.6), Arrows(6));
  label(text, (x, (y0 + y1)/2), a);
}
measure(-4.0, nodeR, -top - d1, "$h$", W);
measure(-3.1, -top, -top - d1, "$h-1$", W);
measure(3.0, -top, -top - d2, "$h-2$", E);
