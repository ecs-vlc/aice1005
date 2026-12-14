// The graph figures of graphs.tex.  Graphs, and the answers the figures
// claim (spanning tree, vertex cover, colourings, Hamilton cycle, clique),
// come from graphsData.py via graphs_data.asy.  Replaces the MetaPost and
// xfig figures and the images without a source.
settings.tex = "pdflatex";        // so graphic() can include the PNG
import myutil;
include "graphs_data.asy";

unitsize(1cm);
real nodeR = 0.26;
pen edgePen = gray(0.35) + linewidth(0.7), hiPen = red + linewidth(2),
    weightPen = blue, nodeLine = black + linewidth(0.6);
pen[] palette = {rgb(0.95, 0.25, 0.25), rgb(0.25, 0.55, 1), rgb(1, 0.85, 0.2),
                 rgb(0.3, 0.8, 0.35), rgb(0.85, 0.5, 1)};

void node(pair p, string lab = "", pen f = white, real r = nodeR) {
  filldraw(circle(p, r), f, nodeLine);
  if (lab != "") label(scale(0.8)*Label(lab), p);
}

// an edge from a to b, trimmed to the node circles; bend > 0 curves it to
// the left; w is an optional weight label
path edgePath(pair a, pair b, real bend = 0) {
  pair m = (a + b)/2 + bend*(rotate(90)*unit(b - a));
  path p = a .. m .. b;
  real t0 = intersect(p, circle(a, nodeR))[0];
  real t1 = intersect(p, circle(b, nodeR))[0];
  return subpath(p, t0, t1);
}
void edge(pair a, pair b, pen p = edgePen, real bend = 0, bool arrow = false,
          string w = "", pen wp = weightPen) {
  path e = edgePath(a, b, bend);
  if (arrow) draw(e, p, Arrow(6)); else draw(e, p);
  if (w != "")
    label(scale(0.75)*Label(w), point(e, length(e)/2), wp, Fill(white));
}

bool member(int[] s, int x) { for (int v: s) if (v == x) return true; return false; }

// multi-edges between the same pair get alternating bends
real[] bends(int[][] e, real step = 0.45) {
  real[] b;
  for (int k = 0; k < e.length; ++k) {
    int before = 0, total = 0;
    for (int m = 0; m < e.length; ++m)
      if ((e[m][0] == e[k][0] && e[m][1] == e[k][1]) ||
          (e[m][0] == e[k][1] && e[m][1] == e[k][0])) {
        if (m < k) ++before;
        ++total;
      }
    b.push((before - (total - 1)/2)*step);
  }
  return b;
}

void plain(pair[] pos, int[][] e, bool labels = true, bool arrows = false,
           pen[] fills = new pen[]) {
  real[] b = bends(e);
  for (int k = 0; k < e.length; ++k)
    edge(pos[e[k][0]], pos[e[k][1]], bend = b[k], arrow = arrows);
  for (int i = 0; i < pos.length; ++i)
    node(pos[i], labels ? string(i + 1) : "", i < fills.length ? fills[i] : white);
}

// -------- definitions ------------------------------------------------------
plain(posSmall, edgesSmall);
shipout("undirectedGraph"); erase();
plain(posSmall, arcsSmall, arrows = true);
shipout("directedGraph"); erase();

{
  pen[] f;
  for (int c: compDis) f.push(c == 0 ? rgb(0.85, 0.92, 1) : rgb(1, 0.9, 0.75));
  plain(posDis, edgesDis, fills = f);
  shipout("disconnectedGraph"); erase();
}

plain(posTree, edgesTree);
shipout("treeGraph"); erase();

plain(posMulti, edgesMulti);
shipout("multigraph"); erase();

for (int k = 0; k < edgesSmall.length; ++k)
  edge(posSmall[edgesSmall[k][0]], posSmall[edgesSmall[k][1]],
       w = string(weightsSmall[k]));
for (int i = 0; i < posSmall.length; ++i) node(posSmall[i], string(i + 1));
shipout("weightedGraph"); erase();

