settings.outformat="pdf";
size(800,0);


string[] init_array = {"a","b","c","d"};


int n = init_array.length;

struct tree
{
  tree left = null;
  tree right = null;
  string[] array;
}

tree operator init() {return new tree;}

tree newtree(string[] a)
{
  tree t = new tree;
  t.array = a;
  return t;
}

tree root = newtree(init_array);

tree sort(tree t, int i, int j) {
  write(i,j);
  if (j>0) {
    t.left = sort(newtree(copy(t.array)), i, 0);
    string[] c1 = copy(t.array);
    string v = c1[j];
    c1[j] = c1[j-1];
    c1[j-1] = v;
    t.right = sort(newtree(c1), i, j-1);
    return t;
  } else {
    if (i<n) {
      return sort(t, i+1, i);
    } else {
      return newtree(t.array);
    }
  }
}

tree dtree = sort(root, 2, 1);


real dy = -4;

void drawtree(tree t, pair pos, real dx, pair p) {
  if (t.left == null) {
    string s;
    for(int i=0; i<t.array.length; ++i)
      s = s + t.array[i];
    label(s, pos+(0,0.2dy), p);
  } else {
    draw(pos+(-dx,dy)--pos--pos+(dx,dy));
    string s;
    for(int i=0; i<t.array.length; ++i)
      s = s + t.array[i];
    label(s, pos, red, Fill(white));
    drawtree(t.left, pos+(-dx,dy), 0.5*dx, W);
    drawtree(t.right, pos+(dx,dy), 0.5*dx, E);
  }
}

drawtree(dtree, (0,0), 40, (0,0));
