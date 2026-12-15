// The toy lattice problem of dynamic_programming.tex, from latticeData.py
// (lattice_data.asy):
//   lattice_prob            the problem: link costs in red
//   dynamicprog-N           forward pass column by column (the cost of the
//                           best path to each site, and the link that gave
//                           it in blue), then the backward pass
//   lattice_prob_notation   the notation for the costs of the links
// Replaces lattice_prob.mp, dynamicprog.mp and lattice_prob_notation.fig.
import myutil;
include "lattice_data.asy";

real U = 0.6cm;                // drawn small so the slide scales it up
unitsize(U);
real r = 0.32;
pen linkPen = gray(0.55) + linewidth(0.8), wPen = red, cPen = blue,
    bestPen = rgb(0.3, 0.55, 1) + linewidth(2.2), pathPen = blue + linewidth(3.5);

pair P(int i, int j) { return (i, j); }

int cost(int i, int j) {
  for (int[] s: site) if (s[0] == i && s[1] == j) return s[2];
  return -1;
}

void sites(int upto = -1) {           // costs shown for columns <= upto
  for (int[] s: site) {
    if (s[0] <= upto) {
      filldraw(circle(P(s[0], s[1]), r), white, black + linewidth(0.6));
      label(scale(0.7)*Label(string(s[2])), P(s[0], s[1]), cPen);
    } else
      dot(P(s[0], s[1]), black + linewidth(4));
  }
}

void links() {
  for (int[] l: link) {
    pair a = P(l[0], l[1]), b = P(l[0] + 1, l[1] + l[2]);
    draw(a--b, linkPen);
  }
}

void weights() {
  for (int[] l: link) {
    pair a = P(l[0], l[1]), b = P(l[0] + 1, l[1] + l[2]);
    // just above the link (left of its direction), so the link stays
    // visible: each diamond holds the weights of its two lower sides
    label(scale(0.8)*Label(string(l[3])), (a + b)/2 + 0.27*unit(rotate(90)*(b - a)), wPen);
  }
}

// links into column i that achieve the best cost at their far end
void best(int i) {
  for (int[] l: link)
    if (l[0] + 1 == i && cost(l[0], l[1]) + l[3] == cost(i, l[1] + l[2]))
      draw(P(l[0], l[1])--P(i, l[1] + l[2]), bestPen);
}

void axes() {
  for (int i = 0; i <= n; ++i) label(scale(0.8)*Label("$" + string(i) + "$"), (i, -n/2 - 0.9), gray(0.3));
  for (int j = -n#2; j <= n#2; ++j) label(scale(0.8)*Label("$" + string(j) + "$"), (-0.9, j), gray(0.3));
  label(scale(0.8)*Label("$i$"), (n + 0.6, -n/2 - 0.9), gray(0.3));
  label(scale(0.8)*Label("$j$"), (-0.9, n/2 + 0.7), gray(0.3));
}

// every frame is drawn from scratch on the same opaque box
void ship(string name, int bestUpto, int costUpto, int pathLinks) {
  picture bg;
  unitsize(bg, U);
  fill(bg, box((-1.4, -n/2 - 1.4), (n + 0.9, n/2 + 1.1)), white);
  add(bg, currentpicture);
  shipout(name, bg);
}

void frame(int costUpto, int pathLinks) {
  links();
  for (int i = 1; i <= min(costUpto, n); ++i) best(i);
  for (int k = 0; k < pathLinks; ++k) {
    int[] a = path[n - k - 1], b = path[n - k];
    draw(P(a[0], a[1])--P(b[0], b[1]), pathPen);
  }
  weights();
  sites(costUpto);
  axes();
}

// the problem
frame(-1, 0);
ship("lattice_prob", 0, -1, 0);
erase();

// the animation: the lattice, the costs column by column, then the path
int f = 0;
for (int upto = -1; upto <= n; ++upto) {
  frame(upto, 0);
  ship("dynamicprog-" + string(f), 0, upto, 0);
  erase();
  ++f;
}
for (int k = 1; k <= n; ++k) {
  frame(n, k);
  ship("dynamicprog-" + string(f), 0, n, k);
  erase();
  ++f;
}

// the notation
unitsize(1cm);
pair s = (0, 0), up = (2.4, 1), dn = (2.4, -1);
draw(s--up, linkPen);
draw(s--dn, linkPen);
for (pair q: new pair[] {s, up, dn}) filldraw(circle(q, 0.12), white, black);
label("$(i,j)$", s, W);
label("$(i{+}1,j{+}1)$", up, E);
label("$(i{+}1,j{-}1)$", dn, E);
label("$w_{(i,j)(i+1,j+1)}$", (s + up)/2 + (-0.1, 0.1), NW, wPen);
label("$w_{(i,j)(i+1,j-1)}$", (s + dn)/2 + (-0.1, -0.1), SW, wPen);
shipout("lattice_prob_notation");
erase();
