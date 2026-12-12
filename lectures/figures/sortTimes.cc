// Times insertion sort, Shell sort and quick sort on random integers, for
// the "Empirical Run Times" slides in time_complexity.tex.
// sortTimes.py compiles and runs this and writes sortTimes_data.asy.
// Output: one line per size, "n insertion shell quick" (median seconds).

#include <algorithm>
#include <chrono>
#include <iostream>
#include <random>
#include <vector>
using namespace std;

void insertionSort(vector<int>& a) {
  for (size_t i = 1; i < a.size(); ++i) {
    int x = a[i];
    size_t j = i;
    while (j > 0 && a[j-1] > x) {
      a[j] = a[j-1];
      --j;
    }
    a[j] = x;
  }
}

// Shell's original gaps: n/2, n/4, ..., 1
void shellSort(vector<int>& a) {
  for (size_t gap = a.size()/2; gap > 0; gap /= 2) {
    for (size_t i = gap; i < a.size(); ++i) {
      int x = a[i];
      size_t j = i;
      while (j >= gap && a[j-gap] > x) {
        a[j] = a[j-gap];
        j -= gap;
      }
      a[j] = x;
    }
  }
}

// quick sort with a median-of-three pivot, as in the sort lecture
void quickSort(vector<int>& a, int left, int right) {
  if (right - left < 1)
    return;
  int mid = left + (right - left)/2;
  if (a[mid] < a[left]) swap(a[mid], a[left]);
  if (a[right] < a[left]) swap(a[right], a[left]);
  if (a[right] < a[mid]) swap(a[right], a[mid]);
  int pivot = a[mid];
  int i = left, j = right;
  while (i <= j) {
    while (a[i] < pivot) ++i;
    while (a[j] > pivot) --j;
    if (i <= j) {
      swap(a[i], a[j]);
      ++i;
      --j;
    }
  }
  quickSort(a, left, j);
  quickSort(a, i, right);
}

void quickSort(vector<int>& a) { quickSort(a, 0, int(a.size()) - 1); }

template <typename Sort>
double medianTime(const vector<int>& data, Sort sortFn, int repeats) {
  vector<double> t;
  for (int r = 0; r < repeats; ++r) {
    vector<int> a = data;
    auto start = chrono::steady_clock::now();
    sortFn(a);
    auto stop = chrono::steady_clock::now();
    if (!is_sorted(a.begin(), a.end())) {
      cerr << "not sorted\n";
      exit(1);
    }
    t.push_back(chrono::duration<double>(stop - start).count());
  }
  sort(t.begin(), t.end());
  return t[t.size()/2];
}

int main() {
  mt19937 rng(2026);  // fixed seed: the same data on every run
  const int insertionMax = 200000;  // insertion sort is too slow beyond this
  for (int n : {1000, 2000, 5000, 10000, 20000, 50000, 100000, 150000, 200000,
                500000, 1000000}) {
    vector<int> data(n);
    for (int& x : data) x = int(rng() >> 1);
    double ti = n <= insertionMax ? medianTime(data, insertionSort, 3) : -1;
    double ts = medianTime(data, static_cast<void(*)(vector<int>&)>(shellSort), 5);
    double tq = medianTime(data, static_cast<void(*)(vector<int>&)>(quickSort), 5);
    cout << n << " " << ti << " " << ts << " " << tq << endl;
  }
}
