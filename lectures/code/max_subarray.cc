// One problem, four strategies.  The maximum subarray problem: given a
// list of numbers (positive and negative), find the largest sum of a run
// of consecutive numbers (the empty run, sum 0, is allowed).
//   cubic       brute force: try every run, adding it up
//   quadratic   brute force, but extend each run one number at a time
//   nlogn       divide and conquer: best in the left half, in the right
//               half, or crossing the middle
//   linear      dynamic programming (Kadane): the best run ending at i is
//               either empty or the best run ending at i-1 plus a[i]
// Usage: ./max_subarray   (checks they agree, then times them)
#include <algorithm>
#include <chrono>
#include <iomanip>
#include <iostream>
#include <random>
#include <vector>
using namespace std;

long cubic(const vector<long>& a) {
  long best = 0;
  int n = a.size();
  for (int i = 0; i < n; ++i)
    for (int j = i; j < n; ++j) {
      long sum = 0;
      for (int k = i; k <= j; ++k) sum += a[k];
      best = max(best, sum);
    }
  return best;
}

long quadratic(const vector<long>& a) {
  long best = 0;
  int n = a.size();
  for (int i = 0; i < n; ++i) {
    long sum = 0;
    for (int j = i; j < n; ++j) {
      sum += a[j];
      best = max(best, sum);
    }
  }
  return best;
}

long nlogn(const vector<long>& a, int lo, int hi) {     // a[lo..hi)
  if (hi - lo == 0) return 0;
  if (hi - lo == 1) return max(0L, a[lo]);
  int mid = (lo + hi) / 2;
  long left = 0, sum = 0;                    // best run ending just before mid
  for (int i = mid - 1; i >= lo; --i) { sum += a[i]; left = max(left, sum); }
  long right = 0;                            // best run starting at mid
  sum = 0;
  for (int i = mid; i < hi; ++i) { sum += a[i]; right = max(right, sum); }
  return max({nlogn(a, lo, mid), nlogn(a, mid, hi), left + right});
}

long linear(const vector<long>& a) {
  long best = 0, endingHere = 0;
  for (long x: a) {
    endingHere = max(0L, endingHere + x);
    best = max(best, endingHere);
  }
  return best;
}

int main() {
  mt19937 rng(2026);
  uniform_int_distribution<long> value(-100, 100);
  auto randomList = [&](int n) {
    vector<long> a(n);
    for (long& x: a) x = value(rng);
    return a;
  };

  // check: all four agree on many small random lists
  for (int t = 0; t < 1000; ++t) {
    vector<long> a = randomList(1 + t % 40);
    long c = cubic(a);
    if (quadratic(a) != c || nlogn(a, 0, a.size()) != c || linear(a) != c) {
      cout << "disagreement!\n";
      return 1;
    }
  }
  cout << "all four agree on 1000 random lists\n\n";

  auto seconds = [](auto f) {
    auto start = chrono::steady_clock::now();
    volatile long r = f();
    (void) r;
    return chrono::duration<double>(chrono::steady_clock::now() - start).count();
  };
  cout << "       n     cubic  quadratic     n log n      linear   (seconds)\n";
  for (int n: {500, 1000, 2000, 4000, 100000, 1000000}) {
    vector<long> a = randomList(n);
    cout << setw(8) << n;
    cout << setw(10) << (n <= 4000 ? to_string(seconds([&] { return cubic(a); })).substr(0, 8) : "-");
    cout << setw(11) << (n <= 100000 ? to_string(seconds([&] { return quadratic(a); })).substr(0, 8) : "-");
    cout << setw(12) << to_string(seconds([&] { return nlogn(a, 0, a.size()); })).substr(0, 8);
    cout << setw(12) << to_string(seconds([&] { return linear(a); })).substr(0, 8) << "\n";
  }
}
