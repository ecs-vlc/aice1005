// A (multi)graph stored as adjacency lists; undirected unless told
// otherwise.
#ifndef GRAPH_H
#define GRAPH_H

#include <vector>

class Graph {
public:
  explicit Graph(int n, bool directed = false): adj(n), directed(directed) {}

  int size() const {return adj.size();}
  bool isDirected() const {return directed;}

  void addEdge(int u, int v) {        // a repeated edge is a multi-edge
    adj[u].push_back(v);
    if (!directed)
      adj[v].push_back(u);
  }

  int degree(int v) const {return adj[v].size();}
  const std::vector<int>& neighbours(int v) const {return adj[v];}

private:
  std::vector<std::vector<int>> adj;
  bool directed;
};

#endif
