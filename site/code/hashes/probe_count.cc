// Linear probing: the average number of probes for a successful search,
// measured, against Knuth's formula (1 + 1/(1 - load))/2.
//   g++ -std=c++17 -O2 probe_count.cc -o probe_count
#include <iostream>
#include <random>
#include <vector>
using namespace std;

int main() {
  const int m = 1 << 20;                 // table size
  mt19937_64 rng(1);
  for (double load : {0.25, 0.5, 0.75, 0.9}) {
    vector<long long> table(m, -1);      // -1: empty
    int n = int(load*m);
    long long probes = 0;
    for (int i = 0; i < n; ++i) {
      long long key = rng() >> 1;
      int slot = key % m, k = 1;         // k: probes to place it, which is
      while (table[slot] != -1) {        // also the cost of finding it later
        slot = (slot + 1) % m;
        ++k;
      }
      table[slot] = key;
      probes += k;
    }
    cout << "load " << load << ": measured " << double(probes)/n
         << ", formula " << 0.5*(1 + 1/(1 - load)) << "\n";
  }
}
