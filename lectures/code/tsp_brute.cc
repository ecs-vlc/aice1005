// Solve the travelling salesperson problem by trying every tour.
// Usage: ./tsp_brute N   (N random cities in the unit square)
// Only use small N: the number of tours is (N-1)!/2.
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <ctime>
#include <iostream>
#include <vector>
using namespace std;

int main(int argc, char** argv) {
  int n = (argc > 1) ? atoi(argv[1]) : 10;

  // random cities, the same every run
  srand(1);
  vector<double> x(n), y(n);
  for (int i = 0; i < n; ++i) {
    x[i] = rand() / double(RAND_MAX);
    y[i] = rand() / double(RAND_MAX);
  }

  // table of distances between cities
  vector<vector<double>> dist(n, vector<double>(n));
  for (int i = 0; i < n; ++i)
    for (int j = 0; j < n; ++j)
      dist[i][j] = hypot(x[i] - x[j], y[i] - y[j]);

  // a tour is an ordering of the cities; city 0 is always first
  vector<int> tour(n);
  for (int i = 0; i < n; ++i)
    tour[i] = i;

  clock_t start = clock();
  vector<int> best = tour;
  double bestLength = 1e300;
  long long count = 0;
  do {
    double length = dist[tour[n-1]][tour[0]];   // back to the start
    for (int i = 1; i < n; ++i)
      length += dist[tour[i-1]][tour[i]];
    if (length < bestLength) {
      bestLength = length;
      best = tour;
    }
    ++count;
  } while (next_permutation(tour.begin() + 1, tour.end()));
  double seconds = double(clock() - start) / CLOCKS_PER_SEC;

  // every tour was tried in both directions
  cout << n << " cities: " << count/2 << " tours in " << seconds
       << " seconds\nshortest tour has length " << bestLength << ":";
  for (int city: best)
    cout << " " << city;
  cout << "\n";
}
