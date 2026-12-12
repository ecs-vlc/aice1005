// Union-find with union by rank and path compression.
#ifndef DISJOINTSETS_H
#define DISJOINTSETS_H

#include <vector>

class DisjointSets {
public:
  explicit DisjointSets(int n): s(n, -1) {}   // n singletons

  int find(int x) {
    if (s[x] < 0)
      return x;                       // x is a root
    return s[x] = find(s[x]);         // path compression
  }

  // join the classes of x and y; false if they were already joined
  bool unite(int x, int y) {
    int root1 = find(x);
    int root2 = find(y);
    if (root1 == root2)
      return false;
    if (s[root2] < s[root1]) {        // root2 has the higher rank
      s[root1] = root2;
    } else {
      if (s[root1] == s[root2])
        --s[root1];                   // equal ranks: rank goes up by one
      s[root2] = root1;
    }
    return true;
  }

  int size() const {return s.size();}

private:
  std::vector<int> s;   // parent, or -(rank+1) for a root
};

#endif
