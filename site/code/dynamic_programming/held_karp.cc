// The travelling salesperson problem by dynamic programming (Held and Karp,
// 1962).  The cities are the same as in tsp_brute.cc, so the two programs
// should find tours of the same length.
// Usage: ./held_karp N   (N random cities in the unit square)
// Time grows as N^2 2^N and memory as N 2^N: N = 22 needs about 0.5 GB.
#include <cmath>
#include <cstdlib>
#include <ctime>
#include <iostream>
#include <vector>
using namespace std;

int main(int argc, char** argv) {
  int n = (argc > 1) ? atoi(argv[1]) : 10;

  // random cities, the same every run (and the same as tsp_brute.cc)
  srand(1);
  vector<double> x(n), y(n);
  for (int i = 0; i < n; ++i) {
    x[i] = rand() / double(RAND_MAX);
    y[i] = rand() / double(RAND_MAX);
  }
  vector<vector<double>> dist(n, vector<double>(n));
  for (int i = 0; i < n; ++i)
    for (int j = 0; j < n; ++j)
      dist[i][j] = hypot(x[i] - x[j], y[i] - y[j]);

  clock_t start = clock();
  // A set S of cities 1..n-1 is a bit pattern: bit c-1 is set if c is in S.
  // best[S][j]: length of the shortest path that starts at city 0, visits
  // every city in S once and ends at city j (j in S).  prev[S][j]: the city
  // before j on that path.
  int sets = 1 << (n - 1);
  vector<vector<double>> best(sets, vector<double>(n, 1e300));
  vector<vector<int>> prev(sets, vector<int>(n, -1));
  for (int j = 1; j < n; ++j)
    best[1 << (j - 1)][j] = dist[0][j];
  // every subset of S is a smaller number than S, so counting upwards
  // finds the partial solutions for smaller sets first
  for (int S = 1; S < sets; ++S)
    for (int j = 1; j < n; ++j) {
      if (!(S & (1 << (j - 1)))) continue;
      int rest = S & ~(1 << (j - 1));          // S without j
      for (int k = 1; k < n; ++k)              // the last-but-one city
        if (rest & (1 << (k - 1))) {
          double length = best[rest][k] + dist[k][j];
          if (length < best[S][j]) {
            best[S][j] = length;
            prev[S][j] = k;
          }
        }
    }
  // close the tour: back to city 0 from the best last city
  int all = sets - 1, last = 1;
  for (int j = 1; j < n; ++j)
    if (best[all][j] + dist[j][0] < best[all][last] + dist[last][0])
      last = j;
  double length = best[all][last] + dist[last][0];
  double seconds = double(clock() - start) / CLOCKS_PER_SEC;

  // backward pass: follow prev[][] back to city 0
  vector<int> tour;
  for (int S = all, j = last; j > 0; ) {
    tour.insert(tour.begin(), j);
    int k = prev[S][j];
    S &= ~(1 << (j - 1));
    j = k;
  }
  tour.insert(tour.begin(), 0);

  cout << n << " cities: " << seconds << " seconds\nshortest tour has length "
       << length << ":";
  for (int city: tour)
    cout << " " << city;
  cout << "\n";
}
