// The figures of traversal.tex, drawn from traversal_data.asy, which
// traversalData.py writes by running the slides' pseudo-code step by step.
//   graphBfs-N, graphDfs-N   the code, the graph, the queue or call stack
//   traversalTrees-N         BFS and DFS trees growing side by side
//   articulation             entry and low values, cut vertices
//   edgeTypes                tree, back, forward and cross edges
//   compilationDAG, topologicalSort-N, scc
// Replaces graphBfs.asy, graphDfs.asy, graphTraversal.asy, topologicalSort.asy,
// directedDfs.asy and the figures without a source.
import myutil;
include "traversal_data.asy";

unitsize(1cm);
real r = 0.28;
pen undiscovered = white, discovered = rgb(1, 0.9, 0.45),
    processed = rgb(0.78, 0.86, 1), treePen = rgb(0, 0.3, 0.85) + linewidth(2),
    backPen = red + linewidth(1.2) + dashed, edgePen = gray(0.55) + linewidth(0.7),
    lookPen = rgb(0, 0.65, 0) + linewidth(2.5), codeHl = rgb(0.85, 0.92, 1),
    noteP = rgb(0, 0.5, 0);

pen fillOf(string s, int v) {
  string c = substr(s, v, 1);
  return c == "u" ? undiscovered : c == "d" ? discovered : processed;
}

path seg(pair a, pair b, real ra = r, real rb = r) {
  pair u = unit(b - a);
  return (a + ra*u) -- (b - rb*u);
}

void node(pair p, string lab, pen f, pen ring = black + linewidth(0.6)) {
  filldraw(circle(p, r), f, ring);
  label(scale(0.85)*Label(lab), p);
}

// a code listing at (x, top), with lines lo..hi highlighted
void code(string[] lines, real x, real top, int lo, int hi, real dy = 0.52) {
  for (int i = 0; i < lines.length; ++i) {
    real y = top - i*dy;
    if (i >= lo && i <= hi)
      fill(box((x - 0.1, y - dy/2), (x + 9.4, y + dy/2)), codeHl);
    label(scale(0.78)*Label("\texttt{" + lines[i] + "}"), (x, y), E);
  }
}

string q = "\"";
string[] bfsCode = {
  "bfs(graph, start) \{",
  "\ \ state[start] $\leftarrow$ " + q + "discovered" + q,
  "\ \ q.enqueue(start)",
  "\ \ while (!q.isEmpty() and !finished) \{",
  "\ \ \ \ node $\leftarrow$ q.dequeue()",
  "\ \ \ \ processVertexEarly(node)",
  "\ \ \ \ state[node] $\leftarrow$ " + q + "processed" + q,
  "\ \ \ \ foreach nb $\in$ Neighbourhood(node) \{",
  "\ \ \ \ \ \ if (state[nb] $\neq$ " + q + "processed" + q + ")",
  "\ \ \ \ \ \ \ \ processEdge(node, nb)",
  "\ \ \ \ \ \ if (state[nb] = " + q + "undiscovered" + q + ") \{",
  "\ \ \ \ \ \ \ \ state[nb] $\leftarrow$ " + q + "discovered" + q,
  "\ \ \ \ \ \ \ \ parent[nb] $\leftarrow$ node",
  "\ \ \ \ \ \ \ \ q.enqueue(nb)",
  "\ \ \ \ \ \ \}",
  "\ \ \ \ \}",
  "\ \ \ \ processVertexLate(node)",
  "\ \ \}",
  "\}"};

