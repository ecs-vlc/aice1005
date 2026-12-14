// Checks the sorts in fast_sorts.h against std::sort, including arrays with
// many equal keys and arrays that are already sorted.
#include <iostream>
#include <algorithm>
#include <random>
#include "fast_sorts.h"
using namespace std;

int main() {
  mt19937 gen(1);
  int failures = 0;
  for (int trial = 0; trial < 20000; ++trial) {
    int n = gen() % 300;
    uint32_t range = (trial % 3 == 0) ? 3 : 1000000;   // many repeats
    vector<uint32_t> a(n);
    for (auto& x: a) x = gen() % range;
    if (trial % 7 == 0) sort(a.begin(), a.end());       // sorted input
    vector<uint32_t> expected = a;
    sort(expected.begin(), expected.end());

    vector<uint32_t> m = a, q = a, r = a, s = a;
    mergeSort(m);
    quickSort(q);
    radixSort(r);
    if (m != expected || q != expected || r != expected) ++failures;
    if (n > 0) {
      int k = gen() % n;
      if (quickSelect(s, k) != expected[k]) ++failures;
    }
  }
  // stability of merge sort: sort pairs on the first element only
  vector<pair<int,int>> p;
  for (int i = 0; i < 1000; ++i) p.push_back({int(gen() % 10), i});
  struct Key { pair<int,int> v; bool operator<=(const Key& o) const {return v.first <= o.v.first;} };
  vector<Key> keys;
  for (auto& x: p) keys.push_back({x});
  mergeSort(keys);
  bool stable = true;
  for (size_t i = 1; i < keys.size(); ++i)
    if (keys[i-1].v.first == keys[i].v.first && keys[i-1].v.second > keys[i].v.second)
      stable = false;
  cout << failures << " failures; merge sort "
       << (stable ? "is" : "is NOT") << " stable" << endl;
}
