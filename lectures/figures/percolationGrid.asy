// Percolation on a 40 x 40 lattice for notes/set_algorithms.org: the same
// random opening order below the threshold and when a path first joins
// top to bottom.  Data from percolationGrid.py.
import myutil;
include "percolationGrid_data.asy";

unitsize(0.12cm);

pen blocked = gray(0.3), open = white, topPen = rgb(0.6, 0.78, 1),
    span = rgb(0.85, 0.1, 0.1);
pen[] fills = {blocked, open, topPen, span};

void panel(int[] code, pair o, string caption) {
  for (int s = 0; s < L*L; ++s) {
    int r = s # L, c = s % L;
    // outline each cell in its own colour, or hairline seams show
    pair p = o + (c, L - 1 - r);
    filldraw(box(p, p + (1, 1)), fills[code[s]], fills[code[s]] + linewidth(0.4));
  }
  draw(shift(o)*scale(L)*unitsquare);
  label(caption, o + (L/2, -2), S);
}

panel(below, (0, 0), format("%.0f\% open: no path", 100*fracBelow));
panel(at, (L + 8, 0), format("%.1f\% open: first path", 100*fracAt));

// legend
real y = -10;
void key(pen p, string text, real x) {
  filldraw(box((x, y - 1.2), (x + 2.4, y + 1.2)), p, black);
  label(text, (x + 3.2, y), E, fontsize(9pt));
}
key(blocked, "blocked", 4);
key(topPen, "joined to the top", 22);
key(span, "joined top to bottom", 54);
