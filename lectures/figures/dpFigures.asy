// Figures for dynamic_programming.tex from dp_data.asy (dpData.py):
//   lineBreakCompare   greedy and dynamic-programming line breaks of the
//                      lecture's paragraph, cost = sum of squared gaps
//   heldKarp-N         one step of the dynamic programme for the TSP:
//                      extending the best paths through 6 cities to 7
// Replaces tsp_dp.asy.
import myutil;
include "dp_data.asy";

unitsize(1cm);

// ---- greedy versus dynamic programming line breaks -------------------------
real lh = 0.42;
// the width of one monospaced character at this size, measured from the
// font, so that the gaps line up with the text
picture probe;
label(probe, scale(0.7)*Label("\texttt{0000000000}"), (0, 0));
real cw = (max(probe, true).x - min(probe, true).x)/10/cm;   // bp -> cm
void paragraph(string[] lines, int[] gaps, pair o, string title) {
  int total = 0;
  for (int k = 0; k < lines.length; ++k) {
    real y = o.y - k*lh;
    draw(box((o.x, y - lh/2), (o.x + (lineWidth + 1)*cw, y + lh/2)), gray(0.85));
    label(scale(0.7)*Label("\frenchspacing\texttt{\strut " + lines[k] + "}"), (o.x, y), E);
    if (gaps[k] > 0) {
      real x1 = o.x + (lineWidth + 1)*cw;
      fill(box((x1 - gaps[k]*cw, y - lh/2 + 0.04), (x1, y + lh/2 - 0.04)),
           rgb(1, 0.75, 0.75));
    }
    if (gaps[k] >= 0) {
      label(scale(0.7)*Label("$" + string(gaps[k]) + "^2$"),
            (o.x + (lineWidth + 1)*cw + 0.1, y), E, gray(0.3));
      total += gaps[k]^2;
    }
  }
  label(title + ": cost " + string(total), (o.x, o.y + 0.6), E);
}
paragraph(greedyLines, greedyGaps, (0, 0), "fill each line greedily");
paragraph(dpLines, dpGaps, (7.0, 0), "dynamic programming");
shipout("lineBreakCompare");
erase();

// ---- Held-Karp: extending the best paths through 6 cities to 7 -------------
pen pathPen = rgb(0, 0.35, 0.9) + linewidth(1.6), stepPen = red + linewidth(1.6) + dashed,
    bestPen = rgb(0, 0.6, 0) + linewidth(2.4);
real r = 0.13;
void cities(int highlight = -1) {
  for (int c = 0; c < city.length; ++c) {
    filldraw(circle(city[c], r), c == 6 ? rgb(1, 0.85, 0.85) : white, black);
    label(scale(0.8)*Label(string(c)), city[c] + (0.25, 0.2));
  }
}
void drawPath(int[] p, pen q) {
  for (int k = 0; k + 1 < p.length; ++k) draw(city[p[k]] -- city[p[k + 1]], q);
}
void table(int upto, bool done) {
  real x = 7.0, y = 3.8;
  label("best path ending at $j$, then $j\to6$:", (x, y), E);
  for (int k = 0; k < upto; ++k) {
    pen p = done ? (k == hkBest ? bestPen : gray(0.55)) : black;
    label("$j=" + string(k + 1) + "$: \ $" + format("%#.2f", hkLen[k]) + " + " +
          format("%#.2f", hkStep[k]) + " = " + format("%#.2f", hkLen[k] + hkStep[k]) + "$",
          (x + 0.3, y - 0.6*(k + 1)), E, p);
  }
}
for (int f = 0; f <= 6; ++f) {
  fill(box((-0.5, -0.6), (14.2, 4.6)), white);
  if (f == 0) {
    label(minipage("\small We know the best path from 0 through cities 1 to 5 "
                   + "for every last city $j$.  Add city 6:", 6.5cm), (7.0, 2.8), E);
  } else if (f <= 5) {
    int k = f - 1;
    drawPath(hkPath[k], pathPen);
    draw(city[k + 1] -- city[6], stepPen);
    table(f, false);
  } else {
    drawPath(hkPath[hkBest], bestPen);
    draw(city[hkBest + 1] -- city[6], bestPen);
    table(5, true);
  }
  cities();
  label("start", city[0] - (0, r), S, fontsize(9pt));
  label("new", city[6], SE, red + fontsize(9pt));
  shipout("heldKarp-" + string(f));
  erase();
}
