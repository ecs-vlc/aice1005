// The three cases of removing a node n with at most one child
// (balanced_trees.tex, "Code to remove Node n"): in every case n's only
// child (or nothing) takes n's place.  Frames add one case at a time.
import bintree;
unitsize(1cm);
pen call = rgb(0.6, 0, 0.6);

void panel(real y, string text, string nodeName, int side) {
  // before: parent stub, n, and its child subtree (side -1 left, +1 right,
  // 0 none); after: the child subtree straight under the parent stub
  pair n = (0.8, y);
  stem(n);
  if (side != 0) {
    pair c = n + (0.7*side, -0.9);
    draw(edge(n, c, nodeR, 0), edgePen);
    subtree(c, 0.9, side < 0 ? greenT : brownT);
  }
  letter(n, nodeName);
  draw((2.3, y - 0.3) -- (3.7, y - 0.3), call + linewidth(1), Arrow(7));
  label("\texttt{" + text + "}", (3.0, y - 0.3), N, call);
  pair m = (5.0, y);
  draw((m + (0, 0.9)) -- (side == 0 ? m + (0, 0.25) : m), edgePen);
  if (side != 0)
    subtree(m, 0.9, side < 0 ? greenT : brownT);
  else
    label("\texttt{nullptr}", m, fontsize(9pt));
}
draw(box((-0.9, -8.1), (6.2, 1.3)), invisible);
panel(0, "remove(50)", "50", 0);
shipout("tree-remove-0");
panel(-2.8, "remove(20)", "20", -1);
shipout("tree-remove-1");
panel(-6.6, "remove(90)", "90", +1);
shipout("tree-remove-2");
erase();
