// Figures for numerics.tex from numericsData.py (numerics_data.asy):
//   convergence-N  log10 of the error of bisection and Newton-Raphson for
//                  sqrt(2), iteration by iteration
//   logTaylor      log10 of the error of the series for log 2
// Replace figures of the same names that had no source.
import myutil;
include "numerics_data.asy";

pen bisPen = blue, nrPen = heavygreen, floorPen = gray(0.5) + dashed;
real ux = 0.42cm, uy = 0.3cm;
unitsize(ux, uy);
int f = 0;
void shipFrame() {
  picture bg;
  unitsize(bg, ux, uy);
  fill(bg, box((-3.2, -19), (27.5, 2.2)), white);
  add(bg, currentpicture);
  shipout("convergence-" + string(f), bg);
  ++f;
  erase();
  unitsize(ux, uy);
}

void axes() {
  draw((0, 0)--(26.5, 0), Arrow(6));
  draw((0, 0)--(0, -17.5), Arrow(6));
  for (int i = 0; i <= 25; i += 5) {
    draw((i, 0)--(i, 0.3));
    label(scale(0.8)*Label(string(i)), (i, 0.3), N);
  }
  label("iteration $i$", (13, 1.6), N);
  for (int k = 0; k >= -16; k -= 4) {
    draw((0, k)--(-0.3, k));
    label(scale(0.8)*Label("$10^{" + string(k) + "}$"), (-0.3, k), W);
  }
  label(rotate(90)*Label("error $|x^{(i)} - \sqrt{2}|$"), (-2.7, -8.5));
}

for (int frame = 0; frame < 4; ++frame) {
  axes();
  if (frame >= 1) {
    for (int i = 0; i < bisErr.length; ++i) dot((i, bisErr[i]), bisPen + linewidth(4));
    label("bisection", (14, -1.6), bisPen);
  }
  if (frame >= 2) {
    for (int i = 0; i < nrErr.length; ++i) dot((i, nrErr[i]), nrPen + linewidth(5));
    label("Newton--Raphson", (5, -8.5), E, nrPen);
  }
  if (frame >= 3) {
    draw((0, floorErr)--(26, floorErr), floorPen);
    label(scale(0.8)*Label("rounding error of a double"), (26, floorErr), NW, gray(0.4));
    draw((0, -0.3)--(25, -0.3 - 25*log10(2)), bisPen + dotted);
    label(scale(0.8)*Label("error halves each step"), (19, -9.6), bisPen);
    label(scale(0.8)*Label("correct digits double each step"), (5.2, -14.6), E, nrPen);
  }
  shipFrame();
}

// ---- the slowly converging series for log 2 ---------------------------------------
real vx = 0.025cm, vy = 1cm;
unitsize(vx, vy);
draw((0, 0)--(530, 0), Arrow(6));
draw((0, 0)--(0, -3.4), Arrow(6));
for (int n = 0; n <= 500; n += 100) {
  draw((n, 0)--(n, 0.08));
  label(scale(0.8)*Label(string(n)), (n, 0.08), N);
}
label("number of terms, $n$", (265, 0.5), N);
for (int k = -1; k >= -3; --k) {
  draw((0, k)--(-6, k));
  label(scale(0.8)*Label("$10^{" + string(k) + "}$"), (-6, k), W);
}
guide g;
for (int n = 1; n <= logErr.length; ++n) g = g--(n, logErr[n - 1]);
draw(g, blue + linewidth(1));
label("$\displaystyle S_n = \sum_{i=1}^n \frac{(-1)^{i+1}}{i}$", (380, -1.0));
label(rotate(90)*Label("error $|S_n - \log 2|$"), (-55, -1.7));
shipout("logTaylor");
