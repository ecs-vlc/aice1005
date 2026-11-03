settings.outformat="pdf";
struct tree
{
  tree left = null;
  tree right = null;
  string key = "";
}

tree operator init() {return new tree;}
  
tree newtree()
{
  return null;
}

tree add(tree t, string key)
{
  if (t == null) {
    tree tt;
    tt.key = key;
    return tt;
  }
  else if (key == t.key) {
    return t;
  }
  else if (key < t.key) {
    tree tt;
    tt.left = add(t.left, key);
    tt.key = t.key;
    tt.right = t.right;
    return tt;
  }
  else {
    tree tt;
    tt.left = t.left;
    tt.key = t.key;
    tt.right = add(t.right, key);
    return tt;
  }
}

bool contains(tree t, string key)
{
  if (t == null)
    return false;
  else if (key == t.key)
    return true;
  else if (key < t.key)
    return contains(t.left, key);
  else
    return contains(t.right, key);
}

void write(file out=stdout, tree t)
{
  if (t != null) {
    if(t.left != null) {
      write(out,t.left);
    }
    write(out,t.key,endl);
    write(out,"->");
    if (t.right != null) {
      write(out,t.right);
    }
  }
}

real xlen=10;
real ylen=30;

picture drawtree(tree t)
{
  picture subtree;
  picture nodelabel;
  label(nodelabel, t.key,(0,0));
  if (t.left==null && t.right==null) {
    add(subtree, bbox(nodelabel,white, FillDraw));
    add(subtree, nodelabel);
    return subtree;
  }
  if (t.left==null) {
    picture rt = drawtree(t.right);
    draw(subtree,(0,0)--(xlen,-ylen));
    add(subtree, bbox(nodelabel,white, FillDraw));
    add(subtree, nodelabel);
    add(subtree, rt, (xlen,-ylen));
    return subtree;
  }
  if (t.right==null) {
    picture lt = drawtree(t.left);
    draw(subtree,(0,0)--(-xlen,-ylen));
    add(subtree, bbox(nodelabel,white, FillDraw));
    add(subtree, nodelabel);
    add(subtree, lt, (-xlen,-ylen));
    return subtree;
  }
  picture lt = drawtree(t.left);
  picture rt = drawtree(t.right);
  real lp = -truepoint(lt, E).x -0.5*xlen;
  real rp = -truepoint(rt, W).x + 0.5*xlen;
  draw(subtree,(0,0)--(lp,-ylen));
  draw(subtree,(0,0)--(rp,-ylen));
  add(subtree, bbox(nodelabel,white, FillDraw));
  add(subtree, nodelabel);
  add(subtree, lt, (lp,-ylen));
  add(subtree, rt, (rp,-ylen));
  return subtree;
}

file fin = input("text.dat");
string[] text = fin;

tree bt = newtree();
for (int i=0; i<text.length; i+=1) {
  bt = add(bt, text[i]);
}




shipout(drawtree(bt));

