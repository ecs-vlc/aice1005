#include <iostream>
#include "disjointSets.h"
using namespace std;

int main() {
  DisjointSets ds(10);

  ds.unite(5, 6);
  ds.unite(7, 8);
  ds.unite(3, 6);
  ds.unite(2, 6);
  ds.unite(9, 8);
  ds.unite(9, 3);
  ds.unite(0, 1);
  cout << "unite(1, 2) changed something: " << ds.unite(1, 2) << endl;
  cout << "unite(4, 4) changed something: " << ds.unite(4, 4) << endl;

  for (int i = 0; i < ds.size(); ++i)
    cout << i << " is in the class of " << ds.find(i) << endl;
}
