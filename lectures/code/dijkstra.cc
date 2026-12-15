// Dijkstra's shortest-path algorithm, as on the slides: a priority queue of
// (distance, vertex) with "lazy deletion" (stale entries are skipped when
// they come out).  Tested against Bellman-Ford on random graphs, then shown
// failing on a graph with a negative edge.
#include <iostream>
#include <vector>
#include <queue>
#include <random>
#include <limits>
#include <functional>
using namespace std;

const long INF = numeric_limits<long>::max() / 2;

struct Edge {int to; long weight;};
using Graph = vector<vector<Edge>>;      // adjacency lists

struct ShortestPaths {
  vector<long> dist;                     // distance from the source
  vector<int> parent;                    // previous vertex on a shortest path
};

ShortestPaths dijkstra(const Graph& g, int source) {
  int n = g.size();
  ShortestPaths sp{vector<long>(n, INF), vector<int>(n, -1)};
  vector<bool> done(n, false);
  using Entry = pair<long, int>;         // (distance, vertex): smallest first
  priority_queue<Entry, vector<Entry>, greater<Entry>> pq;
  sp.dist[source] = 0;
  pq.push({0, source});
  while (!pq.empty()) {
    auto [d, node] = pq.top();
    pq.pop();
    if (done[node]) continue;            // a stale entry
    done[node] = true;
    for (const Edge& e: g[node])
      if (d + e.weight < sp.dist[e.to]) {
        sp.dist[e.to] = d + e.weight;
        sp.parent[e.to] = node;
        pq.push({sp.dist[e.to], e.to});
      }
  }
  return sp;
}

// Bellman-Ford: slower, O(nm), but correct with negative edges (as long as
// there is no negative cycle).  Used here to check Dijkstra.
vector<long> bellmanFord(const Graph& g, int source) {
  int n = g.size();
  vector<long> dist(n, INF);
  dist[source] = 0;
  for (int round = 1; round < n; ++round)
    for (int u = 0; u < n; ++u)
      if (dist[u] < INF)
        for (const Edge& e: g[u])
          dist[e.to] = min(dist[e.to], dist[u] + e.weight);
  return dist;
}

int main() {
  mt19937 gen(1);
  int failures = 0;
  for (int trial = 0; trial < 2000; ++trial) {
    int n = 1 + gen() % 30, m = gen() % (4*n);
    Graph g(n);
    for (int k = 0; k < m; ++k) {
      int u = gen() % n, v = gen() % n;
      long w = gen() % 100;              // non-negative weights
      g[u].push_back({v, w});
      g[v].push_back({u, w});
    }
    ShortestPaths sp = dijkstra(g, 0);
    vector<long> bf = bellmanFord(g, 0);
    for (int v = 0; v < n; ++v) {
      if (sp.dist[v] != bf[v]) ++failures;
      // following the parents must add up to the distance
      if (v != 0 && sp.dist[v] < INF) {
        long total = 0;
        for (int x = v; x != 0; x = sp.parent[x]) {
          long best = INF;
          for (const Edge& e: g[sp.parent[x]])
            if (e.to == x) best = min(best, e.weight);
          total += best;
        }
        if (total != sp.dist[v]) ++failures;
      }
    }
  }
  cout << failures << " failures in 2000 random graphs\n";

  // a directed graph with one negative edge:
  //   0->1 (1), 0->2 (2), 2->1 (-2), 1->3 (1)
  // Dijkstra settles 1 (distance 1) and passes it on to 3 before it finds
  // the cheaper way to 1 through 2, so 3 gets the wrong distance
  Graph bad(4);
  bad[0].push_back({1, 1});
  bad[0].push_back({2, 2});
  bad[2].push_back({1, -2});
  bad[1].push_back({3, 1});
  cout << "with a negative edge: Dijkstra gives d(3) = " << dijkstra(bad, 0).dist[3]
       << ", the true distance is " << bellmanFord(bad, 0)[3] << "\n";
}
