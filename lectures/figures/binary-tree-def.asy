// The number of nodes in a full binary tree (trees.tex, "Binary Trees").
// Frames: 0 the tree and its levels; 1 the number of nodes at each level;
// 2 the total, 2^4 - 1 = 15.  Cumulative frames of the same size.
import bintree;
unitsize(1cm);

BNode t = bst(new int[] {8, 4, 12, 2, 6, 10, 14, 1, 3, 5, 7, 9, 11, 13, 15});
layout(t, 0.6, 1.0);
draw(box((-0.4, -3.9), (12.0, 1.0)), invisible);
drawTree(t, labelled = false);
real x1 = 9.6, x2 = 11.2;
label("level", (x1, 0.6));
for (int l = 0; l < 4; ++l)
  label(string(l), (x1, -l));
shipout("binary-tree-def-0");
label("nodes", (x2, 0.6), hl);
for (int l = 0; l < 4; ++l)
  label(string(2^l), (x2, -l), hl);
shipout("binary-tree-def-1");
draw((x2 - 0.4, -3.4) -- (x2 + 0.4, -3.4), hl);
label("15", (x2, -3.7), hl);
shipout("binary-tree-def-2");
erase();
