// Times sorts of random 32-bit unsigned integers.  Prints one line per
// size n: n, then seconds per sort for insertion, selection, merge, quick,
// heap (std::make_heap + std::sort_heap), radix and std::sort
// (-1 where a quadratic sort would take too long).
#include <iostream>
#include <vector>
#include <random>
#include <chrono>
#include <algorithm>
#include <functional>
#include "simple_sorts.h"
#include "fast_sorts.h"
using namespace std;

using Sort = function<void(vector<uint32_t>&)>;

double timeSort(Sort sort, int n, mt19937& gen) {
  double seconds = 0;
  long r = 0;
  for (; r < 3 || seconds < 0.2; ++r) {         // at least 0.2 s per size
    vector<uint32_t> a(n);
    for (auto& x: a) x = gen();
    auto t0 = chrono::steady_clock::now();
    sort(a);
    seconds += chrono::duration<double>(chrono::steady_clock::now() - t0).count();
    if (!is_sorted(a.begin(), a.end())) cerr << "not sorted!\n";
  }
  return seconds / r;
}

int main() {
  mt19937 gen(1);
  vector<pair<Sort, int>> sorts = {           // (sort, largest n to try)
    {[](auto& a) {insertionSort(a);}, 20000},
    {[](auto& a) {selectionSort(a);}, 20000},
    {[](auto& a) {mergeSort(a);}, 1000000},
    {[](auto& a) {quickSort(a);}, 1000000},
    {[](auto& a) {make_heap(a.begin(), a.end()); sort_heap(a.begin(), a.end());}, 1000000},
    {[](auto& a) {radixSort(a);}, 1000000},
    {[](auto& a) {sort(a.begin(), a.end());}, 1000000}};
  for (int n: {10, 30, 100, 300, 1000, 3000, 10000, 30000, 100000, 300000, 1000000}) {
    cout << n;
    for (auto& [sort, largest]: sorts)
      cout << " " << (n <= largest ? timeSort(sort, n, gen) : -1.0);
    cout << endl;
  }
}
