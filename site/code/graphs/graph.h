// An undirected (multi)graph stored as adjacency lists.
#ifndef GRAPH_H
#define GRAPH_H

#include <vector>

class Graph {
public:
  explicit Graph(int n): adj(n) {}

  int size() const {return adj.size();}

  void addEdge(int u, int v) {        // a repeated edge is a multi-edge
    adj[u].push_back(v);
    adj[v].push_back(u);
  }

  int degree(int v) const {return adj[v].size();}
  const std::vector<int>& neighbours(int v) const {return adj[v];}

private:
  std::vector<std::vector<int>> adj;
};

#endif
