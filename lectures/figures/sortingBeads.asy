// Title picture for sort.tex: a heap of mixed beads dealt into bowls by
// colour, the idea behind bucket and radix sort.  Positions come from a
// fixed linear congruential generator, so the picture never changes.
// Replaces sorting.png (a web photo of unknown licence).
import myutil;

unitsize(1cm);
pen[] colours = {rgb(0.85, 0.1, 0.1), rgb(1, 0.6, 0), rgb(0.95, 0.85, 0.1),
                 rgb(0.1, 0.6, 0.2), rgb(0.15, 0.35, 0.9)};
real r = 0.17;                       // bead radius

int seed = 7;
real uniform() {                     // in [0, 1)
  seed = (1103515245*seed + 12345) % 2147483648;
  return (seed # 65536) / 32768.0;
}

void bead(pair c, pen p) {
  radialshade(circle(c, r), white, c + (-0.05, 0.06), 0, p, c, r);
  draw(circle(c, r), p + linewidth(0.3));
}

// the heap: beads of random colour in a mound above the bowls
for (int k = 0; k < 220; ++k) {
  real x = 2.6*(2*uniform() - 1);
  real top = 1.5*(1 - (x/2.6)^2);    // a parabolic mound
  real y = 2.3 + top*uniform();
  bead((x, y), colours[floor(5*uniform())]);
}

// five bowls, each filled with beads of one colour
for (int b = 0; b < 5; ++b) {
  pair c = (-5 + 2.5*b, 0);
  // the bowl is the lower half of an ellipse, rim at height rimY
  real halfW = 1.05, depth = 1.0, rimY = 0.9;
  path bowl = shift(c + (0, rimY))*scale(halfW, depth)*arc((0, 0), 1, 180, 360);
  fill(bowl -- cycle, gray(0.93));
  // rows of beads from the bottom up, each as wide as the bowl allows
  // at that height, filled to just below the rim
  for (real y = rimY - depth + r + 0.03; y < rimY - 0.15; y += 1.75*r) {
    real inside = halfW*sqrt(1 - ((rimY - y)/depth)^2) - r - 0.03;
    int k = floor(inside/r) + 1;          // beads that fit side by side
    for (int m = 0; m < k; ++m) {
      real x = (k == 1) ? 0 : -inside + 2*inside*m/(k - 1);
      bead(c + (x, y), colours[b]);
    }
  }
  draw(bowl, gray(0.3) + linewidth(1));
  draw((c + (-1.05, 0.9)) -- (c + (1.05, 0.9)), gray(0.3) + linewidth(1));
  pair start = (0.45*c.x, 2.15);
  draw(start{down} .. {down}(c + (0, 1.1)), colours[b] + linewidth(0.9), Arrow(6));
}
shipout("sortingBeads");
erase();