string[] dfsCode = {
  "dfs(graph, node) \{",
  "\ \ state[node] $\leftarrow$ " + q + "discovered" + q,
  "\ \ time $\leftarrow$ time + 1;\ \ entry[node] $\leftarrow$ time",
  "\ \ processVertexEarly(node)",
  "\ \ foreach nb $\in$ Neighbourhood(node) \{",
  "\ \ \ \ if (state[nb] = " + q + "undiscovered" + q + ") \{",
  "\ \ \ \ \ \ parent[nb] $\leftarrow$ node",
  "\ \ \ \ \ \ processEdge(node, nb)\ \ \ \ \ \ // tree edge",
  "\ \ \ \ \ \ dfs(graph, nb)",
  "\ \ \ \ \} else if (state[nb] = " + q + "discovered" + q,
  "\ \ \ \ \ \ \ \ \ \ \ \ \ \ \ and nb $\neq$ parent[node])",
  "\ \ \ \ \ \ processEdge(node, nb)\ \ \ \ \ \ // back edge",
  "\ \ \ \ if (finished) return",
  "\ \ \}",
  "\ \ processVertexLate(node)",
  "\ \ state[node] $\leftarrow$ " + q + "processed" + q,
  "\ \ time $\leftarrow$ time + 1;\ \ exit[node] $\leftarrow$ time",
  "\}"};

pair gShift = (11.2, 3.2);
pair at(int v) { return gPos[v] + gShift; }

void drawSearchGraph(string state, int[] parent, int cur, int nb,
                     int[][] back = new int[][]) {
  for (int[] e: gEdges) draw(seg(at(e[0]), at(e[1])), edgePen);
  for (int v = 0; v < parent.length; ++v)
    if (parent[v] >= 0) draw(seg(at(parent[v]), at(v)), treePen);
  for (int[] b: back) draw(seg(at(b[0]), at(b[1])), backPen);
  if (cur >= 0 && nb >= 0) draw(seg(at(cur), at(nb)), lookPen);
  for (int v = 0; v < gPos.length; ++v) {
    pen ring = v == cur ? red + linewidth(2) : v == nb ? rgb(0, 0.65, 0) + linewidth(2)
                                                       : black + linewidth(0.6);
    node(at(v), string(v), fillOf(state, v), ring);
  }
}

void key(real x, real y) {
  real[] dx = {0, 2.4, 4.6};
  pen[] f = {undiscovered, discovered, processed};
  string[] t = {"undiscovered", "discovered", "processed"};
  for (int k = 0; k < 3; ++k) {
    filldraw(circle((x + dx[k], y), 0.15), f[k], black + linewidth(0.5));
    label(scale(0.7)*Label(t[k]), (x + dx[k] + 0.2, y), E);
  }
}

void boxes(int[] v, real x, real y, string title) {
  label(scale(0.8)*Label(title), (x, y), W);
  for (int k = 0; k < 8; ++k) {
    draw(box((x + 0.1 + 0.55*k, y - 0.25), (x + 0.65 + 0.55*k, y + 0.25)));
    if (k < v.length) label(scale(0.8)*Label(string(v[k])), (x + 0.375 + 0.55*k, y));
  }
}

void background() { fill(box((-0.3, -1.7), (19.3, 9.9)), white); }

// -------- BFS ---------------------------------------------------------------
for (int f = 0; f < bfsLo.length; ++f) {
  background();
  code(bfsCode, 0, 9.4, bfsLo[f], bfsHi[f]);
  drawSearchGraph(bfsState[f], bfsParent[f], bfsCur[f], bfsNb[f]);
  boxes(bfsQ[f], 13.0, 1.6, "queue");
  label(scale(0.7)*Label("front"), (13.375, 1.2), S, gray(0.4));
  label(bfsNote[f], (11.0, 9.3), E, noteP);
  key(11.0, 0.3);
  shipout("graphBfs-" + string(f));
  erase();
}

