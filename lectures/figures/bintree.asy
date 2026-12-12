// Trees for the figures of trees.tex (and later lectures): `import bintree;`.
//
// BNode: a node of a binary search tree with an int key.  insert() builds
// the tree exactly as the lecture's insert does; layout() places the nodes
// with x in key order (in-order rank) and y = -depth, so a node's left
// subtree is always to its left.
// GNode: a node of a general tree with any number of children; layout()
// spaces the leaves evenly and centres each parent over its children.
// Each node carries a pen, so a figure colours nodes (and the edges to them)
// before drawing.  Sizes are in units of unitsize (the figures use 1cm).
settings.outformat = "pdf";
defaultpen(fontsize(11pt));

real nodeR = 0.32;        // radius of a labelled node
real dotR = 0.09;         // radius of an unlabelled node
pen hl = red;             // highlight
pen edgePen = linewidth(0.8);

struct BNode {
  int key;
  string label;           // what is printed; defaults to the key
  BNode left, right, parent;
  pair pos;
  int depth;
  pen p = black;          // outline, edge to this node, and label
  pen fill = white;       // inside (black or red for red-black trees)
  pen text = nullpen;     // label colour, if not p
}

BNode newBNode(int key, BNode parent) {
  BNode n = new BNode;
  n.key = key;
  n.label = string(key);
  n.parent = parent;
  return n;
}

// insert key into the tree with this root; returns the root
BNode insert(BNode root, int key) {
  if (root == null)
    return newBNode(key, null);
  BNode current = root, parent = null;
  while (current != null) {
    if (current.key == key)
      return root;
    parent = current;
    current = (key < current.key) ? current.left : current.right;
  }
  BNode n = newBNode(key, parent);
  if (key < parent.key)
    parent.left = n;
  else
    parent.right = n;
  return root;
}

BNode bst(int[] keys) {
  BNode root = null;
  for (int k : keys)
    root = insert(root, k);
  return root;
}

BNode find(BNode root, int key) {
  BNode current = root;
  while (current != null && current.key != key)
    current = (key < current.key) ? current.left : current.right;
  return current;
}

void inorder(BNode n, BNode[] out) {
  if (n == null) return;
  inorder(n.left, out);
  out.push(n);
  inorder(n.right, out);
}

BNode[] nodes(BNode root) {
  BNode[] out;
  inorder(root, out);
  return out;
}

void setDepth(BNode n, int d) {
  if (n == null) return;
  n.depth = d;
  setDepth(n.left, d + 1);
  setDepth(n.right, d + 1);
}

// x = in-order rank * dx, y = -depth * dy, measured from origin
void layout(BNode root, real dx = 0.8, real dy = 1.0, pair origin = (0, 0)) {
  setDepth(root, 0);
  BNode[] all = nodes(root);
  for (int i = 0; i < all.length; ++i)
    all[i].pos = origin + (i*dx, -all[i].depth*dy);
}

void colour(BNode root, pen p) {
  for (BNode n : nodes(root))
    n.p = p;
}

// the segment between two nodes, stopping at their edges
path edge(pair a, pair b, real ra, real rb) {
  pair u = unit(b - a);
  return (a + ra*u) -- (b - rb*u);
}

void drawTree(BNode root, bool labelled = true) {
  real r = labelled ? nodeR : dotR;
  BNode[] all = nodes(root);
  for (BNode n : all) {
    if (n.left != null)
      draw(edge(n.pos, n.left.pos, r, r), n.left.p + edgePen);
    if (n.right != null)
      draw(edge(n.pos, n.right.pos, r, r), n.right.p + edgePen);
  }
  for (BNode n : all) {
    if (labelled) {
      filldraw(circle(n.pos, nodeR), n.fill, n.p + linewidth(0.6));
      label(n.label, n.pos, n.text == nullpen ? n.p : n.text);
    } else
      fill(circle(n.pos, dotR), n.p);
  }
}

// x = key * scale, y = -depth * dy: a node keeps its x however the tree is
// rearranged (rotations move nodes only up or down)
void layoutByKey(BNode root, real scale, real dy = 1.0, pair origin = (0, 0)) {
  setDepth(root, 0);
  for (BNode n : nodes(root))
    n.pos = origin + (n.key*scale, -n.depth*dy);
}

// the number of levels in the tree at n (empty: 0)
int height(BNode n) {
  return n == null ? 0 : 1 + max(height(n.left), height(n.right));
}

int balance(BNode n) { return height(n.left) - height(n.right); }

// put child where n was, below n's parent; returns the root
BNode replaceChild(BNode root, BNode n, BNode child) {
  if (child != null) child.parent = n.parent;
  if (n.parent == null) return child;
  if (n.parent.left == n) n.parent.left = child; else n.parent.right = child;
  return root;
}

// rotations as in the lecture's rotateLeft; each returns the (new) root
BNode rotateLeft(BNode root, BNode e) {
  BNode r = e.right;
  e.right = r.left;
  if (r.left != null) r.left.parent = e;
  root = replaceChild(root, e, r);
  r.left = e;
  e.parent = r;
  return root;
}

BNode rotateRight(BNode root, BNode e) {
  BNode l = e.left;
  e.left = l.right;
  if (l.right != null) l.right.parent = e;
  root = replaceChild(root, e, l);
  l.right = e;
  e.parent = l;
  return root;
}

// a ring round a node
void ring(pair pos, pen p = hl) {
  draw(circle(pos, nodeR + 0.1), p + linewidth(1.4));
}

