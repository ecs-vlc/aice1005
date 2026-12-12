// Deleting nodes with at most one child (balanced_trees.tex, "Deletion").
// Frames, one per step of the slide:
//   0, 1 the tree      2 remove(50), a leaf     3, 4 the tree without 50
//   5 remove(20), which has one child           6 15 takes 20's place
// Complete frames on a white background, all the same size, for \multipdf.
import bintree;
unitsize(1cm);
pen call = rgb(0.6, 0, 0.6);
int frameNo = 0;
void frame(int[] preorder, string text = "", int ringed = -1) {
  fill(box((-0.6, -4.5), (10.4, 0.8)), white);
  BNode t = bst(preorder);
  layout(t, 1.1, 1.05);
  drawTree(t);
  if (text != "") label("\texttt{" + text + "}", (0, 0.4), E, call);
  if (ringed >= 0) ring(find(t, ringed).pos);
  shipout("tree-delete-" + string(frameNo)); erase(); ++frameNo;
}
int[] t1 = {80, 20, 15, 8, 17, 50, 110, 90, 105};
int[] t2 = {80, 20, 15, 8, 17, 110, 90, 105};
int[] t3 = {80, 15, 8, 17, 110, 90, 105};
frame(t1); frame(t1); frame(t1, "remove(50)", 50);
frame(t2); frame(t2); frame(t2, "remove(20)", 20);
frame(t3);
