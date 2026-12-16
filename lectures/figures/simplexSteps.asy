// The simplex method on the chairs-and-tables problem, from simplexData.py
// (simplex_data.asy): on the left the feasible region and the current
// vertex, on the right the dictionary (the basic variables and f in terms
// of the non-basic variables, which are zero).  Replaces simplexAlg.asy,
// which animated a random tableau.  Also maxFlow-N, the haggis network.
import myutil;
usepackage("xcolor");
include "simplex_data.asy";

int f = 0;
void shipFrame(string stem, pair lo, pair hi, real u) {
  picture bg;
  unitsize(bg, u);
  fill(bg, box(lo, hi), white);
  add(bg, currentpicture);
  shipout(stem + "-" + string(f), bg);
  ++f;
  erase();
  unitsize(u);
}

// ---- the simplex steps -------------------------------------------------------
real u = 0.32cm;
unitsize(u);
pair[] region = {(0, 0), (12, 0), (8, 6), (0, 10)};
pen regionPen = rgb(0.88, 0.95, 0.88), pathPen = red + linewidth(2.2);

void geometry(int k) {
  guide g;
  for (pair p: region) g = g--p;
  fill(g--cycle, regionPen);
  draw((0, 0)--(14.5, 0), Arrow(6));
  draw((0, 0)--(0, 12.5), Arrow(6));
  label("$x_1$ (chairs)", (14.5, 0), S);
  label("$x_2$ (tables)", (0, 12.5), N);
  draw((0, 10)--(20, 0), gray(0.5) + dashed);                             // wood: 2x1 + 4x2 = 40
  draw((0, 18)--(12, 0), gray(0.5) + dashed);                             // hours: 3x1 + 2x2 = 36
  label(scale(0.8)*Label("wood"), (17, 1.5), gray(0.4));
  label(scale(0.8)*Label("hours"), (2.2, 15.5), E, gray(0.4));
  draw(g--cycle, linewidth(0.8));
  int step = sStep[k];
  for (int s = 0; s < step; ++s) draw(spath[s]--spath[s + 1], pathPen);
  if (sEnter[k] > 0)
    draw(spath[step]--spath[step + 1], blue + linewidth(1.5) + dashed, Arrow(9));
  for (pair p: region) dot(p, linewidth(4));
  dot(sAt[k], red + linewidth(9));
}

void dictionary(int k) {
  // everything stays above y = 0, so no frame reaches below the drawing
  pair o = (23, 16.8);
  for (int i = 0; i < sLines[k].length; ++i)
    label(scale(1.3)*Label("$" + sLines[k][i] + "$"), o + (0, -3.3*i), E);
  for (int i = 0; i < sNotes[k].length; ++i)
    label(scale(1.05)*Label(sNotes[k][i]), o + (0, -10.4 - 2.5*i), E);
}

for (int k = 0; k < sFrames; ++k) {
  geometry(k);
  dictionary(k);
  shipFrame("simplexSteps", (-2, -2.5), (55, 19.5), u);
}

// ---- maximum flow ----------------------------------------------------------------
real v = 1cm;
unitsize(v);
string[] name = {"S", "A", "B", "C", "D", "T"};
pair[] at = {(0, 1.5), (2.2, 3), (2.2, 0), (4.4, 1.9), (6.6, 3), (7.8, 0.7)};
pair node(string s) { for (int i = 0; i < name.length; ++i) if (name[i] == s) return at[i]; return (0, 0); }
string[] city = {"Edinburgh", "", "", "", "", "Southampton"};
f = 0;
for (int frame = 0; frame < 3; ++frame) {
  for (int e = 0; e < mfCap.length; ++e) {
    pair a = node(mfFrom[e]), b = node(mfTo[e]);
    bool full = frame >= 1 && mfFlow[e] == mfCap[e];
    pen p = frame == 2 && mfCut[e] ? red + linewidth(2) : (full ? linewidth(1.6) : linewidth(0.8));
    pair d = 0.32*unit(b - a);              // stop at the node circles
    draw((a + d)--(b - d), p, Arrow(8));
    string lab = frame == 0 ? string(mfCap[e]) : string(mfFlow[e]) + "/" + string(mfCap[e]);
    label(scale(0.85)*Label(lab), (a + b)/2, unit(rotate(90)*(b - a)),
          frame == 2 && mfCut[e] ? red : (frame >= 1 ? blue : black), Fill(white));
  }
  for (int i = 0; i < name.length; ++i) {
    filldraw(circle(at[i], 0.3), white, black);
    label(name[i], at[i]);
    if (city[i] != "") label(scale(0.8)*Label(city[i]), at[i] - (0, 0.35), S);
  }
  if (frame >= 1) label("flow $= " + string(mfValue) + "$", (3.9, -0.9), blue);
  if (frame == 2) label("cut $= " + string(mfValue) + "$", (3.9, -1.5), red);
  shipFrame("maxFlow", (-0.9, -1.9), (8.6, 3.6), v);
}
