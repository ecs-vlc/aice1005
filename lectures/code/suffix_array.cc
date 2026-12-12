// A suffix array: the starting positions of all the suffixes of a text, in
// sorted order.  It does most of what a suffix tree does in 4 bytes per
// letter.  Builds it by plain sorting, counts the occurrences of some
// words, and finds the longest repeated substring.  Notes for the
// "multiway trees" lecture.
//   g++ -std=c++17 -O2 suffix_array.cc -o suffix_array
//   ./suffix_array book.txt word1 word2 ...
#include <algorithm>
#include <chrono>
#include <fstream>
#include <iostream>
#include <iterator>
#include <string>
#include <string_view>
#include <vector>
using namespace std;

int main(int argc, char* argv[]) {
  if (argc < 2) { cerr << "usage: suffix_array textfile [word...]\n"; return 1; }
  ifstream in(argv[1], ios::binary);
  string text((istreambuf_iterator<char>(in)), istreambuf_iterator<char>());
  string_view t(text);
  int n = text.size();

  auto t0 = chrono::steady_clock::now();
  vector<int> sa(n);
  for (int i = 0; i < n; ++i) sa[i] = i;
  // sort the suffixes; t.substr(i) is a view, so nothing is copied
  sort(sa.begin(), sa.end(),
       [&](int a, int b) { return t.substr(a) < t.substr(b); });
  double s = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  cout << n << " letters; suffix array built in " << s << " s\n";

  // every occurrence of q starts a suffix, and those suffixes are next to
  // each other in sorted order: two binary searches find them all
  for (int k = 2; k < argc; ++k) {
    string_view q(argv[k]);
    auto lo = lower_bound(sa.begin(), sa.end(), q,
        [&](int a, string_view x) { return t.substr(a, x.size()) < x; });
    auto hi = upper_bound(lo, sa.end(), q,
        [&](string_view x, int a) { return x < t.substr(a, x.size()); });
    cout << "\"" << q << "\" occurs " << (hi - lo) << " times\n";
  }

  // the longest repeated substring is the longest common prefix of two
  // suffixes that are next to each other in sorted order
  int best = 0, where = 0;
  for (int i = 0; i + 1 < n; ++i) {
    int a = sa[i], b = sa[i + 1], len = 0;
    while (a + len < n && b + len < n && text[a + len] == text[b + len]) ++len;
    if (len > best) { best = len; where = a; }
  }
  string rep = text.substr(where, min(best, 80));
  replace(rep.begin(), rep.end(), '\n', ' ');
  cout << "longest repeated substring (" << best << " letters): \""
       << rep << (best > 80 ? "..." : "") << "\"\n";
}