// -------- DFS ---------------------------------------------------------------
for (int f = 0; f < dfsLo.length; ++f) {
  background();
  code(dfsCode, 0, 9.4, dfsLo[f], dfsHi[f]);
  drawSearchGraph(dfsState[f], dfsParent[f], dfsCur[f], dfsNb[f], dfsBack[f]);
  for (int v = 0; v < gPos.length; ++v)
    if (dfsEntry[f][v] > 0)
      label(scale(0.7)*Label(string(dfsEntry[f][v]) + "/" +
                             (dfsExit[f][v] > 0 ? string(dfsExit[f][v]) : "")),
            at(v) + (0, r), N, gray(0.3));
  boxes(dfsQ[f], 13.0, 1.6, "call stack");
  label(scale(0.7)*Label("bottom"), (13.375, 1.2), S, gray(0.4));
  label(dfsNote[f], (11.0, 9.3), E, noteP);
  label(scale(0.7)*Label("entry/exit times"), (11.0, 8.6), E, gray(0.3));
  key(11.0, 0.3);
  shipout("graphDfs-" + string(f));
  erase();
}

// -------- BFS and DFS trees, side by side ----------------------------------
int[] discoveredOrder(int[][] parents) {
  int[] order;
  bool[] seen = array(gPos.length, false);
  for (int[] p: parents)
    for (int v = 0; v < p.length; ++v)
      if (p[v] >= 0 && !seen[v]) { seen[v] = true; order.push(v); }
  return order;
}
int[] bOrder = discoveredOrder(bfsParent), dOrder = discoveredOrder(dfsParent);
int[] bPar = bfsParent[bfsParent.length - 1], dPar = dfsParent[dfsParent.length - 1];
for (int k = 0; k <= bOrder.length; ++k) {
  fill(box((-0.6, -1.0), (15.0, 5.4)), white);
  for (int side = 0; side < 2; ++side) {
    pair s = (side*8.0, 0);
    int[] order = side == 0 ? bOrder : dOrder;
    int[] par = side == 0 ? bPar : dPar;
    for (int[] e: gEdges) draw(shift(s)*seg(gPos[e[0]], gPos[e[1]]), edgePen);
    bool[] in = array(gPos.length, false);
    in[0] = true;
    for (int j = 0; j < k; ++j) {
      int v = order[j];
      in[v] = true;
      draw(shift(s)*seg(gPos[par[v]], gPos[v]), treePen);
    }
    for (int v = 0; v < gPos.length; ++v)
      node(gPos[v] + s, string(v), in[v] ? processed : white);
    label(side == 0 ? "breadth first: nearest first" : "depth first: as deep as possible",
          s + (3.2, -0.6));
  }
  shipout("traversalTrees-" + string(k));
  erase();
}

// -------- articulation vertices --------------------------------------------
{
  for (int[] e: aTree) draw(seg(aPos[e[0]], aPos[e[1]]), treePen);
  for (int[] e: aBack) {
    pair a = aPos[e[0]], b = aPos[e[1]];
    draw(seg(a, b), backPen);
  }
  for (int v = 0; v < aPos.length; ++v) {
    bool c = false;
    for (int x: aCut) if (x == v) c = true;
    node(aPos[v], string(v), c ? rgb(1, 0.6, 0.6) : white,
         c ? red + linewidth(1.5) : black + linewidth(0.6));
    label(scale(0.75)*Label("$" + string(aEntry[v]) + "\,/\," + string(aLow[v]) + "$"),
          aPos[v] + (0, r), N, gray(0.25));
  }
  label(scale(0.8)*Label("entry\,/\,low; tree edges solid, back edges dashed, cut vertices red"),
        (4.2, -0.4), S);
  shipout("articulation");
  erase();
}

