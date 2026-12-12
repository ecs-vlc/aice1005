// A rooted tree and its vocabulary (trees.tex, "Borrowing from Nature").
// Frames, one per bullet: 0 the tree; 1 edges directed away from the root;
// 2 the root; 3 a parent and its child; 4 the leaves.  Cumulative frames
// of the same size, for \multipdf.
import bintree;
unitsize(1cm);

GNode t = g("", g("", g(), g()), g("", g(), g(), g()), g(),
            g("", g("", g(), g())));
layout(t, 0.9, 1.1);
draw(box((-1.2, -3.8), (8.6, 0.8)), invisible);
drawTree(t);
shipout("tree-def2-0");
for (GNode n : nodes(t))
  for (GNode k : n.kids)
    draw(edge(n.pos, k.pos, dotR, dotR + 0.05), hl + linewidth(0.9), Arrow(6));
shipout("tree-def2-1");
draw(circle(t.pos, 0.2), hl + linewidth(1.2));
label("root", t.pos + (0.2, 0.1), E, hl);
shipout("tree-def2-2");
GNode parent = t.kids[3], child = parent.kids[0];
label("parent", parent.pos + (0.15, 0), E, hl);
label("child", child.pos + (0.15, 0), E, hl);
shipout("tree-def2-3");
for (GNode leaf : leaves(t))
  draw(circle(leaf.pos, 0.2), hl + linewidth(1.2));
label("leaf nodes", (leaves(t)[leaves(t).length - 1].pos.x + 0.4, -3.3), E, hl);
shipout("tree-def2-4");
erase();
