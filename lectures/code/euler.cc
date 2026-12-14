// Is there a walk crossing every bridge of Koenigsberg exactly once?
// Euler: in a connected (multi)graph there is a walk using every edge
// exactly once if and only if 0 or 2 vertices have odd degree.
#include <iostream>
#include <vector>
#include <string>
#include "graph.h"
using namespace std;

// every vertex reachable from vertex 0 (a depth-first search)
bool connected(const Graph& g) {
  vector<bool> seen(g.size(), false);
  vector<int> stack = {0};
  seen[0] = true;
  int count = 1;
  while (!stack.empty()) {
    int v = stack.back();
    stack.pop_back();
    for (int w: g.neighbours(v))
      if (!seen[w]) {
        seen[w] = true;
        ++count;
        stack.push_back(w);
      }
  }
  return count == g.size();
}

void report(const Graph& g, const vector<string>& name) {
  int odd = 0;
  for (int v = 0; v < g.size(); ++v) {
    cout << "  " << name[v] << ": " << g.degree(v) << " bridges\n";
    if (g.degree(v) % 2 == 1) ++odd;
  }
  if (!connected(g))
    cout << "  not connected: no walk\n";
  else if (odd == 0)
    cout << "  every degree even: a closed walk (tour) exists\n";
  else if (odd == 2)
    cout << "  two odd degrees: a walk exists, from one to the other\n";
  else
    cout << "  " << odd << " odd degrees: no walk\n";
}

int main() {
  enum {North, Island, South, East};
  vector<string> name = {"north bank", "island", "south bank", "east"};
  Graph k(4);
  k.addEdge(North, Island); k.addEdge(North, Island);
  k.addEdge(South, Island); k.addEdge(South, Island);
  k.addEdge(Island, East); k.addEdge(North, East); k.addEdge(South, East);
  cout << "Koenigsberg in 1736:\n";
  report(k, name);

  k.addEdge(North, South);            // build an eighth bridge
  cout << "with a bridge from the north bank to the south bank:\n";
  report(k, name);
}
