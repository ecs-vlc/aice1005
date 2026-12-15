// The lecture's applications of graph search, each a few lines on top of
// GraphSearch, tested against brute force on random graphs.
#include <iostream>
#include <vector>
#include <random>
#include <algorithm>
#include <queue>
#include "graph_search.h"
using namespace std;

// ---- connected components (BFS) ------------------------------------------
struct Components: GraphSearch {
  vector<int> label;
  int current = 0;
  explicit Components(const Graph& g): GraphSearch(g), label(g.size(), -1) {
    for (int v = 0; v < g.size(); ++v)
      if (state[v] == Undiscovered) {
        bfs(v);
        ++current;
      }
  }
  void processVertexEarly(int v) override {label[v] = current;}
};

// ---- two-colouring (BFS) --------------------------------------------------
struct TwoColour: GraphSearch {
  vector<int> colour;
  bool bipartite = true;
  explicit TwoColour(const Graph& g): GraphSearch(g), colour(g.size(), -1) {
    for (int v = 0; v < g.size() && bipartite; ++v)
      if (state[v] == Undiscovered) {
        colour[v] = 0;
        bfs(v);
      }
  }
  void processEdge(int x, int y) override {
    if (colour[x] == colour[y]) {bipartite = false; finished = true;}
    colour[y] = 1 - colour[x];
  }
};

// ---- is it a tree? (DFS from vertex 0) ------------------------------------
struct TreeCheck: GraphSearch {
  bool tree = true;
  explicit TreeCheck(const Graph& g): GraphSearch(g) {
    dfs(0);
    for (int v = 0; v < g.size(); ++v)
      if (state[v] == Undiscovered) tree = false;      // not connected
  }
  void processEdge(int, int y) override {
    if (state[y] == Discovered) {tree = false; finished = true;}  // back edge
  }
};

// ---- articulation vertices (DFS, low values) ------------------------------
struct Articulation: GraphSearch {
  vector<int> low;
  vector<bool> cut;
  int root = 0, rootChildren = 0;
  explicit Articulation(const Graph& g): GraphSearch(g), low(g.size()), cut(g.size(), false) {
    for (int v = 0; v < g.size(); ++v)
      if (state[v] == Undiscovered) {
        root = v;
        rootChildren = 0;
        dfs(v);
        cut[v] = rootChildren > 1;
      }
  }
  void processVertexEarly(int v) override {low[v] = entry[v];}
  void processEdge(int x, int y) override {
    if (state[y] == Discovered)                        // back edge
      low[x] = min(low[x], entry[y]);
    else if (x == root)                                // tree edge from root
      ++rootChildren;
  }
  void processVertexLate(int v) override {
    int p = parent[v];
    if (p < 0) return;
    low[p] = min(low[p], low[v]);
    if (p != root && low[v] >= entry[p]) cut[p] = true;
  }
};

// ---- topological sort (DFS on a directed graph) ---------------------------
struct TopologicalSort: GraphSearch {
  vector<int> order;                                   // reversed at the end
  bool dag = true;
  explicit TopologicalSort(const Graph& g): GraphSearch(g) {
    for (int v = 0; v < g.size() && dag; ++v)
      if (state[v] == Undiscovered) dfs(v);
    reverse(order.begin(), order.end());
  }
  void processVertexLate(int v) override {order.push_back(v);}
  void processEdge(int, int y) override {
    if (state[y] == Discovered) {dag = false; finished = true;}  // back edge
  }
};

// ---- topological sort by Kahn's algorithm --------------------------------
// Repeatedly take a vertex with no incoming edges.  Returns fewer than n
// vertices if the graph has a cycle.
vector<int> kahn(const Graph& g) {
  vector<int> inDegree(g.size(), 0);
  for (int v = 0; v < g.size(); ++v)
    for (int w: g.neighbours(v)) ++inDegree[w];
  queue<int> ready;
  for (int v = 0; v < g.size(); ++v)
    if (inDegree[v] == 0) ready.push(v);
  vector<int> order;
  while (!ready.empty()) {
    int v = ready.front();
    ready.pop();
    order.push_back(v);
    for (int w: g.neighbours(v))
      if (--inDegree[w] == 0) ready.push(w);
  }
  return order;
}

// ---- brute force, for testing ---------------------------------------------
int countComponents(const Graph& g, int removed = -1) {
  vector<int> seen(g.size(), 0);
  int c = 0;
  for (int s = 0; s < g.size(); ++s) {
    if (s == removed || seen[s]) continue;
    ++c;
    vector<int> st = {s};
    seen[s] = 1;
    while (!st.empty()) {
      int v = st.back(); st.pop_back();
      for (int w: g.neighbours(v))
        if (w != removed && !seen[w]) {seen[w] = 1; st.push_back(w);}
    }
  }
  return c;
}

bool oddCycle(const Graph& g) {         // brute force: try all 2-colourings
  int n = g.size();
  for (int mask = 0; mask < (1 << n); ++mask) {
    bool ok = true;
    for (int v = 0; v < n && ok; ++v)
      for (int w: g.neighbours(v))
        if (((mask >> v) & 1) == ((mask >> w) & 1)) {ok = false; break;}
    if (ok) return false;
  }
  return true;
}

int main() {
  mt19937 gen(1);
  int bad = 0;
  for (int t = 0; t < 3000; ++t) {
    int n = 2 + gen() % 10, m = gen() % (2*n);
    Graph g(n);                         // simple: no loops, no repeated edges
    vector<vector<bool>> has(n, vector<bool>(n, false));
    for (int k = 0; k < m; ++k) {
      int u = gen() % n, v = gen() % n;
      if (u != v && !has[u][v]) {
        g.addEdge(u, v);
        has[u][v] = has[v][u] = true;
      }
    }
    int edges = 0;
    for (int v = 0; v < n; ++v) edges += g.degree(v);
    edges /= 2;
    // components
    Components c(g);
    if (c.current != countComponents(g)) ++bad;
    // bipartite
    if (TwoColour(g).bipartite == oddCycle(g)) ++bad;
    // a tree is connected with n-1 edges.  (The parent test in dfs misses
    // the cycle made by a repeated edge, so these graphs have none.)
    bool tree = countComponents(g) == 1 && edges == n - 1;
    if (TreeCheck(g).tree != tree) ++bad;
    // articulation
    Articulation a(g);
    int base = countComponents(g);
    for (int v = 0; v < n; ++v) {
      bool brute = countComponents(g, v) > base - (g.degree(v) == 0 ? 1 : 0);
      if (a.cut[v] != brute) ++bad;
    }
    // topological sort on a random digraph
    Graph d(n, true);
    for (int k = 0; k < m; ++k) {
      int u = gen() % n, v = gen() % n;
      if (u != v) d.addEdge(u, v);
    }
    TopologicalSort ts(d);
    vector<int> k = kahn(d);
    bool dag = int(k.size()) == n;    // Kahn and DFS must agree
    if (ts.dag != dag) ++bad;
    if (dag) {
      vector<int> pos(n);
      for (int k = 0; k < n; ++k) pos[ts.order[k]] = k;
      vector<int> kpos(n);
      for (int j = 0; j < n; ++j) kpos[k[j]] = j;
      for (int v = 0; v < n; ++v)
        for (int w: d.neighbours(v))
          if (pos[v] > pos[w] || kpos[v] > kpos[w]) ++bad;
    }
  }
  cout << bad << " failures in 3000 random graphs" << endl;
}
