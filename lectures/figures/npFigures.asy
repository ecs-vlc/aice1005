// Figures for np.tex.  Numbers and graphs come from npData.py
// (np_data.asy).  Replaces VertexCover.mp, trivialtsp.mp, vcsat.asy,
// npneqp.svg, dp.pdf (no source) and turingMachine.png (a web image).
//   vcsat-N           the reduction from 3-SAT to vertex cover
//   VertexCover-N     a graph and a minimum vertex cover
//   trivialtsp-N      an easy TSP instance
//   dp, npneqp        the classes of decision problems
//   turingMachine     a Turing machine that adds one to a binary number
// Animation frames are drawn from scratch on the same opaque box.
import myutil;
include "np_data.asy";

pen chosen = rgb(0.15, 0.35, 1), bad = red + linewidth(3);
int f;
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

// ---- 3-SAT to vertex cover ---------------------------------------------------
real U = 2.8cm;
unitsize(U);
real r = 0.05;
pair litPos(int i, bool b) { return (i + (b ? -0.2 : 0.2), 0); }
pair cornerPos(int c, int k) {
  pair[] d = {(-0.2, -0.7), (0, -0.5), (0.2, -0.7)};
  return (1.5c, 0) + d[k];
}
string litName(int i, bool b) { return (b ? "" : "\neg ") + "x_" + string(i); }

string formula() {
  string s;
  for (int c = 0; c < mClause; ++c) {
    if (c > 0) s += " \wedge ";
    s += "(";
    for (int k = 0; k < 3; ++k)
      s += (k > 0 ? " \vee " : "") + litName(clause[c][k][0], clause[c][k][1] == 1);
    s += ")";
  }
  return "$" + s + "$";
}

bool[] none = {false, false, false, false};
// stage: 0 formula, 1 variables, 2 triangles, 3.. links one clause at a time
void sat(int stage, bool[] x = none, bool showX = false, int[][] corners = new int[][],
         int[][] badEdge = new int[][], string note = "", pen notePen = black) {
  label(formula(), (1.5, 0.5));
  if (stage >= 3)
    for (int c = 0; c < min(stage - 2, mClause); ++c)
      for (int k = 0; k < 3; ++k)
        draw(cornerPos(c, k)--litPos(clause[c][k][0], clause[c][k][1] == 1));
  for (int[] e: badEdge)
    draw(cornerPos(e[0], e[1])--litPos(e[2], e[3] == 1), bad);
  if (stage >= 1)
    for (int i = 0; i < nVar; ++i) {
      draw(litPos(i, true)--litPos(i, false));
      for (bool b: new bool[] {true, false}) {
        filldraw(circle(litPos(i, b), r), showX && x[i] == b ? chosen : white);
        label("$" + litName(i, b) + "$", litPos(i, b) + (0, r), N);
      }
    }
  if (stage >= 2)
    for (int c = 0; c < mClause; ++c) {
      draw(cornerPos(c, 0)--cornerPos(c, 1)--cornerPos(c, 2)--cycle);
      for (int k = 0; k < 3; ++k) {
        bool on = false;
        for (int[] cc: corners) if (cc[0] == c && cc[1] == k) on = true;
        filldraw(circle(cornerPos(c, k), r), on ? chosen : white);
      }
    }
  if (note != "") label(note, (1.5, -0.95), notePen);
}

string assign(bool[] x) {
  string s;
  for (int i = 0; i < nVar; ++i)
    s += (i > 0 ? ", " : "") + "x_" + string(i) + " = " + (x[i] ? "\mathrm{T}" : "\mathrm{F}");
  return "$" + s + "$";
}

pair lo = (-0.45, -1.1), hi = (3.65, 0.65);
string task = "cover every edge with $n + 2m = " + string(nVar) + " + 2\times" +
              string(mClause) + " = " + string(kCover) + "$ vertices";
f = 0;
for (int stage = 0; stage <= 2 + mClause; ++stage) {
  sat(stage);
  shipFrame("vcsat", lo, hi, U);
}
sat(5, note = task);
shipFrame("vcsat", lo, hi, U);
sat(5, try0X, true, note = "try " + assign(try0X));
shipFrame("vcsat", lo, hi, U);
sat(5, try0X, true, try0Corner, try0Bad,
    "clause " + string(try0BadClause + 1) + " is false: an edge is left uncovered", red);
shipFrame("vcsat", lo, hi, U);
sat(5, try1X, true, note = "try " + assign(try1X));
shipFrame("vcsat", lo, hi, U);
sat(5, try1X, true, try1Corner, note = "every edge is covered: every clause is true", chosen);
shipFrame("vcsat", lo, hi, U);

