// Site percolation on an L x L lattice, using union-find.
//
// Every site starts blocked.  Sites are opened one at a time in a random
// order, and we record how many are open when an open path first joins
// the top row to the bottom row.  Repeating this gives, for each fraction
// of open sites, the probability that the lattice percolates.
//
// Usage:  ./percolation [trials] [L1 L2 ...]
// Prints "L fraction probability" lines, ready to plot, and a summary of
// the mean fraction at which each size first percolates on stderr.
#include <iostream>
#include <vector>
#include <random>
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include "disjointSets.h"
using namespace std;

// opens sites in a random order; returns how many were open when the
// top and bottom rows first became connected
int sitesToPercolate(int L, mt19937& gen) {
  int n = L*L;
  int top = n, bottom = n + 1;        // two extra nodes, joined to the rows
  DisjointSets ds(n + 2);
  vector<bool> open(n, false);
  vector<int> order(n);
  for (int i = 0; i < n; ++i)
    order[i] = i;
  shuffle(order.begin(), order.end(), gen);

  for (int k = 0; k < n; ++k) {
    int site = order[k];
    int r = site / L, c = site % L;
    open[site] = true;
    if (r == 0) ds.unite(site, top);
    if (r == L-1) ds.unite(site, bottom);
    if (r > 0 && open[site - L]) ds.unite(site, site - L);
    if (r < L-1 && open[site + L]) ds.unite(site, site + L);
    if (c > 0 && open[site - 1]) ds.unite(site, site - 1);
    if (c < L-1 && open[site + 1]) ds.unite(site, site + 1);
    if (ds.find(top) == ds.find(bottom))
      return k + 1;
  }
  return n;   // not reached: a fully open lattice percolates
}

int main(int argc, char* argv[]) {
  int trials = argc > 1 ? atoi(argv[1]) : 1000;
  vector<int> sizes;
  for (int a = 2; a < argc; ++a)
    sizes.push_back(atoi(argv[a]));
  if (sizes.empty())
    sizes = {10, 20, 50, 100, 200};

  mt19937 gen(2026);                  // fixed seed: the same results each run
  for (int L: sizes) {
    vector<double> fraction(trials);  // fraction open at percolation
    for (double& f: fraction)
      f = double(sitesToPercolate(L, gen)) / (L*L);
    sort(fraction.begin(), fraction.end());

    // P(percolates when a fraction p is open) = fraction of trials that
    // had percolated by then
    for (int j = 0; j <= 80; ++j) {
      double p = 0.40 + 0.005*j;      // 0.40 to 0.80
      double prob = double(upper_bound(fraction.begin(), fraction.end(), p)
                           - fraction.begin()) / trials;
      cout << L << " " << p << " " << prob << "\n";
    }

    double mean = 0, var = 0;
    for (double f: fraction) mean += f;
    mean /= trials;
    for (double f: fraction) var += (f - mean)*(f - mean);
    var /= trials - 1;
    cerr << "L = " << L << ": mean fraction " << mean
         << " +- " << sqrt(var/trials) << " (spread " << sqrt(var) << ")\n";
  }
}
