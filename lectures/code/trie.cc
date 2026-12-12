// A trie of lower-case words, one child pointer per letter (the "table"
// trie of the lecture).  Reads a word list, then completes prefixes.
// Notes for the "multiway trees" lecture.
//   g++ -std=c++17 -O2 trie.cc -o trie
//   ./trie /usr/share/dict/words algor zebr
#include <cctype>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

struct Node {
  Node* child[26] = {};        // one pointer per letter, all nullptr
  bool isWord = false;         // does a word end here? (the lecture's $)
};

class Trie {
  Node root;
  long nodes = 1;

  static void destroy(Node* n) {
    for (Node* c : n->child)
      if (c != nullptr) destroy(c);
    delete n;
  }

  // every word in the subtree at n, each prefixed by `sofar`
  static void collect(const Node* n, string& sofar, vector<string>& out) {
    if (n->isWord) out.push_back(sofar);
    for (int i = 0; i < 26; ++i)
      if (n->child[i] != nullptr) {
        sofar.push_back('a' + i);
        collect(n->child[i], sofar, out);
        sofar.pop_back();
      }
  }

public:
  Trie() {}
  Trie(const Trie&) = delete;
  Trie& operator=(const Trie&) = delete;
  ~Trie() {
    for (Node* c : root.child)
      if (c != nullptr) destroy(c);
  }

  void insert(const string& word) {    // word: lower-case letters only
    Node* n = &root;
    for (char ch : word) {
      Node*& next = n->child[ch - 'a'];
      if (next == nullptr) { next = new Node; ++nodes; }
      n = next;
    }
    n->isWord = true;
  }

  // the node reached by following prefix, or nullptr
  const Node* find(const string& prefix) const {
    const Node* n = &root;
    for (char ch : prefix) {
      n = n->child[ch - 'a'];
      if (n == nullptr) return nullptr;
    }
    return n;
  }

  bool contains(const string& word) const {
    const Node* n = find(word);
    return n != nullptr && n->isWord;
  }

  vector<string> complete(string prefix) const {
    vector<string> out;
    const Node* n = find(prefix);
    if (n != nullptr) collect(n, prefix, out);
    return out;
  }

  long size() const { return nodes; }
};

bool lowerLetters(const string& w) {
  if (w.empty()) return false;
  for (char ch : w)
    if (ch < 'a' || ch > 'z') return false;
  return true;
}

int main(int argc, char* argv[]) {
  if (argc < 2) { cerr << "usage: trie wordfile [prefix...]\n"; return 1; }
  ifstream in(argv[1]);
  Trie trie;
  long words = 0, letters = 0;
  string w;
  while (in >> w)
    if (lowerLetters(w)) { trie.insert(w); ++words; letters += w.size(); }
  cout << words << " words, " << letters << " letters, " << trie.size()
       << " nodes, " << trie.size()*sizeof(Node)/1e6 << " MB\n";
  for (int i = 2; i < argc; ++i) {
    vector<string> c = trie.complete(argv[i]);
    cout << argv[i] << ": " << c.size() << " completions:";
    for (size_t k = 0; k < c.size() && k < 8; ++k) cout << ' ' << c[k];
    cout << (c.size() > 8 ? " ...\n" : "\n");
  }
}
