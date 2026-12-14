// Binary search in C++, tested against std::binary_search.
//
// The pseudo-code in the lecture counts from 1 and keeps x (if present)
// in a_low .. a_high.  Here the array counts from 0 and the range is
// half-open: x, if present, is in a[low] .. a[high-1].
#include <iostream>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;

template <typename T>
bool binarySearch(const vector<T>& a, const T& x, int& comparisons) {
  size_t low = 0, high = a.size();
  comparisons = 0;
  while (low < high) {
    size_t mid = low + (high - low)/2;   // (low + high)/2 can overflow
    ++comparisons;                        // one three-way comparison
    if (x > a[mid])
      low = mid + 1;
    else if (x < a[mid])
      high = mid;
    else
      return true;
  }
  return false;
}

int main() {
  mt19937 gen(1);
  int worst = 0;
  for (int trial = 0; trial < 100000; ++trial) {
    int n = gen() % 50;
    vector<int> a(n);
    for (int& v: a) v = gen() % 100;    // duplicates are allowed
    sort(a.begin(), a.end());
    int x = gen() % 102 - 1, c;
    if (binarySearch(a, x, c) != binary_search(a.begin(), a.end(), x))
      cout << "wrong answer for n = " << n << ", x = " << x << endl;
    if (n == 31) worst = max(worst, c);
  }
  cout << "most comparisons for n = 31: " << worst
       << " (floor(log2 31) + 1 = 5)" << endl;
}