// -------- edge types in a directed DFS -------------------------------------
{
  pen[] kp = {treePen, backPen, rgb(0, 0.6, 0) + linewidth(1.2),
              gray(0.4) + linewidth(1.2) + dotted};
  string[] kn = {"tree", "back", "forward", "cross"};
  for (int k = 0; k < dEdges.length; ++k) {
    pair a = dPos[dEdges[k][0]], b = dPos[dEdges[k][1]];
    real bend = (dKind[k] == 2) ? 0.9 : 0;          // forward edge curves round
    path p = a .. (a + b)/2 + bend*(rotate(90)*unit(b - a)) .. b;
    real t0 = intersect(p, circle(a, r))[0], t1 = intersect(p, circle(b, r))[0];
    draw(subpath(p, t0, t1), kp[dKind[k]], Arrow(7));
  }
  for (int v = 0; v < dPos.length; ++v) {
    node(dPos[v], string(v), processed);
    label(scale(0.75)*Label(string(dEntry[v]) + "/" + string(dExit[v])),
          dPos[v] + (0, r), N, gray(0.3));
  }
  for (int k = 0; k < 4; ++k) {
    draw((8.0, 3.2 - 0.7*k) -- (9.0, 3.2 - 0.7*k), kp[k], Arrow(6));
    label(kn[k], (9.1, 3.2 - 0.7*k), E);
  }
  shipout("edgeTypes");
  erase();
}

// -------- the build DAG and its topological sort ----------------------------
path tbox(pair c) { return box(c - (0.68, 0.24), c + (0.68, 0.24)); }
void dag(string state, int cur) {
  for (int[] e: tEdges) {
    pair a = tPos[e[0]], b = tPos[e[1]];
    path p = a -- b;
    real t0 = intersect(p, tbox(a))[0], t1 = intersect(p, tbox(b))[0];
    draw(subpath(p, t0, t1), gray(0.4) + linewidth(0.7), Arrow(5));
  }
  for (int v = 0; v < tNames.length; ++v) {
    filldraw(tbox(tPos[v]), state == "" ? white : fillOf(state, v),
             v == cur ? red + linewidth(1.8) : black + linewidth(0.6));
    label(scale(0.62)*Label("\texttt{" + tNames[v] + "}"), tPos[v]);
  }
}
dag("", -1);
shipout("compilationDAG");
erase();

void stackCol(int[] fin, real x, real top) {
  label(scale(0.8)*Label("finished"), (x + 0.75, top + 0.3), N);
  for (int k = 0; k < 14; ++k) {
    real y = top - 0.36*k;
    draw(box((x, y - 0.18), (x + 1.5, y + 0.18)), gray(0.6));
  }
  for (int k = 0; k < fin.length; ++k)
    label(scale(0.6)*Label("\texttt{" + tNames[fin[k]] + "}"), (x + 0.75, top - 0.36*k));
}
for (int f = 0; f < tCur.length; ++f) {
  fill(box((-1.0, -1.9), (14.6, 4.2)), white);
  dag(tState[f], tCur[f]);
  stackCol(tFin[f], 12.8, 3.4);
  label(tNote[f], (-0.8, -0.9), E, noteP);
  shipout("topologicalSort-" + string(f));
  erase();
}
{
  // the answer: the finishing order reversed
  fill(box((-1.0, -1.9), (14.6, 4.2)), white);
  int[] fin = tFin[tFin.length - 1];
  dag(tState[tState.length - 1], -1);
  stackCol(fin, 12.8, 3.4);
  string s = "";
  for (int k = fin.length - 1; k >= 0; --k)
    s += "\texttt{" + tNames[fin[k]] + "}" + (k > 0 ? ", " : "");
  label(minipage("\small topological order, last finished first: " + s, 12.5cm),
        (-0.8, -1.0), E, noteP);
  shipout("topologicalSort-" + string(tCur.length));
  erase();
}

// -------- strongly connected components -------------------------------------
{
  pen[] cp = {rgb(1, 0.85, 0.5), rgb(0.7, 0.9, 0.7), rgb(0.78, 0.86, 1),
              rgb(1, 0.75, 0.75)};
  for (int[] e: sEdges) {
    pair a = sPos[e[0]], b = sPos[e[1]];
    draw(seg(a, b), gray(0.35) + linewidth(0.8), Arrow(6));
  }
  for (int v = 0; v < sPos.length; ++v) node(sPos[v], string(v), cp[sComp[v]]);
  shipout("scc");
  erase();
}
