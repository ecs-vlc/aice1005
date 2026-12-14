// The fast sorts of the sort lecture, written from its pseudo-code (which
// counts from 1; these count from 0).
#ifndef FAST_SORTS_H
#define FAST_SORTS_H

#include <vector>
#include <utility>
#include <cstdint>

// ---------- merge sort ----------

// merge sorted b and c into a (a.size() == b.size() + c.size())
template <typename T>
void merge(const std::vector<T>& b, const std::vector<T>& c, std::vector<T>& a) {
  size_t i = 0, j = 0, k = 0;
  while (i < b.size() && j < c.size()) {
    if (b[i] <= c[j])                 // <= keeps the sort stable
      a[k++] = b[i++];
    else
      a[k++] = c[j++];
  }
  while (i < b.size()) a[k++] = b[i++];   // copy whichever is left
  while (j < c.size()) a[k++] = c[j++];
}

template <typename T>
void mergeSort(std::vector<T>& a) {
  if (a.size() > 1) {
    size_t half = a.size()/2;
    std::vector<T> b(a.begin(), a.begin() + half), c(a.begin() + half, a.end());
    mergeSort(b);
    mergeSort(c);
    merge(b, c, a);
  }
}

// ---------- quicksort ----------

template <typename T>
void insertionSort(std::vector<T>& a, int left, int right) {
  for (int i = left + 1; i <= right; ++i) {
    T v = a[i];
    int j = i - 1;
    while (j >= left && a[j] > v) {
      a[j+1] = a[j];
      --j;
    }
    a[j+1] = v;
  }
}

// median of a[left], a[mid], a[right], moved to a[right]
template <typename T>
void choosePivot(std::vector<T>& a, int left, int right) {
  int mid = left + (right - left)/2;
  if (a[mid] < a[left]) std::swap(a[mid], a[left]);
  if (a[right] < a[left]) std::swap(a[right], a[left]);
  if (a[right] < a[mid]) std::swap(a[right], a[mid]);
  std::swap(a[mid], a[right]);
}

// partition a[left..right] around the pivot p = a[right]; returns the
// pivot's final position: smaller or equal elements left of it, larger or
// equal elements right of it
template <typename T>
int partition(std::vector<T>& a, int left, int right) {
  T p = a[right];
  int i = left, j = right - 1;
  for (;;) {
    while (a[i] < p) ++i;             // stops at a[right] = p at the latest
    while (j > i && a[j] > p) --j;
    if (i >= j) break;
    std::swap(a[i], a[j]);            // also swaps keys equal to p, which
    ++i;                              // keeps the halves balanced when
    --j;                              // many keys are equal
  }
  std::swap(a[i], a[right]);
  return i;
}

const int threshold = 16;

template <typename T>
void quickSort(std::vector<T>& a, int left, int right) {
  if (right - left < threshold) {
    insertionSort(a, left, right);
  } else {
    choosePivot(a, left, right);
    int part = partition(a, left, right);
    quickSort(a, left, part - 1);
    quickSort(a, part + 1, right);
  }
}

template <typename T>
void quickSort(std::vector<T>& a) { quickSort(a, 0, int(a.size()) - 1); }

// the k-th smallest element (k = 0 is the smallest); rearranges a
template <typename T>
T quickSelect(std::vector<T>& a, int k) {
  int left = 0, right = int(a.size()) - 1;
  while (right - left >= threshold) {
    choosePivot(a, left, right);
    int part = partition(a, left, right);
    if (k == part) return a[k];
    if (k < part) right = part - 1; else left = part + 1;
  }
  insertionSort(a, left, right);
  return a[k];
}

// ---------- radix sort ----------

// least-significant-digit radix sort of 32-bit unsigned keys, radix 256:
// four stable counting-sort passes, one per byte
inline void radixSort(std::vector<uint32_t>& a) {
  std::vector<uint32_t> buffer(a.size());
  for (int shift = 0; shift < 32; shift += 8) {
    size_t count[257] = {0};
    for (uint32_t x: a)
      ++count[((x >> shift) & 255) + 1];
    for (int d = 0; d < 256; ++d)     // count[d] = where digit d starts
      count[d+1] += count[d];
    for (uint32_t x: a)               // in order, so each pass is stable
      buffer[count[(x >> shift) & 255]++] = x;
    a.swap(buffer);
  }
}

#endif
