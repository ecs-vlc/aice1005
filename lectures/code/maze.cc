// Builds a random maze with union-find and prints it as text.
#include <iostream>
#include <vector>
#include <random>
#include <algorithm>
#include "disjointSets.h"
using namespace std;

int main() {
  const int rows = 10, cols = 20;
  auto cell = [](int r, int c) {return r*cols + c;};

  struct Wall {int a, b; bool down;};   // between cells a and b
  vector<Wall> walls;
  for (int r = 0; r < rows; ++r)
    for (int c = 0; c < cols; ++c) {
      if (c+1 < cols) walls.push_back({cell(r, c), cell(r, c+1), false});
      if (r+1 < rows) walls.push_back({cell(r, c), cell(r+1, c), false});
    }

  mt19937 gen(random_device{}());
  shuffle(walls.begin(), walls.end(), gen);
  DisjointSets regions(rows*cols);
  for (Wall& w: walls)
    w.down = regions.unite(w.a, w.b);   // remove w if it joins two regions

  // print: right[i] and below[i] say whether cell i has a wall there
  vector<bool> right(rows*cols, true), below(rows*cols, true);
  for (const Wall& w: walls)
    if (w.down)
      (w.b == w.a + 1? right: below)[w.a] = false;

  cout << "  " << string(2*cols - 1, '_') << "\n";   // gap = entrance
  for (int r = 0; r < rows; ++r) {
    cout << "|";
    for (int c = 0; c < cols; ++c) {
      int i = cell(r, c);
      bool wallBelow = below[i] && !(r == rows-1 && c == cols-1);   // exit
      cout << (wallBelow? '_': ' ');
      if (c+1 == cols || right[i])
        cout << '|';
      else
        cout << (wallBelow && below[i+1]? '_': ' ');
    }
    cout << "\n";
  }
}
