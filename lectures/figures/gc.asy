// Graph-colouring figures for optimisation.tex, drawn from gc_data.asy
// (gcData.py, which recomputes every colour conflict and cost):
//   ColourConflicts-N, GraphMutation-N, Crossover-N, GalinierHao-N
// Replaces the MetaPost files of the same names.  Conflicts (edges whose
// ends have the same colour) are red; each frame is drawn complete on an
// opaque box of the same size.
import myutil;

unitsize(1mm);
real r = 3;                           // node radius (mm)
pen conflictPen = red + linewidth(2.2);
pen[] palette = {red, heavygreen, rgb(0.1, 0.1, 1), yellow, white};
string codes = "rgbyw";

pair[] P;
int[][] E;
string stem;
int frameNo = 0;
string current = "";
pair lo, hi;

void beginGraph(int n, pair[] pos, int[][] edges) { P = pos; E = edges; }

void beginFrame(string s, pair l, pair h) {
  if (s != current) { current = s; frameNo = 0; }
  stem = s; lo = l; hi = h;
}

pen nodePen(string c) {
  int k = find(codes, c);
  return k < 0 ? white : palette[k];
}

void graphCopy(pair shift, string colours, bool showConflicts, bool showCost) {
  bool coloured = substr(colours, 0, 1) != "-";
  int cost = 0;
  for (int[] e: E) {
    string a = substr(colours, e[0], 1), b = substr(colours, e[1], 1);
    bool bad = coloured && a != "w" && a == b;
    if (bad) ++cost;
    path q = P[e[0]] + shift -- P[e[1]] + shift;
    draw(q, bad && showConflicts ? conflictPen : black + linewidth(0.5));
  }
  for (int k = 0; k < P.length; ++k)
    filldraw(circle(P[k] + shift, r), coloured ? nodePen(substr(colours, k, 1)) : white,
             black + linewidth(0.5));
  if (showCost) {
    real xmax = -1e9, xmin = 1e9;
    for (pair p: P) { xmax = max(xmax, p.x); xmin = min(xmin, p.x); }
    label(scale(1.6)*Label("cost = " + string(cost)), shift + ((xmin + xmax)/2, -9));
  }
}

void crossNode(int k, pair shift) {
  pair c = P[k] + shift;
  draw((c - (3.5, 3.5))--(c + (3.5, 3.5)), linewidth(1.6));
  draw((c - (3.5, -3.5))--(c + (3.5, -3.5)), linewidth(1.6));
}

void circleNode(int k) { draw(circle(P[k], 6), red + dashed + linewidth(1)); }

void endFrame() {
  picture bg;
  unitsize(bg, 1mm);
  fill(bg, box(lo, hi), white);
  add(bg, currentpicture);
  shipout(stem + "-" + string(frameNo), bg);
  ++frameNo;
  erase();
  unitsize(1mm);
}

include "gc_data.asy";