// an arrow from node a to node b along the path through `via`
void walk(BNode[] via, pen p = hl) {
  path g;
  for (int i = 0; i < via.length; ++i)
    g = (i == 0) ? via[i].pos : g -- via[i].pos;
  // trim the ends so the arrow starts and stops at the node rings
  real t0 = arctime(g, nodeR + 0.1), t1 = arctime(g, arclength(g) - nodeR - 0.15);
  draw(subpath(g, t0, t1), p + linewidth(1.6), Arrow(8));
}

// a rectangle with rounded corners round the box from a to b
path roundrect(pair a, pair b, real r = 0.35) {
  return (a.x + r, a.y) -- (b.x - r, a.y){right} .. {up}(b.x, a.y + r)
         -- (b.x, b.y - r){up} .. {left}(b.x - r, b.y)
         -- (a.x + r, b.y){left} .. {down}(a.x, b.y - r)
         -- (a.x, a.y + r){down} .. {right}cycle;
}

// a rounded rectangle round the nodes of the subtree at n
path around(BNode n, real m = 0.45) {
  BNode[] all = nodes(n);
  pair lo = all[0].pos, hi = all[0].pos;
  for (BNode k : all) {
    lo = minbound(lo, k.pos);
    hi = maxbound(hi, k.pos);
  }
  return roundrect(lo - (m, m), hi + (m, m));
}

// ---------------------------------------------------------- general trees
struct GNode {
  string label;
  GNode[] kids;
  pair pos;
  pen p = black;
}

GNode g(string label = "" ... GNode[] kids) {
  GNode n = new GNode;
  n.label = label;
  n.kids = kids;
  return n;
}

private real nextLeaf;
private void place(GNode n, int depth, real dx, real dy, pair origin) {
  for (GNode k : n.kids)
    place(k, depth + 1, dx, dy, origin);
  real x;
  if (n.kids.length == 0) {
    x = nextLeaf;
    nextLeaf += dx;
  } else
    x = (n.kids[0].pos.x + n.kids[n.kids.length - 1].pos.x)/2 - origin.x;
  n.pos = origin + (x, -depth*dy);
}

void layout(GNode root, real dx = 0.8, real dy = 1.0, pair origin = (0, 0)) {
  nextLeaf = 0;
  place(root, 0, dx, dy, origin);
}

void collect(GNode n, GNode[] out) {
  out.push(n);
  for (GNode k : n.kids)
    collect(k, out);
}

GNode[] nodes(GNode root) {
  GNode[] out;
  collect(root, out);
  return out;
}

void colour(GNode root, pen p) {
  for (GNode n : nodes(root))
    n.p = p;
}

// labelled: nodes are circles holding their labels; otherwise dots
void drawTree(GNode root, bool labelled = false) {
  real r = labelled ? nodeR : dotR;
  GNode[] all = nodes(root);
  for (GNode n : all)
    for (GNode k : n.kids)
      draw(edge(n.pos, k.pos, r, r), k.p + edgePen);
  for (GNode n : all) {
    if (labelled) {
      filldraw(circle(n.pos, nodeR), white, n.p + linewidth(0.6));
      label(n.label, n.pos, n.p);
    } else
      fill(circle(n.pos, dotR), n.p);
  }
}

// the depth of the deepest node below n (n itself: 0)
int height(GNode n) {
  int h = 0;
  for (GNode k : n.kids)
    h = max(h, height(k) + 1);
  return h;
}

// a triangle round the subtree at n: apex above n, base below its deepest
// nodes, wide enough for all of them
path triangle(GNode n, real dy = 1.0, real m = 0.3) {
  GNode[] all = nodes(n);
  real lo = n.pos.x, hi = n.pos.x, bottom = n.pos.y;
  for (GNode k : all) {
    lo = min(lo, k.pos.x);
    hi = max(hi, k.pos.x);
    bottom = min(bottom, k.pos.y);
  }
  pair apex = n.pos + (0, 2m);
  return apex -- (hi + 2m, bottom - m) -- (lo - 2m, bottom - m) -- cycle;
}

GNode[] leaves(GNode root) {
  GNode[] out;
  for (GNode n : nodes(root))
    if (n.kids.length == 0)
      out.push(n);
  return out;
}

// ------------------------------------------------- rotation diagrams
// A subtree drawn as a triangle hanging from apex, of height h (in units),
// filled, with a label inside.
pen magentaT = rgb(0.85, 0.3, 0.85), greenT = rgb(0.2, 0.65, 0.2),
    brownT = rgb(0.7, 0.55, 0.45), tealT = rgb(0.2, 0.6, 0.65);

// `below` is printed under the base (e.g. the range of keys it holds)
void subtree(pair apex, real h, pen colour, string text = "", string below = "") {
  real w = 0.45 + 0.3*h;
  path t = apex -- (apex + (w, -h)) -- (apex + (-w, -h)) -- cycle;
  filldraw(t, colour + opacity(0.85), black + linewidth(0.5));
  if (text != "")
    label(text, apex + (0, -0.68h), black + fontsize(10pt));
  if (below != "")
    label(below, apex + (0, -h), S, fontsize(10pt));
}

// a letter node: a circle with a label
void letter(pair pos, string name, pen p = black) {
  filldraw(circle(pos, nodeR), white, p + linewidth(0.8));
  label(name, pos, p);
}

void stem(pair pos) { draw((pos + (0, 0.9)) -- (pos + (0, nodeR)), edgePen); }

void join(pair a, pair b) { draw(edge(a, b, nodeR, 0), edgePen); }

void action(pair a, pair b, string text) {
  draw(a{right} .. {right}b, rgb(0.6, 0, 0.6) + linewidth(1), Arrow(8));
  label("\texttt{" + text + "}", (a + b)/2 + (0, 0.25), N, rgb(0.6, 0, 0.6));
}