// -------- adjacency matrix and adjacency list -----------------------------
void representation(int[][] e, bool directed, string name) {
  int n = posSmall.length;
  plain(posSmall, e, arrows = directed);
  int[][] adj = new int[n][];
  for (int[] p: e) {
    adj[p[0]].push(p[1]);
    if (!directed) adj[p[1]].push(p[0]);
  }
  for (int i = 0; i < n; ++i) adj[i] = sort(adj[i]);
  // matrix
  real mx = 6.2, my = 3.4, c = 0.42;
  for (int i = 0; i < n; ++i) {
    label(scale(0.7)*Label(string(i + 1)), (mx + (i + 0.5)*c, my + 0.25), gray(0.4));
    label(scale(0.7)*Label(string(i + 1)), (mx - 0.25, my - (i + 0.5)*c), gray(0.4));
    for (int j = 0; j < n; ++j) {
      bool one = member(adj[i], j);
      label(scale(0.75)*Label(one ? "1" : "0"), (mx + (j + 0.5)*c, my - (i + 0.5)*c),
            one ? red : gray(0.55));
    }
  }
  draw(box((mx, my - n*c), (mx + n*c, my)));
  label(scale(0.7)*Label(directed ? "to" : ""), (mx + n*c/2, my + 0.6), gray(0.4));
  if (directed) label(scale(0.7)*Label("from"), (mx - 0.6, my - n*c/2), W, gray(0.4));
  // lists
  real lx = 10.4, w = 0.42;
  for (int i = 0; i < n; ++i) {
    real y = my - (i + 0.5)*c;
    label(scale(0.7)*Label(string(i + 1)), (lx - 0.2, y), W, gray(0.4));
    real x = lx;
    for (int v: adj[i]) {
      draw(box((x, y - 0.17), (x + w, y + 0.17)));
      label(scale(0.7)*Label(string(v + 1)), (x + w/2, y));
      x += w + 0.25;
      if (v != adj[i][adj[i].length - 1])
        draw((x - 0.25, y) -- (x, y), Arrow(3));
    }
  }
  label("graph", (2.3, -0.6));
  label("adjacency matrix", (mx + n*c/2, -0.6));
  label("adjacency list", (lx + 1.2, -0.6));
  shipout(name); erase();
}
representation(edgesSmall, false, "adjUndirected");
representation(arcsSmall, true, "adjDigraph");

// -------- Koenigsberg ------------------------------------------------------
// the bridges image is 360 x 288 pixels; land masses and the seven bridges
// in its pixel coordinates (y measured down), found from the red marks
pair px(real x, real y) { return (x, 288 - y)/30; }
pair[] land = {px(185, 80), px(185, 148), px(140, 222), px(318, 175)};
int[][] kbEdge = {{0, 1}, {0, 1}, {1, 2}, {1, 2}, {0, 3}, {1, 3}, {2, 3}};
pair[] bridge = {px(144, 120), px(193, 123), px(111, 176), px(154, 175),
                 px(258, 123), px(250, 151), px(266, 230)};
{
  label(graphic("Konigsberg_bridge.png", "width=12cm"), (0, 0), NE);
  layer();                            // draw the graph above the picture
  for (int k = 0; k < 7; ++k)
    draw(land[kbEdge[k][0]] ..tension 2 .. bridge[k] ..tension 2 .. land[kbEdge[k][1]], hiPen);
  for (int i = 0; i < 4; ++i) node(land[i], "", red, 0.3);
  shipout("kbOverlay"); erase();
}
{
  // the multigraph alone, same size as the pictures, with the degrees
  fill(box((-1, -0.4), (13.5, 9.8)), white);
  pair[] p = {(5.5, 8.0), (4.5, 4.8), (5.5, 1.6), (9.5, 4.8)};
  string[] name = {"north bank", "island", "south bank", "east"};
  pair[] where = {N, W, S, E};
  real[] b = {0.8, -0.8, 0.8, -0.8, 0, 0, 0};
  for (int k = 0; k < 7; ++k)
    edge(p[edgesKb[k][0]], p[edgesKb[k][1]], hiPen, b[k]);
  for (int i = 0; i < 4; ++i) {
    node(p[i], "", red, 0.3);
    label(name[i] + ": " + string(degKb[i]) + " bridges", p[i], 4*where[i]);
  }
  label("odd number of bridges at all four: no tour", (6, 0.4));
  shipout("kbGraph"); erase();
}

