// Times sets of integers 0..n-1 under the MAX-SAT-like workload of the
// lecture: remove a random member, add a random integer, repeat.
#include <iostream>
#include <set>
#include <unordered_set>
#include <random>
#include <chrono>
#include <iterator>
#include "sparseSet.h"
using namespace std;

const int n = 100000;        // the universe 0..n-1
const int start = 1000;      // members to begin with
const int steps = 1000000;

template <typename F>
void timeIt(const string& name, F f) {
  auto t0 = chrono::steady_clock::now();
  long check = f();
  chrono::duration<double> dt = chrono::steady_clock::now() - t0;
  cout << name << ": " << dt.count() << " s  (check " << check << ")\n";
}

int main() {
  timeIt("SparseSet", [] {
    mt19937 gen(1);
    uniform_int_distribution<int> element(0, n-1);
    SparseSet s(n);
    while (s.size() < start) s.add(element(gen));
    long sum = 0;
    for (int k = 0; k < steps; ++k) {
      int r = s.randomMember(gen);
      sum += r;
      s.remove(r);
      while (!s.add(element(gen))) {}
    }
    return sum;
  });

  // a std::set has no fast way to pick a random member: walk to it
  timeIt("std::set", [] {
    mt19937 gen(1);
    uniform_int_distribution<int> element(0, n-1);
    set<int> s;
    while (s.size() < start) s.insert(element(gen));
    long sum = 0;
    for (int k = 0; k < steps; ++k) {
      uniform_int_distribution<int> pick(0, s.size() - 1);
      auto it = next(s.begin(), pick(gen));
      sum += *it;
      s.erase(it);
      while (!s.insert(element(gen)).second) {}
    }
    return sum;
  });

  // nor has an unordered_set
  timeIt("std::unordered_set", [] {
    mt19937 gen(1);
    uniform_int_distribution<int> element(0, n-1);
    unordered_set<int> s;
    while (s.size() < start) s.insert(element(gen));
    long sum = 0;
    for (int k = 0; k < steps; ++k) {
      uniform_int_distribution<int> pick(0, s.size() - 1);
      auto it = next(s.begin(), pick(gen));
      sum += *it;
      s.erase(it);
      while (!s.insert(element(gen)).second) {}
    }
    return sum;
  });
}
