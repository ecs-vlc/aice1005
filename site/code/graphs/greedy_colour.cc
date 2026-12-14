// Greedy colouring: give each vertex, in turn, the smallest colour not
// used by its already-coloured neighbours.  Fast, but the result depends
// on the order.  The "crown" graph below needs only 2 colours, yet in one
// order greedy uses k.
#include <iostream>
#include <vector>
#include <algorithm>
#include "graph.h"
using namespace std;

vector<int> greedyColour(const Graph& g, const vector<int>& order) {
  vector<int> colour(g.size(), -1);
  for (int v: order) {
    vector<bool> used(g.size() + 1, false);
    for (int w: g.neighbours(v))
      if (colour[w] >= 0) used[colour[w]] = true;
    int c = 0;
    while (used[c]) ++c;
    colour[v] = c;
  }
  return colour;
}

int colours(const vector<int>& colour) {
  return *max_element(colour.begin(), colour.end()) + 1;
}

int main() {
  const int k = 6;
  // vertices u_i = 2i and v_i = 2i+1; u_i -- v_j for every i != j
  Graph crown(2*k);
  for (int i = 0; i < k; ++i)
    for (int j = 0; j < k; ++j)
      if (i != j) crown.addEdge(2*i, 2*j + 1);

  vector<int> interleaved, sidesFirst;
  for (int i = 0; i < k; ++i) {       // u_0, v_0, u_1, v_1, ...
    interleaved.push_back(2*i);
    interleaved.push_back(2*i + 1);
  }
  for (int i = 0; i < k; ++i) sidesFirst.push_back(2*i);       // all u
  for (int i = 0; i < k; ++i) sidesFirst.push_back(2*i + 1);   // then all v

  cout << "crown graph with " << 2*k << " vertices:\n";
  cout << "  order u0 v0 u1 v1 ...: " << colours(greedyColour(crown, interleaved))
       << " colours\n";
  cout << "  all u, then all v:     " << colours(greedyColour(crown, sidesFirst))
       << " colours\n";
}
