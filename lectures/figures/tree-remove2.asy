// Removing a node with two children (balanced_trees.tex, "Removing Element
// with Two Children").  Frames:
//   0 the tree              3 its element replaces 80
//   1 remove(80)            4 the old successor node is removed
//   2 its successor, 90     5 the result
// Complete frames on a white background, all the same size, for \multipdf.
import bintree;
unitsize(1cm);
pen call = rgb(0.6, 0, 0.6);
int frameNo = 0;
void ship() { shipout("tree-remove2-" + string(frameNo)); erase(); ++frameNo; }
void background() { fill(box((-0.6, -3.9), (10.4, 0.8)), white); }

int[] t3 = {80, 15, 8, 17, 110, 90, 105};
BNode t;
void base() {
  background();
  t = bst(t3);
  layout(t, 1.1, 1.05);
}
base(); drawTree(t); ship();
base(); drawTree(t); label("\texttt{remove(80)}", (0, 0.4), E, call); ring(t.pos); ship();
base(); drawTree(t); label("\texttt{remove(80)}", (0, 0.4), E, call); ring(t.pos);
BNode s = find(t, 90);
ring(s.pos, rgb(0, 0.3, 0.9));
label("successor", s.pos + (nodeR + 0.1, 0), E, rgb(0, 0.3, 0.9));
ship();
// 90 copied into the root
base(); t.label = "90"; t.p = hl;
drawTree(t); label("\texttt{remove(80)}", (0, 0.4), E, call);
s = find(t, 90);
draw(s.pos{left} .. {up}(t.pos - (0, nodeR + 0.15)), rgb(0, 0.3, 0.9) + linewidth(1.2), Arrow(7));
ship();
// the old node 90 removed: 105 takes its place under 110
background();
BNode u = bst(new int[] {80, 15, 8, 17, 110, 105});
layout(u, 1.1, 1.05);
BNode w = find(u, 105);
w.pos = find(t, 90).pos;            // keep 105 where 90 was, for a moment
u.label = "90"; u.p = hl; w.p = hl;
drawTree(u); label("\texttt{remove(80)}", (0, 0.4), E, call);
ship();
background();
BNode v = bst(new int[] {90, 15, 8, 17, 110, 105});
layout(v, 1.1, 1.05);
drawTree(v);
ship();
