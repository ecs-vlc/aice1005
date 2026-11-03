settings.outformat="pdf";
size(400,0);

struct Node {
  Node[] child;
  bool leaf;
  real width;
  string str;
  static Node Node() {
    Node n = new Node;
    n.leaf = true;
    n.width = 1;
    return n;
  }
}
from Node unravel Node;

string[] words = {'a$', 'abba$', 'ba$', 'baa$', 'baba$', 'car$'};


void create(Node node, string[] words) {
  string letter = words[0];
  string[] list;
  for (int i=0; i<words.length; ++i) {
    if (words[0]==letter) {
}

real compute_width(Node node) {
  if (!node.leaf) {
    node.width = 0;
    for (int i=0; i<node.child.length; ++i)
      node.width += compute_width(node.child[i]);
  }
  return node.width;
}

Node root;
create(root, 10);
compute_width(root);

void drawtree(Node node, pair pos) {
  dot(pos, linewidth(3));
  //  label(string(node.width), pos, red);
  if (!node.leaf) {
    real w = node.width;
    w -= 0.5*(node.child[0].width+node.child[node.child.length-1].width);
    pair newpos = pos + (-0.5*(node.width-node.child[0].width),0);
    draw(newpos--newpos+(w,0));
    for (int i=0; i<node.child.length; ++i) {
      draw(newpos--newpos+(0,-1));
      drawtree(node.child[i], newpos+(0,-1));
      if (i<node.child.length-1)
        newpos += (0.5*(node.child[i].width+node.child[i+1].width),0);
    }
  }
}

drawtree(root, (0,0));
