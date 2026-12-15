// Figures for optimisation.tex from optData.py (opt_data.asy); they replace
// greedy_tsp.asy and simulated_annealing.asy (which used unseeded random
// numbers) and twopeaks.fig.
//   greedy_tsp-N            a nearest-neighbour tour, one edge per frame
//   simulated_annealing-N   Metropolis steps: a proposal, then the move
//   twopeaks                hill climbing stuck on the lower peak (3-D)
// Animation frames are drawn from scratch on the same opaque box.
import myutil;
import graph3;
include "opt_data.asy";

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

// ---- nearest-neighbour TSP ---------------------------------------------------
real U = 2.2cm;
unitsize(U);
f = 0;
pair tlo = (-0.08, -0.45), thi = (1.08, 2.08);
for (int k = 0; k <= tspTour.length; ++k) {
  for (int e = 0; e < k; ++e)
    draw(tspCity[tspTour[e]]--tspCity[tspTour[(e + 1) % tspTour.length]],
         red + linewidth(1.5));
  for (pair c: tspCity) dot(c, linewidth(5));
  dot(tspCity[tspTour[0]], blue + linewidth(7));
  if (k == tspTour.length)
    label(minipage("\centering\small greedy: " + format("%#.2f", tspGreedy) +
                   "\\ shortest: " + format("%#.2f", tspBest), 2.4cm), (0.5, -0.25));
  shipFrame("greedy_tsp", tlo, thi, U);
}

// ---- simulated annealing on a 1-D landscape ------------------------------------
real E(real x) {
  real[] C = {1, 0.3, 0.2, 0.5, 0.2, 0.3, 0.4};
  real[] y = {0, 0.1, 0.2, -0.2, 0.6, 0.8, -0.7};
  real[] a = {1, 5, 6, 12, 9, 7, 8};
  real res = 0;
  for (int i = 0; i < C.length; ++i) {
    real z = a[i]*(x - y[i]);
    res += -C[i]*exp(-z*z);
  }
  return -log(1 - res);
}
real V = 6cm;
unitsize(V);
path land;
for (int i = 0; i <= 400; ++i) { real x = -1 + i/200; land = land--(x, E(x)); }
pair slo = (-1.05, -1.0), shi = (1.05, 0.12);
f = 0;
pen ball = red + linewidth(10);
for (int t = 0; t < saX.length; ++t) {
  real x = saX[t], nx = saNew[t];
  string temp = "$T = " + format("%#.2f", saT[t]) + "$";
  // the proposal
  draw(land, linewidth(1.2));
  draw((x, E(x)), ball);
  draw((x, E(x))--(nx, E(nx)), red, Arrow(7));
  label("?", (nx, E(nx)), N, red);
  label(temp, (0.95, 0.05), W);
  shipFrame("simulated_annealing", slo, shi, V);
  // the move (or not)
  real at = saAccept[t] ? nx : x;
  draw(land, linewidth(1.2));
  draw((at, E(at)), ball);
  label(temp, (0.95, 0.05), W);
  shipFrame("simulated_annealing", slo, shi, V);
}

// ---- two peaks ------------------------------------------------------------------
settings.render = 0;
settings.prc = false;
size(11cm, 0);
currentprojection = orthographic((0.6, -7, 2.6));
real height(pair p) {
  real s = 0;
  for (real[] q: peak) s += q[2]*exp(-((p.x - q[0])^2 + (p.y - q[1])^2)/(2*q[3]^2));
  return s;
}
surface land3 = surface(new triple(pair p) { return (p.x, p.y, height(p)); },
                        (-3, -3), (3, 3), 34, 34);
draw(land3, surfacepen = material(rgb(0.75, 0.9, 0.85), emissivepen = gray(0.35)),
     meshpen = rgb(0, 0.5, 0.45) + linewidth(0.3));
path3 c;
for (triple p: climb) c = c--(p + (0, 0, 0.03));
draw(c, red + linewidth(2), Arrow3(size = 8));
shipout("twopeaks");
erase();
