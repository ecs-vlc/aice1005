// Searching a binary search tree for 28 (trees.tex, "Searching A Binary
// Search Tree").  Frames, one per bullet on the slide:
//   0 the tree         3 28 < 50: go left     6 28 < 30: go left
//   1 find(28)         4 28 < 37: go left     7 28 == 28: found
//   2 start here       5 28 > 25: go right
// Cumulative frames of the same size, for \multipdf.
import bintree;
unitsize(1cm);

int[] keys = {50, 37, 75, 25, 61, 15, 30, 53, 68, 28, 32, 59, 36};
BNode root = bst(keys);
layout(root, 0.9, 0.95);
int target = 28;
pen call = rgb(0.6, 0, 0.6);
int frameNo = 0;
void ship() { shipout("bst-find-" + string(frameNo)); ++frameNo; }

draw(box((-0.6, -5.3), (11.6, 1.5)), invisible);
drawTree(root);
ship();
label("\texttt{find(28)}", (1.5, 0.9), call);
ship();
ring(root.pos);
label("start here", root.pos + (nodeR + 0.1, 0.25), E, hl);
ship();
BNode n = root;
while (n.key != target) {
  BNode next = (target < n.key) ? n.left : n.right;
  BNode[] via = {n, next};
  walk(via);
  string cmp = (target < n.key) ? "<" : ">";
  pair mid = (n.pos + next.pos)/2;
  label("$" + string(target) + cmp + n.label + "$", mid,
        (target < n.key) ? NW : NE, hl);
  ring(next.pos);
  n = next;
  ship();
}
label("$28 = 28$: found", n.pos - (0, nodeR + 0.1), S, hl);
ship();
erase();
