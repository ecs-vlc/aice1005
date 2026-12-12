// Union-find for set_algorithms.tex.
//   disjointset-N.pdf: a sequence of unite/find calls on 10 elements, one
//                      frame per call, showing the forest and the array s[]
//   pathCompression.pdf: a tree before and after find(3)
// The C++ is code/disjointSets.h: s[x] is x's parent, or -(rank+1) for a root.
import myutil;

unitsize(1cm);

int n = 10;
real r = 0.3;                                  // node radius
pen call = rgb(0, 0.5, 0), hl = red, rootFill = rgb(1, 0.95, 0.75);

int[] s = array(n, -1);
int[] visited;                                  // nodes visited by the last find

int find(int x) {
  visited.push(x);
  if (s[x] < 0)
    return x;
  return s[x] = find(s[x]);
}

bool unite(int x, int y) {
  int root1 = find(x);
  int root2 = find(y);
  if (root1 == root2)
    return false;
  if (s[root2] < s[root1])
    s[root1] = root2;
  else {
    if (s[root1] == s[root2])
      --s[root1];
    s[root2] = root1;
  }
  return true;
}

bool member(int[] a, int x) {
  for (int v: a)
    if (v == x) return true;
  return false;
}

// the forest: roots at height top, children one unit below their parent;
// leaves take consecutive x positions and parents sit over their children
void drawForest(picture pic = currentpicture, int[] s, int[] marked,
                real top, real x0 = 0.5) {
  pair[] at = new pair[s.length];
  real next = x0;
  void place(int v, int depth) {
    int[] kids;
    for (int c = 0; c < s.length; ++c)
      if (s[c] == v) kids.push(c);
    real x;
    if (kids.length == 0) {
      x = next;
      next += 1;
    } else {
      for (int c: kids) place(c, depth + 1);
      x = (at[kids[0]].x + at[kids[kids.length-1]].x)/2;
    }
    at[v] = (x, top - depth);
  }
  for (int v = 0; v < s.length; ++v)
    if (s[v] < 0) place(v, 0);
  for (int v = 0; v < s.length; ++v)
    if (s[v] >= 0) {
      pair a = at[v], b = at[s[v]];
      pair u = unit(b - a);
      draw(pic, (a + r*u) -- (b - r*u), member(marked, v) ? hl : black,
           Arrow(5));
    }
  for (int v = 0; v < s.length; ++v) {
    path c = circle(at[v], r);
    fill(pic, c, s[v] < 0 ? rootFill : white);
    draw(pic, c, member(marked, v) ? hl + linewidth(1.2) : black);
    label(pic, string(v), at[v]);
  }
}

// the array s[] with the indices underneath; entries in changed are red
void drawArray(picture pic = currentpicture, int[] s, int[] old) {
  for (int i = 0; i < s.length; ++i) {
    bool changed = old.length > 0 && old[i] != s[i];
    path b = box((i, 0), (i + 1, 0.8));
    if (changed) fill(pic, b, rgb(1, 0.88, 0.88));
    draw(pic, b);
    label(pic, "$" + string(s[i]) + "$", (i + 0.5, 0.4), changed ? hl : black);
    label(pic, scale(0.9)*Label(string(i)), (i + 0.5, -0.05), S, gray(0.3));
  }
  label(pic, "\texttt{s[]}", (0, 0.4), W);
}

void frame(string op, string result, int[] old) {
  fill(box((-1.3, -0.9), (10.3, 4.6)), white);
  label("\texttt{" + op + "}" + result, (-1.1, 4.2), E, call);
  drawForest(s, visited, 3.3);
  drawArray(s, old);
  ship();
  erase();
  visited = new int[];
}

void showUnite(int x, int y) {
  int[] old = copy(s);
  bool joined = unite(x, y);
  frame("unite(" + string(x) + ", " + string(y) + ")",
        joined ? "" : "\quad already joined", old);
}

void showFind(int x) {
  int[] old = copy(s);
  int root = find(x);
  frame("find(" + string(x) + ")", " $=" + string(root) + "$", old);
}

frame("DisjointSets ds(10);", "", new int[]);
showUnite(5, 6);
showUnite(7, 8);
showFind(6);
showUnite(3, 6);
showUnite(2, 6);
showUnite(9, 8);
showUnite(9, 3);
showFind(3);
showUnite(3, 4);
showUnite(0, 1);
showUnite(1, 2);
showFind(6);

// path compression: a chain 3 -> 2 -> 1 -> 0 with side branches
int[] before = {-4, 0, 1, 2, 0, 1, 2, -1};
int[] after = copy(before);
after[3] = 0; after[2] = 0;
picture p1, p2;
unitsize(p1, 1cm);
unitsize(p2, 1cm);
drawForest(p1, before, new int[] {3, 2, 1, 0}, 3.0);
label(p1, "before \texttt{find(3)}", (2.5, -0.9));
drawForest(p2, after, new int[] {3, 2}, 3.0);
label(p2, "after", (2.5, -0.9));
add(p1);
add(shift(7, 0)*p2);
draw((6.2, -0.4) -- (6.2, 3.3), gray(0.6));
shipout("pathCompression");
erase();