// ---- vertex cover example --------------------------------------------------------
real V = 0.55cm;
unitsize(V);
void vcGraph(bool cover) {
  for (int[] e: vcEdge) draw(vcPos[e[0]]--vcPos[e[1]], gray(0.3));
  for (int v = 0; v < vcPos.length; ++v) {
    bool on = false;
    for (int c: vcCover) if (c == v) on = true;
    filldraw(circle(vcPos[v], 0.18), cover && on ? red : white, black);
  }
}
f = 0;
vcGraph(false);
shipFrame("VertexCover", (-0.6, -0.6), (10.1, 5.2), V);
vcGraph(true);
shipFrame("VertexCover", (-0.6, -0.6), (10.1, 5.2), V);

// ---- an easy TSP --------------------------------------------------------------------
real T = 1cm;
unitsize(T);
pair city(int k) { return 2*dir(90 - 36k); }
f = 0;
for (int frame = 0; frame < 2; ++frame) {
  if (frame == 1) {
    guide g;
    for (int k = 0; k < 10; ++k) g = g--city(k);
    draw(g--cycle, red + linewidth(1));
  }
  for (int k = 0; k < 10; ++k) dot(city(k), linewidth(5));
  shipFrame("trivialtsp", (-2.3, -2.3), (2.3, 2.3), T);
}

// ---- the classes of decision problems ------------------------------------------------
unitsize(1cm);
path NP = ellipse((0, 0), 2.6, 1.8);
path P = circle((-1.0, -0.15), 0.95);
path hard = shift(3.6, 0)*scale(2.0, 2.2)*unitcircle;   // NP-hard
pen boxPen = black + linewidth(0.7);
void frameBox(string title) {
  draw(box((-3.4, -2.5), (3.4, 2.5)), boxPen);
  label(title, (-3.3, 2.4), SE);
}
frameBox("Decision problems");
fill(hard, rgb(1, 0.88, 0.88));
picture npc;
fill(npc, NP, rgb(1, 0.6, 0.6));
clip(npc, hard);
add(npc);
draw(hard, red + dashed);
draw(NP, boxPen);
filldraw(P, rgb(0.85, 0.9, 1), boxPen);
label("P", (-1.0, -0.15));
label("NP", (-0.4, 1.35));
label(minipage("\centering NP-\\complete", 1.5cm), (2.05, 0));
label("NP-hard", (4.3, 1.5), red);
label(scale(0.7)*Label("graph isomorphism?"), (0.85, -0.95));
label(scale(0.7)*Label("factoring?"), (0.6, 0.75));
label(scale(0.8)*Label("(if P $\ne$ NP)"), (-3.3, -2.4), NE, gray(0.4));
clip(box((-3.45, -2.55), (5.8, 2.55)));
shipout("dp");
erase();

unitsize(1cm);
frameBox("Decision problems");
filldraw(NP, rgb(0.85, 0.9, 1), boxPen);
label("P = NP", (0, 0));
label(scale(0.8)*Label("(if P = NP)"), (-3.3, -2.4), NE, gray(0.4));
shipout("npneqp");
erase();

// ---- a Turing machine ------------------------------------------------------------------
unitsize(1cm);
string[] tape = {"", "", "1", "0", "1", "1", "", ""};
int head = 5;
real w = 0.8;
for (int k = 0; k < tape.length; ++k) {
  draw(box((k*w, 0), ((k + 1)*w, w)));
  label("\texttt{" + (tape[k] == "" ? "\textvisiblespace" : tape[k]) + "}", ((k + 0.5)*w, w/2));
}
label("$\cdots$", (-0.35, w/2));
label("$\cdots$", (tape.length*w + 0.35, w/2));
pair h = ((head + 0.5)*w, w);
filldraw(box(h + (-1.0, 1.0), h + (1.0, 1.8)), rgb(0.9, 0.95, 1));
label("state: \textsf{carry}", h + (0, 1.4));
draw(h + (0, 1.0)--h + (0, 0.05), linewidth(1.2), Arrow(8));
label("head", h + (0, 0.55), E, fontsize(9pt));
label(minipage("\small Rules (add one to a binary number):\\[2pt]"
  + "\textsf{carry}, read \texttt{1}: write \texttt{0}, move left, \textsf{carry}\\"
  + "\textsf{carry}, read \texttt{0} or \texttt{\textvisiblespace}: write \texttt{1}, stop", 7.5cm),
  (-0.2, -0.4), SE);
shipout("turingMachine");
erase();
