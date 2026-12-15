// Three heuristics for the travelling salesperson problem:
//   nearest neighbour  (a greedy constructive algorithm)
//   2-opt descent      (neighbourhood search: reverse a stretch of the tour
//                       while that shortens it), from many random starts
//   simulated annealing with the same 2-opt moves
// The cities are the same as in tsp_brute.cc and held_karp.cc, so for small
// N you can compare with the exact answer.
// Usage: ./tsp_heuristics N   (N random cities in the unit square)
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <ctime>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;

int n;
vector<vector<double>> dist;

double tourLength(const vector<int>& t) {
  double len = 0;
  for (int i = 0; i < n; ++i) len += dist[t[i]][t[(i + 1) % n]];
  return len;
}

vector<int> nearestNeighbour() {
  vector<int> tour = {0};
  vector<bool> used(n, false);
  used[0] = true;
  while (int(tour.size()) < n) {
    int last = tour.back(), next = -1;
    for (int j = 0; j < n; ++j)
      if (!used[j] && (next < 0 || dist[last][j] < dist[last][next])) next = j;
    tour.push_back(next);
    used[next] = true;
  }
  return tour;
}

// change in length from reversing t[i+1..j]: edges (a,b) and (c,d) become
// (a,c) and (b,d)
double gain(const vector<int>& t, int i, int j) {
  int a = t[i], b = t[i + 1], c = t[j], d = t[(j + 1) % n];
  return dist[a][c] + dist[b][d] - dist[a][b] - dist[c][d];
}

void twoOpt(vector<int>& t) {            // descent: stop at a local optimum
  bool improved = true;
  while (improved) {
    improved = false;
    for (int i = 0; i < n - 1; ++i)
      for (int j = i + 2; j < n; ++j) {
        if (i == 0 && j == n - 1) continue;    // the same two edges
        if (gain(t, i, j) < -1e-12) {
          reverse(t.begin() + i + 1, t.begin() + j + 1);
          improved = true;
        }
      }
  }
}

vector<int> anneal(mt19937& rng, long steps) {
  vector<int> t(n);
  iota(t.begin(), t.end(), 0);
  shuffle(t.begin() + 1, t.end(), rng);
  uniform_int_distribution<int> pick(0, n - 1);
  uniform_real_distribution<double> u(0, 1);
  double len = tourLength(t);
  vector<int> best = t;
  double bestLen = len;
  // the inverse temperature rises geometrically from betaStart to betaEnd
  double betaStart = 1.0 * n, betaEnd = 2000.0 * n;
  for (long s = 0; s < steps; ++s) {
    double beta = betaStart * pow(betaEnd / betaStart, double(s) / steps);
    int i = pick(rng), j = pick(rng);
    if (i > j) swap(i, j);
    if (j < i + 2 || (i == 0 && j == n - 1)) continue;
    double dE = gain(t, i, j);
    if (dE < 0 || u(rng) < exp(-beta * dE)) {     // Metropolis rule
      reverse(t.begin() + i + 1, t.begin() + j + 1);
      len += dE;
      if (len < bestLen) { bestLen = len; best = t; }
    }
  }
  return best;
}

int main(int argc, char** argv) {
  n = (argc > 1) ? atoi(argv[1]) : 50;

  // random cities, the same every run (and the same as tsp_brute.cc)
  srand(1);
  vector<double> x(n), y(n);
  for (int i = 0; i < n; ++i) {
    x[i] = rand() / double(RAND_MAX);
    y[i] = rand() / double(RAND_MAX);
  }
  dist.assign(n, vector<double>(n));
  for (int i = 0; i < n; ++i)
    for (int j = 0; j < n; ++j)
      dist[i][j] = hypot(x[i] - x[j], y[i] - y[j]);

  mt19937 rng(2026);
  cout.precision(4);

  clock_t start = clock();
  vector<int> nn = nearestNeighbour();
  cout << "nearest neighbour:        " << tourLength(nn) << "  ("
       << double(clock() - start) / CLOCKS_PER_SEC << " s)\n";

  start = clock();
  twoOpt(nn);
  cout << "nearest neighbour + 2-opt: " << tourLength(nn) << "  ("
       << double(clock() - start) / CLOCKS_PER_SEC << " s)\n";

  start = clock();
  double best = 1e300, worst = 0;
  int restarts = 100;
  for (int r = 0; r < restarts; ++r) {
    vector<int> t(n);
    iota(t.begin(), t.end(), 0);
    shuffle(t.begin() + 1, t.end(), rng);
    twoOpt(t);
    best = min(best, tourLength(t));
    worst = max(worst, tourLength(t));
  }
  cout << "2-opt from " << restarts << " random starts: best " << best
       << ", worst " << worst << "  ("
       << double(clock() - start) / CLOCKS_PER_SEC << " s)\n";

  start = clock();
  vector<int> sa = anneal(rng, 200000L * n);
  cout << "simulated annealing:      " << tourLength(sa) << "  ("
       << double(clock() - start) / CLOCKS_PER_SEC << " s)\n";
}
