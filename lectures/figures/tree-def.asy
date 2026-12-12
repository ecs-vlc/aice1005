// What a tree is (trees.tex, "Defining Trees"): a graph, an undirected
// graph, and a tree (connected, acyclic, undirected).  Frame 0 shows all
// three; frames 1-3 highlight each in turn, with the bullets.  Complete
// frames on a white background, all the same size, for \multipdf.
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(11pt));

pair[] p = {(0, 0), (1.3, 0.6), (2.2, -0.2), (0.7, -1.2), (1.9, -1.5), (0.1, 1.1)};
int[][] graphEdges = {{0, 1}, {1, 2}, {2, 4}, {4, 3}, {3, 0}, {0, 5}, {5, 1}, {1, 3}};
int[][] treeEdges = {{0, 1}, {1, 2}, {1, 3}, {3, 4}, {0, 5}};
string[] names = {"graph", "undirected graph", "tree"};
real r = 0.09;

void panel(int k, pen q) {
  pair o = (4.6*k, 0);
  int[][] e = (k == 2) ? treeEdges : graphEdges;
  for (int[] ab : e) {
    pair a = o + p[ab[0]], b = o + p[ab[1]];
    path s = (a + r*unit(b - a)) -- (b - r*unit(b - a));
    if (k == 0)
      draw(s, q + linewidth(0.8), Arrow(6));
    else
      draw(s, q + linewidth(0.8));
  }
  for (pair x : p)
    fill(circle(o + x, r), q);
  label(names[k], o + (1.1, -2.0), q);
  if (k == 2)
    label("(connected, acyclic, undirected)", o + (1.1, -2.5), q);
}

for (int f = 0; f < 4; ++f) {
  fill(box((-0.8, -2.9), (12.4, 1.5)), white);
  for (int k = 0; k < 3; ++k)
    panel(k, (f == k + 1) ? red : black);
  shipout("tree-def-" + string(f));
  erase();
}
