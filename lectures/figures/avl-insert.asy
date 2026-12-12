// Inserting into an AVL tree (balanced_trees.tex, "Implementing AVL Trees").
// For each key: a frame with add(key) and the tree so far; a frame with the
// key inserted and every balance factor (height of left subtree minus height
// of right subtree); if some node is now at +2 or -2, it is ringed and the
// rotation named, and a further frame shows the tree after the rotation.
// The balance factors are computed from the heights, so they are always
// right.  Nodes are placed by key, so a rotation moves them only up or down.
// The rotations used are written to stdout.  Complete frames on a white
// background, all the same size, for \multipdf.  (Replaces avl.asy.)
import bintree;
unitsize(1cm);

int[] keys = {50, 25, 75, 10, 5, 35, 30, 90, 80, 60, 65};
real scale = 0.13, dy = 1.0;
pen call = rgb(0.6, 0, 0.6), bfPen = red + fontsize(8pt);
int frameNo = 0;
string log;

void ship() { shipout("avl-insert-" + string(frameNo)); erase(); ++frameNo; }

void background(string text) {
  fill(box((-0.2, -4.6), (12.9, 1.2)), white);
  label("\texttt{" + text + "}", (0, 0.8), E, call);
}

void show(BNode root, bool factors) {
  if (root == null) return;
  layoutByKey(root, scale, dy);
  drawTree(root);
  if (factors)
    for (BNode n : nodes(root)) {
      int b = balance(n);
      label("$" + (b > 0 ? "+" : "") + string(b) + "$", n.pos + (nodeR, 0.15), E,
            bfPen);
    }
}

BNode root = null;
for (int k : keys) {
  string text = "add(" + string(k) + ")";
  background(text);
  show(root, true);
  ship();

  root = insert(root, k);
  BNode bad = null;
  for (BNode a = find(root, k).parent; a != null; a = a.parent)
    if (abs(balance(a)) == 2) { bad = a; break; }
  background(text);
  show(root, true);
  if (bad == null) { ship(); continue; }

  string how;
  if (balance(bad) == 2) {
    if (k < bad.left.key) {
      how = "rotate right at " + bad.label;
      root = rotateRight(root, bad);
    } else {
      how = "rotate left at " + bad.left.label + ", then right at " + bad.label;
      root = rotateLeft(root, bad.left);
      root = rotateRight(root, bad);
    }
  } else {
    if (k > bad.right.key) {
      how = "rotate left at " + bad.label;
      root = rotateLeft(root, bad);
    } else {
      how = "rotate right at " + bad.right.label + ", then left at " + bad.label;
      root = rotateRight(root, bad.right);
      root = rotateLeft(root, bad);
    }
  }
  ring(bad.pos);
  label(how, (12.8, 0.8), W, hl);
  ship();
  log += text + ": " + how + "; ";
  background(text);
  show(root, true);
  label(how, (12.8, 0.8), W, hl);
  ship();
}
// check: every node of the final tree is balanced
for (BNode n : nodes(root))
  assert(abs(balance(n)) <= 1, "unbalanced at " + n.label);
write(log);
write("frames: " + string(frameNo) + ", height " + string(height(root)));
