// The nodes of binary_tree (trees.tex, "C++ Code"): each Node holds its
// element and pointers to its parent and its left and right children;
// the tree holds a pointer to the root.
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(10pt));

real w = 1.0, h = 0.5;       // one cell; a node is two cells wide, three high
pen thin = linewidth(0.5), thick = linewidth(1.1);

struct TreeNode {
  pair pos;                  // centre of the element cell
  string key;
  pair parentDot() { return pos + (0, h); }
  pair leftDot()   { return pos + (-w/2, -h); }
  pair rightDot()  { return pos + (w/2, -h); }
  real top()       { return pos.y + 1.5h; }
  real bottom()    { return pos.y - 1.5h; }
}

TreeNode node(pair pos, string key) {
  TreeNode n = new TreeNode;
  n.pos = pos;
  n.key = key;
  return n;
}

void nullAt(pair p) { label(scale(0.7)*"\texttt{null}", p); }

// isRoot: the parent pointer is null; leaf: both children are null
void draw(TreeNode n, bool isRoot, bool leaf) {
  pair c = n.pos;
  filldraw(box(c - (w, 1.5h), c + (w, 1.5h)), white, thick);
  draw((c.x - w, c.y + 0.5h) -- (c.x + w, c.y + 0.5h), thin);
  draw((c.x - w, c.y - 0.5h) -- (c.x + w, c.y - 0.5h), thin);
  draw((c.x, c.y - 1.5h) -- (c.x, c.y - 0.5h), thin);
  label("\texttt{" + n.key + "}", c);
  if (isRoot) nullAt(n.parentDot()); else dot(n.parentDot(), linewidth(4));
  if (leaf) {
    nullAt(n.leftDot());
    nullAt(n.rightDot());
  } else {
    dot(n.leftDot(), linewidth(4));
    dot(n.rightDot(), linewidth(4));
  }
}

void pointTo(path g) { draw(g, linewidth(0.8), Arrow(6)); }

TreeNode root = node((0, 0), "50");
TreeNode a = node((-2.7, -2.8), "37");
TreeNode b = node((2.7, -2.8), "75");

draw(root, true, false);
draw(a, false, true);
draw(b, false, true);
// child pointers to the inner corners of the children, parent pointers to
// the outer part of the root, so that the two never cross
pointTo(root.leftDot() -- (a.pos.x + 0.6, a.top()));
pointTo(root.rightDot() -- (b.pos.x - 0.6, b.top()));
pointTo(a.parentDot() -- (root.pos.x - 0.85, root.bottom()));
pointTo(b.parentDot() -- (root.pos.x + 0.85, root.bottom()));

// labels for the fields, beside the root
label("\texttt{parent}", root.parentDot() + (w, 0), E);
label("\texttt{element}", root.pos + (w, 0), E);
label("\texttt{left}", root.leftDot() - (w/2, 0), W);
label("\texttt{right}", root.rightDot() + (w/2, 0), E);

// the tree's root pointer
pair rp = (-2.6, 1.6);
draw(box(rp - (0.3, 0.25), rp + (0.3, 0.25)), thin);
dot(rp, linewidth(4));
label("\texttt{root}", rp - (0.3, 0), W);
pointTo(rp -- (root.pos.x - w, rp.y) -- (root.pos.x - w, rp.y) {right}
      .. {down}(root.pos.x - 0.6, root.top()));