// -------- Christmas cards and colouring ------------------------------------
void friends(bool names, bool coloured) {
  pen[] f;
  for (int c: colFriends) f.push(coloured ? palette[c] : white);
  for (int[] e: edgesFriends) edge(posFriends[e[0]], posFriends[e[1]]);
  for (int i = 0; i < posFriends.length; ++i) {
    real r = names ? 0.42 : nodeR + 0.06;
    filldraw(circle(posFriends[i], r), f[i], nodeLine);
    if (names) label(scale(0.7)*Label(namesFriends[i]), posFriends[i]);
  }
}
friends(true, false);  shipout("friendsNames"); erase();
friends(true, true);   shipout("friendsColoured"); erase();
friends(false, false); shipout("noncolourGraph"); erase();
friends(false, true);  shipout("colourGraph"); erase();

// -------- frequency assignment ---------------------------------------------
{
  for (int i = 0; i < posFreq.length; ++i)
    fill(circle(posFreq[i], reachFreq/2), palette[colFreq[i]] + opacity(0.12));
  for (int[] e: edgesFreq) edge(posFreq[e[0]], posFreq[e[1]]);
  for (int i = 0; i < posFreq.length; ++i) {
    node(posFreq[i], "", palette[colFreq[i]]);
    draw(posFreq[i] + (0, nodeR) -- posFreq[i] + (0, nodeR + 0.25), black);
    draw(posFreq[i] + (-0.12, nodeR + 0.38) -- posFreq[i] + (0, nodeR + 0.25)
         -- posFreq[i] + (0.12, nodeR + 0.38), black);
  }
  for (int c = 0; c < coloursFreq; ++c) {
    pair at = (10.2, 4.6 - 0.6*c);
    filldraw(circle(at, 0.18), palette[c], nodeLine);
    label("frequency " + string(c + 1), at + (0.3, 0), E);
  }
  label("joined: close enough to interfere", (10.0, 4.6 - 0.6*coloursFreq - 0.2), E,
        fontsize(9pt));
  shipout("frequencyAssignment"); erase();
}

// -------- two-frame figures: problem, then answer --------------------------
void hamilton(bool answer) {
  for (int[] e: edgesHam) edge(posHam[e[0]], posHam[e[1]]);
  if (answer)
    for (int k = 0; k < cycleHam.length; ++k)
      edge(posHam[cycleHam[k]], posHam[cycleHam[(k + 1) % cycleHam.length]], hiPen);
  for (int i = 0; i < posHam.length; ++i) node(posHam[i]);
}
hamilton(false); shipout("hamiltoncycle-0"); erase();
hamilton(true);  shipout("hamiltoncycle-1"); erase();

void mstFigure(bool answer) {
  for (int k = 0; k < edgesMst.length; ++k)
    edge(posMst[edgesMst[k][0]], posMst[edgesMst[k][1]],
         answer && inMst[k] == 1 ? hiPen : edgePen, w = string(weightsMst[k]));
  for (int i = 0; i < posMst.length; ++i) node(posMst[i]);
}
mstFigure(false); shipout("PrimGraph-0"); erase();
mstFigure(true);  shipout("PrimGraph-1"); erase();

void coverFigure(bool answer) {
  for (int[] e: edgesCover) edge(posCover[e[0]], posCover[e[1]], edgePen + linewidth(2.5));
  for (int i = 0; i < posCover.length; ++i)
    node(posCover[i], "", answer && member(coverSet, i) ? red : white);
}
coverFigure(false); shipout("VertexCover-0"); erase();
coverFigure(true);  shipout("VertexCover-1"); erase();

// -------- isomorphism -------------------------------------------------------
{
  plain(posIsoA, edgesIsoA, labels = false);
  picture b;
  unitsize(b, 1cm);
  for (int[] e: edgesIsoB) {
    path q = edgePath(posIsoB[e[0]], posIsoB[e[1]]);
    draw(b, q, edgePen);
  }
  for (pair p: posIsoB) filldraw(b, circle(p, nodeR), white, nodeLine);
  add(shift(5.2, 0)*b);
  shipout("isomorphism"); erase();
}

// -------- maximum clique ----------------------------------------------------
{
  for (int[] e: edgesClique) {
    bool inside = member(cliqueSet, e[0]) && member(cliqueSet, e[1]);
    edge(posClique[e[0]], posClique[e[1]], inside ? hiPen : edgePen);
  }
  for (int i = 0; i < posClique.length; ++i)
    node(posClique[i], "", member(cliqueSet, i) ? red : white);
  shipout("maxclique"); erase();
}
