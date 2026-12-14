// Generic breadth-first and depth-first search, following the lecture's
// pseudo-code.  An application derives from GraphSearch and overrides
// any of processVertexEarly, processEdge and processVertexLate; setting
// finished stops the search.
#ifndef GRAPH_SEARCH_H
#define GRAPH_SEARCH_H

#include <vector>
#include <queue>
#include "graph.h"

class GraphSearch {
public:
  enum State {Undiscovered, Discovered, Processed};

  explicit GraphSearch(const Graph& g): g(g) {initialise();}
  virtual ~GraphSearch() = default;

  void initialise() {
    state.assign(g.size(), Undiscovered);
    parent.assign(g.size(), -1);
    entry.assign(g.size(), 0);
    exit.assign(g.size(), 0);
    time = 0;
    finished = false;
  }

  void bfs(int start) {
    std::queue<int> q;
    state[start] = Discovered;
    q.push(start);
    while (!q.empty() && !finished) {
      int node = q.front();
      q.pop();
      processVertexEarly(node);
      state[node] = Processed;
      for (int nb: g.neighbours(node)) {
        if (state[nb] != Processed || g.isDirected())
          processEdge(node, nb);
        if (state[nb] == Undiscovered) {
          state[nb] = Discovered;
          parent[nb] = node;
          q.push(nb);
        }
        if (finished) return;
      }
      processVertexLate(node);
    }
  }

  void dfs(int node) {
    state[node] = Discovered;
    entry[node] = ++time;
    processVertexEarly(node);
    for (int nb: g.neighbours(node)) {
      if (state[nb] == Undiscovered) {          // tree edge
        parent[nb] = node;
        processEdge(node, nb);
        dfs(nb);
      } else if (state[nb] == Discovered &&     // back edge
                 (g.isDirected() || nb != parent[node])) {
        processEdge(node, nb);
      }
      if (finished) return;
    }
    processVertexLate(node);
    state[node] = Processed;
    exit[node] = ++time;
  }

protected:
  virtual void processVertexEarly(int) {}
  virtual void processEdge(int, int) {}
  virtual void processVertexLate(int) {}

  const Graph& g;
  std::vector<State> state;
  std::vector<int> parent, entry, exit;
  int time;
  bool finished;
};

#endif
