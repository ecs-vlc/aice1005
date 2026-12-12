// The example binary search tree (trees.tex, "Example Binary Search
// Tree").  Frames: 0 the tree; 1 everything left of 50 is smaller (blue)
// and everything right of it larger (green); 2 the same holds at 25.
// Complete frames on a white background, all the same size, for \multipdf.
import bintree;
unitsize(1cm);

int[] keys = {50, 37, 75, 25, 61, 15, 30, 53, 68, 28, 32, 59, 36};
BNode root = bst(keys);
layout(root, 0.9, 0.95);
pen smaller = rgb(0, 0.3, 0.9), larger = rgb(0, 0.55, 0);

void frame(BNode n) {
  fill(box((-0.6, -5.3), (11.4, 0.9)), white);
  colour(root, black);
  if (n != null) {
    if (n.left != null) colour(n.left, smaller);
    if (n.right != null) colour(n.right, larger);
  }
  drawTree(root);
  if (n != null) {
    ring(n.pos);
    label("\textcolor[rgb]{0,0.3,0.9}{left subtree} $<$ \textcolor{red}{"
          + n.label + "} $<$ \textcolor[rgb]{0,0.55,0}{right subtree}",
          (0, 0.4), E);
  }
}
texpreamble("\usepackage{xcolor}");

frame(null);
shipout("bst-0");
erase();
frame(root);
shipout("bst-1");
erase();
frame(find(root, 25));
shipout("bst-2");
erase();
