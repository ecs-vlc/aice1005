// Tests SparseSet against std::set with random adds and removes.
#include <iostream>
#include <set>
#include <random>
#include "sparseSet.h"
using namespace std;

int main() {
  const int n = 100;
  SparseSet sparse(n);
  set<int> reference;
  mt19937 gen(42);
  uniform_int_distribution<int> element(0, n-1);

  for (int step = 0; step < 1000000; ++step) {
    int i = element(gen);
    if (gen() % 2 == 0) {
      if (sparse.add(i) != reference.insert(i).second)
        cout << "add disagrees at step " << step << endl;
    } else {
      if (sparse.remove(i) != (reference.erase(i) == 1))
        cout << "remove disagrees at step " << step << endl;
    }
    if (step % 100000 == 0)
      sparse.clear(), reference.clear();
  }
  for (int i = 0; i < n; ++i)
    if (sparse.contains(i) != (reference.count(i) == 1))
      cout << "mismatch at " << i << endl;
  set<int> members(sparse.begin(), sparse.end());
  cout << "size " << sparse.size() << " = " << reference.size()
       << (members == reference? ", same members": ", DIFFERENT members") << endl;

  if (!sparse.empty())
    cout << "a random member: " << sparse.randomMember(gen) << endl;
}
