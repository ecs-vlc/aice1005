// Figures for search.tex from search_data.asy (written by searchData.py):
//   eightPuzzleBFS    breadth-first search tree of an 8-puzzle (replaces a
//                     scanned book figure, 8puzzle.png)
//   minimaxAlphaBeta  minimax values and an alpha-beta cut on tic-tac-toe
//                     (replaces minimax-illustration.jpg, source unknown)
//   hamiltonCircuit   the dodecahedron with a Hamilton cycle (replaces
//                     hamiltonCircuit.png, source unknown)
import myutil;
include "search_data.asy";

unitsize(1cm);

// ---- 8-puzzle --------------------------------------------------------------
real cell = 0.24;
void puzzle(pair c, string tiles, pen frame = black + linewidth(0.6)) {
  pair o = c - (1.5*cell, 1.5*cell);
  for (int k = 0; k < 9; ++k) {
    int r = k # 3, col = k % 3;
    pair p = o + (col*cell, (2 - r)*cell);
    string t = substr(tiles, k, 1);
    if (t == "0") fill(box(p, p + (cell, cell)), gray(0.3));
    else label(scale(0.55)*Label(t), p + (cell/2, cell/2));
  }
  draw(box(o, o + (3*cell, 3*cell)), frame);
}
bool onPath(int k) { for (int p: pzPath) if (p == k) return true; return false; }
{
  for (int k = 0; k < pzPos.length; ++k)
    if (pzParent[k] >= 0) {
      pair a = pzPos[pzParent[k]] - (0, 1.5*cell), b = pzPos[k] + (0, 1.5*cell);
      draw(a -- b, onPath(k) ? linewidth(2.2) : gray(0.4) + linewidth(0.5));
    }
  for (int k = 0; k < pzPos.length; ++k) {
    puzzle(pzPos[k], pzTiles[k], onPath(k) ? linewidth(1.4) : black + linewidth(0.6));
    if (pzNum[k] > 0)
      label(scale(0.55)*Label(string(pzNum[k])), pzPos[k] + (-1.5*cell, 1.5*cell),
            NW, gray(0.3));
  }
  label(scale(0.8)*Label("start"), pzPos[0] + (1.5*cell, 0), E);
  label(scale(0.8)*Label("goal"), pzPos[pzPos.length - 1] + (1.5*cell, 0), E);
  shipout("eightPuzzleBFS");
  erase();
}

// ---- tic-tac-toe minimax ------------------------------------------------------
real tc = 0.3;
void ttt(pair c, string b, pen p = black) {
  pair o = c - (1.5*tc, 1.5*tc);
  for (int k = 1; k < 3; ++k) {
    draw((o.x + k*tc, o.y) -- (o.x + k*tc, o.y + 3*tc), p);
    draw((o.x, o.y + k*tc) -- (o.x + 3*tc, o.y + k*tc), p);
  }
  for (int k = 0; k < 9; ++k) {
    string s = substr(b, k, 1);
    if (s != ".") label(scale(0.7)*Label(s == "O" ? "$\circ$" : "$\times$"),
                        o + ((k % 3 + 0.5)*tc, (2 - k # 3 + 0.5)*tc), p);
  }
}
{
  pen cut = gray(0.6);
  for (int k = 1; k < ttPos.length; ++k) {
    pair a = ttPos[ttParent[k]] - (0, 1.6*tc), b = ttPos[k] + (0, 1.6*tc);
    draw(a -- b, ttPruned[k] == 1 ? cut + dashed : black + linewidth(0.6));
  }
  for (int k = 0; k < ttPos.length; ++k) {
    ttt(ttPos[k], ttBoard[k], ttPruned[k] == 1 ? cut : black);
    if (ttPruned[k] == 1)
      label(scale(0.8)*Label("pruned"), ttPos[k] - (0, 1.6*tc), S, red);
    else
      label(scale(0.9)*Label("$" + string(ttValue[k]) + "$"),
            ttPos[k] + (1.6*tc, 0), E, red);
  }
  real xl = -1.4;
  label(scale(0.8)*Label("$\times$ to move: max"), (xl, ttPos[0].y), W);
  label(scale(0.8)*Label("$\circ$ to move: min"), (xl, -2.1), W);
  label(scale(0.8)*Label("$\times$ to move: max"), (xl, -4.2), W);
  label(scale(0.8)*Label("game over"), (xl, -6.3), W);
  shipout("minimaxAlphaBeta");
  erase();
}

// ---- dodecahedron ----------------------------------------------------------
{
  for (int[] e: dEdges) draw(dPos[e[0]] -- dPos[e[1]], gray(0.55) + linewidth(0.8));
  for (int k = 0; k < dCycle.length; ++k)
    draw(dPos[dCycle[k]] -- dPos[dCycle[(k + 1) % dCycle.length]], red + linewidth(2));
  for (pair p: dPos) filldraw(circle(p, 0.12), white, black + linewidth(0.6));
  shipout("hamiltonCircuit");
  erase();
}
