// Monte Carlo tree search, for search.tex: three iterations of select,
// expand, simulate and back-propagate on a small game tree.  The numbers
// come from mctsData.py via mcts_data.asy.  Each node shows w/n: n
// visits, w wins for the player who made the move into it.  Frames are
// the same size and opaque.
import myutil;
include "mcts_data.asy";

unitsize(1cm);
real r = 0.42;
pen pathPen = rgb(0, 0.35, 0.9) + linewidth(2.2), edgePen = gray(0.45) + linewidth(0.8),
    newFill = rgb(0.8, 1, 0.8), changed = red, ucbPen = rgb(0.6, 0, 0.6),
    noteP = rgb(0, 0.5, 0);
real C = sqrt(2);

bool on(int[] path, int v) { for (int p: path) if (p == v) return true; return false; }

// a wavy arrow from a down to b: the random game
void squiggle(pair a, pair b) {
  guide g;
  int steps = 40;
  pair d = b - a, nrm = unit(rotate(90)*d);
  for (int k = 0; k <= steps; ++k) {
    real t = k/steps;
    g = g .. (a + t*d + 0.18*sin(6*pi*t)*nrm);
  }
  draw(g, rgb(0.85, 0.4, 0) + linewidth(1.2), Arrow(7));
}

string[] title = {"start", "select: follow the largest upper confidence bound",
                  "expand: add one new move", "simulate: play a random game to the end",
                  "back-propagate: update $w/n$ along the path"};
int phaseNo(string p) {
  return p == "start" ? 0 : p == "select" ? 1 : p == "expand" ? 2 :
         p == "simulate" ? 3 : 4;
}

real xmin = mPos[0].x, xmax = mPos[0].x;
for (pair p: mPos) { xmin = min(xmin, p.x); xmax = max(xmax, p.x); }

for (int f = 0; f < fPhase.length; ++f) {
  fill(box((xmin - 3.6, -8.6), (xmax + 1.6, 1.6)), white);
  int count = fCount[f];
  int[] path = fPath[f];
  bool showPath = fPhase[f] != "start";
  // edges
  for (int v = 1; v < count; ++v) {
    pair a = mPos[mParent[v]], b = mPos[v], u = unit(b - a);
    bool p = showPath && on(path, v) && on(path, mParent[v]);
    draw((a + r*u) -- (b - r*u), p ? pathPen : edgePen,
         fPhase[f] == "backprop" && p ? BeginArrow(8) : None);
  }
  // nodes
  for (int v = 0; v < count; ++v) {
    pen fillp = (v == fNew[f] && fPhase[f] != "backprop") ? newFill : white;
    pen ring = showPath && on(path, v) ? pathPen : black + linewidth(0.7);
    filldraw(circle(mPos[v], r), fillp, ring);
    int w = fW[f][v], n = fN[f][v];
    bool upd = fPhase[f] == "backprop" && on(path, v);
    string s = v == 0 ? "$" + string(n) + "$" : "$" + string(w) + "/" + string(n) + "$";
    label(scale(0.8)*Label(s), mPos[v], upd ? changed : black);
  }
  // the upper confidence bounds that selection compared
  if (fPhase[f] == "select")
    for (int k = 0; k < path.length; ++k) {
      int u = path[k];
      for (int c = 1; c < count; ++c)
          if (mParent[c] == u && fN[f][c] > 0) {
            real ucb = fW[f][c]/fN[f][c] + C*sqrt(log(fN[f][u])/fN[f][c]);
            label(scale(0.8)*Label(format("%#.2f", ucb)), mPos[c] + (r, -r),
                  SE, on(path, c) ? ucbPen + linewidth(1) : ucbPen,
                  Fill(white));
          }
    }
  // the random game
  if (fPhase[f] == "simulate" || fPhase[f] == "backprop") {
    pair a = mPos[fNew[f]] - (0, r), b = (mPos[fNew[f]].x, -7.3);
    if (fPhase[f] == "simulate") squiggle(a, b + (0, 0.35));
    label(fWinner[f] + " wins", b, S, fWinner[f] == "A" ? rgb(0, 0.35, 0.9) : red);
  }
  // which player moves at each level
  string[] who = {"A to move", "B to move", "A to move"};
  for (int d = 0; d < 3; ++d)
    label(scale(0.75)*Label(who[d]), (xmin - 1.0, -1.9*d), W, gray(0.35));
  label(scale(0.75)*Label("end of the game"), (xmin - 1.0, -7.6), W, gray(0.35));
  label(title[phaseNo(fPhase[f])], (xmin - 3.4, 1.1), E, noteP);
  shipout("mcts-" + string(f));
  erase();
}
