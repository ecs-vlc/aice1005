// How good is a hash function?  Hashes every word of a word list into a
// table of 2^18 slots with three functions and reports how evenly they
// spread.  Notes for the "hashing" lecture.
//   g++ -std=c++17 -O2 hash_quality.cc -o hash_quality
//   ./hash_quality /usr/share/dict/words
#include <algorithm>
#include <fstream>
#include <functional>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

// add up the letters: anagrams collide, and the sums are small
unsigned long long sumOfLetters(const string& s) {
  unsigned long long result = 0;
  for (char ch : s) result += static_cast<unsigned char>(ch);
  return result;
}

// the lecture's function
unsigned long long hashString(const string& s) {
  unsigned long long result = 12345;
  for (char ch : s) result = 127*result + static_cast<unsigned char>(ch);
  return result;
}

template <typename H>
void report(const string& name, const vector<string>& words, H h) {
  const size_t slots = 1 << 18;
  vector<int> count(slots, 0);
  for (const string& w : words) ++count[h(w) % slots];
  int used = 0, longest = 0;
  for (int c : count) { if (c > 0) ++used; longest = max(longest, c); }
  cout << name << ": " << used << " slots used, longest chain " << longest
       << ", average chain (of used slots) " << double(words.size())/used << "\n";
}

int main(int argc, char* argv[]) {
  if (argc < 2) { cerr << "usage: hash_quality wordfile\n"; return 1; }
  ifstream in(argv[1]);
  vector<string> words;
  string w;
  while (in >> w) words.push_back(w);
  cout << words.size() << " words, " << (1 << 18) << " slots\n";
  report("sum of letters", words, sumOfLetters);
  report("hashString    ", words, hashString);
  report("std::hash     ", words, hash<string>());
}
