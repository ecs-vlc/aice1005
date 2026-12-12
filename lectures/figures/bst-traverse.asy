// Walking a binary search tree in order with successor() (trees.tex,
// "Successor").  Frames: 0 the tree; 1 start at the leftmost node; then one
// frame per step to the successor, the arrow following rule 1 (right once,
// then left as far as possible) or rule 2 (up while we are a right child,
// then up once more); the last frame steps off the end.  The rule used at
// each step is printed (asy -> stdout) to check against the \pauselevel
// lists that highlight the rules on the slide.  Complete frames on a white
// background, all the same size, for \multipdf.
import bintree;
unitsize(1cm);

int[] keys = {50, 37, 75, 25, 61, 15, 30, 53, 68, 28, 32, 59, 36};
BNode root = bst(keys);
layout(root, 0.9, 0.95);
pen rulePen = rgb(0, 0.3, 0.9);
int frameNo = 0;

void ship() {
  shipout("bst-traverse-" + string(frameNo));
  erase();
  ++frameNo;
}
void background() {
  fill(box((-0.8, -5.3), (11.6, 1.9)), white);
  drawTree(root);
}

// the path from n to its successor, and the rule used (null at the end)
BNode[] steps(BNode n, int[] rule) {
  BNode[] via = {n};
  if (n.right != null) {
    rule[0] = 1;
    BNode m = n.right;
    via.push(m);
    while (m.left != null) {
      m = m.left;
      via.push(m);
    }
    return via;
  }
  rule[0] = 2;
  BNode m = n;
  while (m.parent != null && m.parent.right == m) {
    m = m.parent;
    via.push(m);
  }
  if (m.parent != null)
    via.push(m.parent);
  else
    via.push(null);       // past the end
  return via;
}

background();
ship();

BNode current = root;
while (current.left != null)
  current = current.left;
background();
ring(current.pos);
label("start", current.pos - (0, nodeR + 0.1), S, hl);
ship();

string rules;
while (true) {
  int[] rule = {0};
  BNode[] via = steps(current, rule);
  rules += string(rule[0]);
  background();
  BNode next = via[via.length - 1];
  if (next == null) {           // up past the root: the end
    via.pop();
    pair top = via[via.length - 1].pos + (0, 1.2);
    path g = via[0].pos;
    for (int i = 1; i < via.length; ++i)
      g = g -- via[i].pos;
    g = g -- top;
    draw(subpath(g, arctime(g, nodeR + 0.1), length(g)), hl + linewidth(1.6),
         Arrow(8));
    label("end", top, N, hl);
    label("rule 2", (via[0].pos + top)/2, NE, rulePen);
    ship();
    break;
  }
  walk(via);
  ring(next.pos);
  label("rule " + string(rule[0]), (next.pos + current.pos)/2, NE, rulePen);
  ship();
  current = next;
}
write("rules used: " + rules);
