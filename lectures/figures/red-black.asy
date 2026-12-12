// Red-black trees (balanced_trees.tex): red-black-tree.pdf, an example, and
// red-black-insert-0 ... -9, inserting 16 and then 17:
//   0 the tree                       5 17 under 18: two reds, uncle 15 red
//   1 add(16): new nodes are red     6 recolour: 15, 18 black, 16 red
//   2 two reds, uncle (empty) black  7 now 14 and 16 are two reds; uncle 4 black
//   3 rotate right at 18, left at 15 8 rotate left at 7
//   4 add(17)                        9 recolour 14 black, 7 red: done
// Each tree is built in exactly its shape (by inserting its keys in pre-
// order) and placed by key, so nodes move only up or down.  Every finished
// tree is checked against the two rules.  Complete frames on a white
// background, all the same size, for \multipdf.
import bintree;
unitsize(1cm);
texpreamble("\usepackage{xcolor}");

pen redNode = rgb(0.85, 0.1, 0.1);
pen call = rgb(0.6, 0, 0.6), note = rgb(0, 0.3, 0.9);

BNode rb(int[] preorder, int[] reds) {
  BNode t = bst(preorder);
  for (BNode n : nodes(t)) {
    bool red = false;
    for (int r : reds) if (r == n.key) red = true;
    n.fill = red ? redNode : black;
    n.p = red ? redNode : black;
    n.text = white;
  }
  return t;
}

// the number of black nodes on every path down from n, or -1 if they differ
int blackHeight(BNode n) {
  if (n == null) return 0;
  int l = blackHeight(n.left), r = blackHeight(n.right);
  if (l < 0 || r < 0 || l != r) return -1;
  return l + (n.fill == black ? 1 : 0);
}
void check(BNode t, string name) {
  assert(t.fill == black, name + ": the root must be black");
  for (BNode n : nodes(t))
    if (n.fill == redNode)
      assert((n.left == null || n.left.fill == black) &&
             (n.right == null || n.right.fill == black), name + ": two reds at " + n.label);
  assert(blackHeight(t) > 0, name + ": black heights differ");
}

// ---- the example
BNode ex = rb(new int[] {32, 25, 15, 9, 20, 29, 67, 62, 77, 74, 94},
              new int[] {25, 67, 9, 20, 74, 94});
check(ex, "example");
layout(ex, 0.85, 1.0);
drawTree(ex);
shipout("red-black-tree");
erase();

// ---- insertion
int frameNo = 0;
void frame(int[] preorder, int[] reds, string text = "", string words = "",
           int[] ringed = new int[]) {
  fill(box((1.2, -4.7), (12.4, 0.9)), white);
  BNode t = rb(preorder, reds);
  layoutByKey(t, 0.6, 1.05);
  drawTree(t);
  for (int k : ringed) ring(find(t, k).pos, note);
  if (text != "") label("\texttt{" + text + "}", (1.4, 0.5), E, call);
  if (words != "") label(words, (12.3, 0.5), W, note);
  shipout("red-black-insert-" + string(frameNo)); erase(); ++frameNo;
}

int[] p0 = {7, 4, 3, 5, 14, 12, 15, 18};
int[] r0 = {3, 5, 14, 18};
check(rb(p0, r0), "start");
frame(p0, r0);
int[] p1 = {7, 4, 3, 5, 14, 12, 15, 18, 16};
int[] r1 = {3, 5, 14, 18, 16};
frame(p1, r1, "add(16)", "a new node is red");
frame(p1, r1, "add(16)", "two reds; the uncle (empty) is black", new int[] {16, 18});
int[] p3 = {7, 4, 3, 5, 14, 12, 16, 15, 18};
int[] r3 = {3, 5, 14, 15, 18};
check(rb(p3, r3), "after 16");
frame(p3, r3, "add(16)", "rotate right at 18, left at 15; recolour");
int[] p4 = {7, 4, 3, 5, 14, 12, 16, 15, 18, 17};
int[] r4 = {3, 5, 14, 15, 18, 17};
frame(p4, r4, "add(17)");
frame(p4, r4, "add(17)", "two reds; the uncle 15 is red", new int[] {17, 18});
int[] r6 = {3, 5, 14, 16, 17};
frame(p4, r6, "add(17)", "recolour: 15, 18 black, 16 red");
frame(p4, r6, "add(17)", "now 14, 16 are two reds; the uncle 4 is black",
      new int[] {14, 16});
frame(p4, r6, "add(17)", "rotate left at 7", new int[] {7});
int[] p9 = {14, 7, 4, 3, 5, 12, 16, 15, 18, 17};
int[] r9 = {3, 5, 7, 16, 17};
check(rb(p9, r9), "after 17");
frame(p9, r9, "add(17)", "recolour 14 black, 7 red: done");
