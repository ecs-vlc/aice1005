// How the shape of a tree sets the cost of a search (trees.tex, "Speed of
// Search"): a full tree of 15 nodes has height 4, and so does a chain of
// only 4 nodes.  Frames: 0 both trees; 1 the full tree highlighted; 2 the
// chain highlighted too.  Cumulative frames of the same size.
import bintree;
unitsize(1cm);

BNode full = bst(new int[] {8, 4, 12, 2, 6, 10, 14, 1, 3, 5, 7, 9, 11, 13, 15});
layout(full, 0.6, 1.0);
BNode chain = bst(new int[] {1, 2, 3, 4});
layout(chain, 0.6, 1.0, (10.5, 0));
draw(box((-0.6, -4.2), (13.0, 0.6)), invisible);

void show(BNode t, pen p, string name, pair at) {
  colour(t, p);
  drawTree(t);
  label(name, at, p);
}
show(full, black, "full tree: 15 nodes, height 4", (4.2, -3.8));
show(chain, black, "a chain: 4 nodes, height 4", (11.4, -3.8));
shipout("tree_shape-0");
show(full, hl, "full tree: 15 nodes, height 4", (4.2, -3.8));
shipout("tree_shape-1");
show(chain, hl, "a chain: 4 nodes, height 4", (11.4, -3.8));
shipout("tree_shape-2");
erase();
