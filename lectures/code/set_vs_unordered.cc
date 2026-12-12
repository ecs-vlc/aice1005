// set (a balanced tree) against unordered_set (a hash table): time to
// insert n keys and then look each one up, for ints and for strings.
// Notes for the "hashing" lecture.
//   g++ -std=c++17 -O2 set_vs_unordered.cc -o set_vs_unordered
//   ./set_vs_unordered [n]          (default n = 1000000)
#include <chrono>
#include <iostream>
#include <random>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;

template <typename Set, typename T>
double timeIt(const vector<T>& keys) {
  auto t0 = chrono::steady_clock::now();
  Set s;
  for (const T& k : keys) s.insert(k);
  size_t found = 0;
  for (const T& k : keys) found += s.count(k);
  if (found < s.size()) cerr << "lost a key!";  // (also stops the loop being optimised away)
  return chrono::duration<double>(chrono::steady_clock::now() - t0).count();
}

int main(int argc, char* argv[]) {
  int n = argc > 1 ? stoi(argv[1]) : 1000000;
  mt19937 rng(1);
  vector<int> ints(n);
  for (int& x : ints) x = rng();
  vector<string> strs(n);
  for (string& s : strs) s = "key" + to_string(rng());
  cout << "n = " << n << "   insert then find every key\n";
  cout << "ints:    set " << timeIt<set<int>>(ints) << " s, unordered_set "
       << timeIt<unordered_set<int>>(ints) << " s\n";
  cout << "strings: set " << timeIt<set<string>>(strs) << " s, unordered_set "
       << timeIt<unordered_set<string>>(strs) << " s\n";
}
