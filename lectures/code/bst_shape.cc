// How the order of insertion shapes a binary search tree.  Inserts n keys
// in random order and in sorted order, and reports the height (number of
// levels) and the average depth of a node, with the time taken.
//   g++ -std=c++17 -O2 bst_shape.cc -o bst_shape
//   ./bst_shape [n]          (default n = 100000)
#include <algorithm>
#include <chrono>
#include <cmath>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;

struct Node {
  int key;
  Node* left = nullptr;
  Node* right = nullptr;
  Node(int k): key(k) {}
};

// insert key and return its depth (the root has depth 0)
int insert(Node*& root, int key) {
  Node** link = &root;
  int depth = 0;
  while (*link != nullptr) {
    link = (key < (*link)->key) ? &(*link)->left : &(*link)->right;
    ++depth;
  }
  *link = new Node(key);
  return depth;
}

void destroy(Node* node) {      // a loop, not recursion: a chain is deep
  vector<Node*> stack = {node};
  while (!stack.empty()) {
    Node* n = stack.back();
    stack.pop_back();
    if (n == nullptr) continue;
    stack.push_back(n->left);
    stack.push_back(n->right);
    delete n;
  }
}

void report(const string& name, const vector<int>& keys) {
  auto t0 = chrono::steady_clock::now();
  Node* root = nullptr;
  long total = 0;
  int height = 0;
  for (int k : keys) {
    int d = insert(root, k);
    total += d;
    height = max(height, d + 1);
  }
  double s = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  cout << name << ": height " << height << ", average depth "
       << double(total)/keys.size() << ", " << s << " s\n";
  destroy(root);
}

int main(int argc, char* argv[]) {
  int n = argc > 1 ? stoi(argv[1]) : 100000;
  vector<int> keys(n);
  iota(keys.begin(), keys.end(), 0);
  cout << "n = " << n << ": log2(n) = " << log2(n) << ", 2 ln(n) = "
       << 2*log(n) << ", 4.31 ln(n) = " << 4.311*log(n) << "\n";
  mt19937 rng(1);
  shuffle(keys.begin(), keys.end(), rng);
  report("random order", keys);
  sort(keys.begin(), keys.end());
  if (n <= 100000)
    report("sorted order", keys);
}
