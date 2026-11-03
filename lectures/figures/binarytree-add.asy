settings.outformat="pdf";
import binarytree;

size(400,0);

int nrand()
{
  return floor(100.0*rand()/randMax);
}

int nopic = 0;
void out()
{
  draw(box((-13.2,-10.2),(13.2,1.8)), white);
  string fn = "binarytree-add" + string(nopic);
  ++nopic;
  shipout(fn);
}



picture nodepic;
draw(nodepic, box((-1,0),(1,1)));
draw(nodepic, (-0.5,0)--(-0.5,1));
draw(nodepic, (0.5,0)--(0.5,1));
dot(nodepic, (-0.75,0.5),linewidth(5));
dot(nodepic, (0.75,0.5),linewidth(5));

void node(pair pos, int elem, int level, bool l, bool r)
{
  add(shift(pos)*nodepic);
  label(string(elem), pos+(0,0.5));
  if (l)
    draw(pos+(-0.75,0.5)--pos+(-2^(3-level),-1), Arrow);
  if (r)
    draw(pos+(0.75,0.5)--pos+(2^(3-level),-1), Arrow);
}

void drawsubtree(binarytreeNode bt, pair pos, int level)
{
  node(pos, bt.key, level, bt.left!=null, bt.right!=null);
  if (bt.left!=null)
    drawsubtree(bt.left, pos+(-2^(3-level),-2), level+1);
  if (bt.right!=null)
    drawsubtree(bt.right, pos+(2^(3-level),-2), level+1);
}

void drawtree(binarytree bt)
{
  draw(box((-0.5,0),(0.5,1)));
  dot((0,0.5),linewidth(5));
  if (bt.root!=null) {
    draw((0,0.5)--(0,-1),Arrow);
    drawsubtree(bt.root, (0,-2), 0);
  }
}

binarytree st;
drawtree(st);
for (int i=0; i<10; ++i) {
  int r = nrand();
  label("add("+string(r)+")", (-3,1));
  out();
  erase();
  st.addKey(r);
  drawtree(st);
  out();
}
