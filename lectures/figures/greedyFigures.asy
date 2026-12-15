// Prim, Kruskal and Dijkstra on one weighted graph, for
// graph_algorithms.tex.  The steps come from greedyData.py (checked against
// networkx) via greedy_data.asy.  Frames are cumulative and opaque.
//   mstGraph-0,1        the graph, then its minimum spanning tree
//   primSteps-N         one tree edge per frame, from vertex 0
//   kruskalSteps-N      one edge considered per frame: accepted or rejected
//   dijkstraSteps-N     one vertex settled per frame, with its distance
// Replaces PrimGraph.mp, Prim.mp, Kruskal.mp and Dijkstra.mp.
import myutil;
include "greedy_data.asy";

unitsize(1.5cm);
real r = 0.17;
pen edgePen = gray(0.5) + linewidth(0.6), treePen = red + linewidth(2.2),
    rejectPen = gray(0.6) + linewidth(1.2) + dashed, weightPen = blue,
    noteP = rgb(0, 0.5, 0), distPen = rgb(0, 0.5, 0);

path seg(int a, int b) {
  pair p = gPos[a], q = gPos[b], u = unit(q - p);
  return (p + r*u) -- (q - r*u);
}

void background() { fill(box((-0.5, -0.9), (10.4, 5.0)), white); }

void base(bool[] hot, pen[] edgeP) {
  for (int k = 0; k < gEdges.length; ++k) {
    draw(seg(gEdges[k][0], gEdges[k][1]), edgeP[k]);
    label(scale(0.7)*Label(string(gW[k])),
          (gPos[gEdges[k][0]] + gPos[gEdges[k][1]])/2, weightPen, Fill(white));
  }
  for (int v = 0; v < gPos.length; ++v) {
    filldraw(circle(gPos[v], r), hot[v] ? rgb(1, 0.8, 0.8) : white,
             hot[v] ? red + linewidth(1.2) : black + linewidth(0.6));
    label(scale(0.75)*Label(string(v)), gPos[v]);
  }
}

pen[] plainPens() { return array(gEdges.length, edgePen); }

void note(string s) { label(s, (-0.4, -0.55), E, noteP); }

// ---- the graph and its minimum spanning tree ---------------------------------
for (int f = 0; f < 2; ++f) {
  background();
  pen[] p = plainPens();
  bool[] hot = array(gPos.length, f == 1);
  if (f == 1) for (int k: primOrder) p[k] = treePen;
  base(hot, p);
  shipout("mstGraph-" + string(f));
  erase();
}

// ---- Prim ------------------------------------------------------------------
for (int f = 0; f <= primOrder.length; ++f) {
  background();
  pen[] p = plainPens();
  bool[] hot = array(gPos.length, false);
  hot[0] = true;
  for (int j = 0; j < f; ++j) {
    int k = primOrder[j];
    p[k] = treePen;
    hot[gEdges[k][0]] = true;
    hot[gEdges[k][1]] = true;
  }
  base(hot, p);
  if (f == 0) note("start at vertex 0");
  else {
    int k = primOrder[f - 1];
    note("shortest edge leaving the tree: " + string(gEdges[k][0]) + "--" +
         string(gEdges[k][1]) + " (" + string(gW[k]) + ")");
  }
  shipout("primSteps-" + string(f));
  erase();
}

// ---- Kruskal ---------------------------------------------------------------
for (int f = 0; f <= kruskalEdge.length; ++f) {
  background();
  pen[] p = plainPens();
  bool[] hot = array(gPos.length, false);
  for (int j = 0; j < f; ++j) {
    int k = kruskalEdge[j];
    if (kruskalOk[j] == 1) {
      p[k] = treePen;
      hot[gEdges[k][0]] = true;
      hot[gEdges[k][1]] = true;
    } else p[k] = rejectPen;
  }
  base(hot, p);
  if (f == 0) note("consider the edges from the shortest up");
  else {
    int k = kruskalEdge[f - 1];
    string e = string(gEdges[k][0]) + "--" + string(gEdges[k][1]) +
               " (" + string(gW[k]) + ")";
    note(kruskalOk[f - 1] == 1 ? e + " joins two subtrees: accept"
                               : e + " would close a cycle: reject");
  }
  shipout("kruskalSteps-" + string(f));
  erase();
}

// ---- Dijkstra --------------------------------------------------------------
for (int f = 1; f <= dijOrder.length; ++f) {
  background();
  pen[] p = plainPens();
  bool[] hot = array(gPos.length, false);
  for (int j = 0; j < f; ++j) hot[dijOrder[j]] = true;
  for (int j = 0; j < f - 1; ++j) p[dijEdge[j]] = treePen;
  base(hot, p);
  for (int j = 0; j < f; ++j) {
    int v = dijOrder[j];
    label(scale(0.8)*Label("$" + string(dist[v]) + "$"), gPos[v] + (0, r),
          N, distPen, Fill(white));
  }
  int v = dijOrder[f - 1];
  note(f == 1 ? "source 0: distance 0"
              : "nearest unsettled vertex: " + string(v) + " at distance " +
                string(dist[v]));
  shipout("dijkstraSteps-" + string(f - 1));
  erase();
}
