// Random 3-SAT: how hard are typical instances?  For n variables and m
// random clauses of 3 literals, solve with a simple backtracking solver
// (DPLL: unit propagation, then try a variable both ways) and report the
// fraction satisfiable and the average number of branches, as the ratio
// m/n varies.  Few clauses: easily satisfied; many: quickly contradicted;
// the hard instances are near m/n = 4.3.
// Usage: ./sat_phase [N [TRIALS]]   (default: 40 variables, 100 trials)
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;

using Clause = vector<int>;          // literal +v or -v, variables 1..n

struct Solver {
  int n;
  const vector<Clause>& clauses;
  vector<int> value;                 // 0 unset, +1 true, -1 false
  long branches = 0;

  Solver(int n, const vector<Clause>& c) : n(n), clauses(c), value(n + 1, 0) {}

  int litValue(int lit) const {      // +1 true, -1 false, 0 unset
    int v = value[abs(lit)];
    return lit > 0 ? v : -v;
  }

  // Set every literal forced by a clause with one unset literal and the
  // rest false.  Records what it set in trail; false on a contradiction.
  bool propagate(vector<int>& trail) {
    bool changed = true;
    while (changed) {
      changed = false;
      for (const Clause& c: clauses) {
        int unset = 0, last = 0;
        bool sat = false;
        for (int lit: c) {
          int lv = litValue(lit);
          if (lv > 0) { sat = true; break; }
          if (lv == 0) { ++unset; last = lit; }
        }
        if (sat) continue;
        if (unset == 0) return false;            // every literal false
        if (unset == 1) {
          value[abs(last)] = last > 0 ? 1 : -1;
          trail.push_back(abs(last));
          changed = true;
        }
      }
    }
    return true;
  }

  bool solve() {
    vector<int> trail;
    if (!propagate(trail)) {
      for (int v: trail) value[v] = 0;
      return false;
    }
    int v = 1;
    while (v <= n && value[v] != 0) ++v;
    if (v > n) return true;                      // every clause satisfied
    for (int guess: {1, -1}) {
      ++branches;
      value[v] = guess;
      if (solve()) return true;
      value[v] = 0;
    }
    for (int u: trail) value[u] = 0;
    return false;
  }
};

int main(int argc, char** argv) {
  int n = (argc > 1) ? atoi(argv[1]) : 40;
  int trials = (argc > 2) ? atoi(argv[2]) : 100;
  mt19937 rng(2026);                             // the same results every run
  uniform_int_distribution<int> var(1, n), sign(0, 1);

  cout << "  m/n   satisfiable   mean branches\n";
  for (double ratio = 2.0; ratio <= 7.01; ratio += 0.5) {
    int m = int(ratio * n + 0.5), sat = 0;
    double branches = 0;
    for (int t = 0; t < trials; ++t) {
      vector<Clause> clauses(m);
      for (Clause& c: clauses) {
        while (c.size() < 3) {                   // three different variables
          int v = var(rng);
          bool repeat = false;
          for (int lit: c) if (abs(lit) == v) repeat = true;
          if (!repeat) c.push_back(sign(rng) ? v : -v);
        }
      }
      Solver s(n, clauses);
      sat += s.solve();
      branches += s.branches;
    }
    cout.precision(2);
    cout << fixed << "  " << ratio << "      " << double(sat) / trials
         << "        " << branches / trials << "\n";
  }
}
