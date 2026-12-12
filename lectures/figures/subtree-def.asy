// A tree is made of subtrees (trees.tex, "Subtrees").  Frames: 0 the tree;
// 1 the subtrees of the root's children; 2 the subtrees inside subtree 2.
// Cumulative frames of the same size, for \multipdf.
import bintree;
unitsize(1cm);

GNode t = g("", g("", g(), g()),
            g("", g("", g(), g()), g(), g("", g())),
            g("", g(), g()));
layout(t, 1.1, 1.1);
draw(box((-0.9, -4.6), (10.2, 1.0)), invisible);
drawTree(t);
shipout("subtree-def-0");
pen p2 = rgb(0, 0.3, 0.9);
for (int i = 0; i < 3; ++i) {
  draw(triangle(t.kids[i]), hl + linewidth(0.9));
  label("subtree " + string(i + 1), t.kids[i].pos + (0.3, 0.25), E, hl);
}
shipout("subtree-def-1");
GNode s = t.kids[1];
for (int i = 0; i < 3; ++i) {
  draw(triangle(s.kids[i], 1.0, 0.18), p2 + linewidth(0.9));
  label(string(i + 4), s.kids[i].pos + (0, 0.3), N, p2);
}
label("subtrees 4, 5 and 6", (s.pos.x, -4.1), p2);
shipout("subtree-def-2");
erase();
