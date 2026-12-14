// The simple sorts of the analysis lecture, written from its pseudo-code
// (which counts from 1; C++ counts from 0).  Each returns the number of
// comparisons between elements it made.
#ifndef SIMPLE_SORTS_H
#define SIMPLE_SORTS_H

#include <vector>
#include <utility>

template <typename T>
long insertionSort(std::vector<T>& a) {
  long comparisons = 0;
  for (size_t i = 1; i < a.size(); ++i) {
    T v = a[i];
    size_t j = i;                     // v goes in position j
    while (j > 0 && (++comparisons, a[j-1] > v)) {
      a[j] = a[j-1];
      --j;
    }
    a[j] = v;
  }
  return comparisons;
}

template <typename T>
long selectionSort(std::vector<T>& a) {
  long comparisons = 0;
  for (size_t i = 0; i + 1 < a.size(); ++i) {
    size_t min = i;
    for (size_t j = i + 1; j < a.size(); ++j)
      if (++comparisons, a[j] < a[min])
        min = j;
    std::swap(a[i], a[min]);
  }
  return comparisons;
}

template <typename T>
long bubbleSort(std::vector<T>& a) {
  long comparisons = 0;
  bool swapped = true;
  for (size_t end = a.size(); swapped && end > 1; --end) {
    swapped = false;                  // a[end..] is already in place
    for (size_t j = 1; j < end; ++j)
      if (++comparisons, a[j-1] > a[j]) {
        std::swap(a[j-1], a[j]);
        swapped = true;
      }
  }
  return comparisons;
}

#endif
