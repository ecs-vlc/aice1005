// Worst, average and best case are different functions of n.
//   1. insertion sort: count comparisons on sorted, random and reversed
//      input as n doubles (best case Theta(n), average and worst Theta(n^2))
//   2. Euclid's gcd: count steps for the worst case (consecutive Fibonacci
//      numbers), on average, and in the best case
// Usage: ./complexity_cases
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <numeric>
#include <random>
#include <vector>
using namespace std;

long insertionSortComparisons(vector<int> a) {
  long comparisons = 0;
  for (size_t i = 1; i < a.size(); ++i) {
    int x = a[i];
    size_t j = i;
    while (j > 0) {
      ++comparisons;
      if (a[j - 1] <= x) break;
      a[j] = a[j - 1];
      --j;
    }
    a[j] = x;
  }
  return comparisons;
}

int gcdSteps(long m, long n) {               // the lecture's loop
  int steps = 0;
  while (n != 0) {
    long rem = m % n;
    m = n;
    n = rem;
    ++steps;
  }
  return steps;
}

int main() {
  mt19937 rng(2026);
  printf("1. insertion sort comparisons (ratio to the previous n in brackets)\n");
  printf("        n        sorted             random           reversed\n");
  long prev[3] = {0, 0, 0};
  for (int n = 1000; n <= 32000; n *= 2) {
    vector<int> sorted(n);
    iota(sorted.begin(), sorted.end(), 0);
    vector<int> random = sorted;
    shuffle(random.begin(), random.end(), rng);
    vector<int> reversed(sorted.rbegin(), sorted.rend());
    long c[3] = {insertionSortComparisons(sorted), insertionSortComparisons(random),
                 insertionSortComparisons(reversed)};
    printf("%9d", n);
    for (int k = 0; k < 3; ++k) {
      if (prev[k]) printf("%12ld (%.2f)", c[k], double(c[k]) / prev[k]);
      else printf("%12ld       ", c[k]);
      prev[k] = c[k];
    }
    printf("\n");
  }

  printf("\n2. gcd(n, m) steps for m < n\n");
  printf("        n   worst (Fibonacci)   average   best\n");
  long a = 1, b = 1;                         // consecutive Fibonacci numbers
  while (b < 1000000000000L) {
    long c = a + b; a = b; b = c;
    if (b < 1000) continue;
    uniform_int_distribution<long> pick(1, b - 1);
    double total = 0;
    for (int t = 0; t < 20000; ++t) total += gcdSteps(b, pick(rng));
    printf("%13ld %10d %15.2f %6d\n", b, gcdSteps(b, a), total / 20000,
           gcdSteps(b, 1));
    for (int skip = 0; skip < 9 && b < 1000000000000L; ++skip) { c = a + b; a = b; b = c; }
  }
}
