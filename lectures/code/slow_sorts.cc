// Times insertion, selection and bubble sort on random arrays, and counts
// their comparisons.  Prints one line per size:
//   n  time_insertion  time_selection  time_bubble  (seconds per sort)
//      comparisons_insertion  comparisons_selection  comparisons_bubble
#include <iostream>
#include <vector>
#include <random>
#include <chrono>
#include <algorithm>
#include "simple_sorts.h"
using namespace std;

template <typename Sort>
pair<double, double> measure(Sort sort, int n, mt19937& gen) {
  uniform_int_distribution<int> value(0, 1000000000);
  int repeats = max(1, 2000000 / (n*n/4 + 1));     // about 1/2 s of work
  double seconds = 0, comparisons = 0;
  for (int r = 0; r < repeats; ++r) {
    vector<int> a(n);
    for (int& x: a) x = value(gen);
    auto t0 = chrono::steady_clock::now();
    comparisons += sort(a);
    seconds += chrono::duration<double>(chrono::steady_clock::now() - t0).count();
    if (!is_sorted(a.begin(), a.end()))
      cerr << "not sorted!\n";
  }
  return {seconds/repeats, comparisons/repeats};
}

int main() {
  mt19937 gen(1);
  for (int n: {10, 20, 50, 100, 200, 500, 1000, 2000, 5000, 10000, 20000}) {
    auto ins = measure(insertionSort<int>, n, gen);
    auto sel = measure(selectionSort<int>, n, gen);
    auto bub = measure(bubbleSort<int>, n, gen);
    cout << n << " " << ins.first << " " << sel.first << " " << bub.first
         << " " << ins.second << " " << sel.second << " " << bub.second << endl;
  }
}
