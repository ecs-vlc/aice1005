// Building a binary search tree by insertion (trees.tex, "Tree in Action").
// For each key, frame 2i shows insert(key) with the nodes it compares
// against in red, and frame 2i+1 the tree with the new node in red.  Every
// node keeps the place it has in the final tree, so nothing moves.
// Complete frames on a white background, all the same size, for \multipdf.
// (Replaces binarytree-add0..19.eps, drawn from random keys.)
import bintree;
unitsize(1cm);

int[] keys = {47, 23, 81, 12, 35, 64, 92, 30, 58, 41};
BNode final = bst(keys);
layout(final, 0.9, 1.0);
pen call = rgb(0.6, 0, 0.6);
int frameNo = 0;

void ship() { shipout("binarytree-add-" + string(frameNo)); erase(); ++frameNo; }

// the tree of the first n keys, placed as in the final tree
BNode partial(int n) {
  BNode t = bst(keys[0:n]);
  for (BNode k : nodes(t))
    k.pos = find(final, k.key).pos;
  return t;
}

void background(string text) {
  fill(box((-0.6, -3.5), (9.6, 1.4)), white);
  label("\texttt{" + text + "}", (0, 1.0), E, call);
}

for (int i = 0; i < keys.length; ++i) {
  string text = "insert(" + string(keys[i]) + ")";
  // the search for the place to put keys[i]
  background(text);
  if (i == 0)
    label("(empty tree)", (4.0, 0));
  else {
    BNode t = partial(i);
    for (BNode n = t; n != null; n = (keys[i] < n.key) ? n.left : n.right)
      n.p = hl;
    drawTree(t);
  }
  ship();
  // the tree with the new node
  background(text);
  BNode t = partial(i + 1);
  find(t, keys[i]).p = hl;
  drawTree(t);
  ship();
}
