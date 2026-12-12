// Plain binary search tree against AVL tree (and std::set, a red-black
// tree): height, average depth and time to insert n keys, in random and in
// sorted order.  Notes for the "balanced trees" lecture.
//   g++ -std=c++17 -O2 avl_vs_bst.cc -o avl_vs_bst
//   ./avl_vs_bst [n]          (default n = 1000000)
#include <algorithm>
#include <chrono>
#include <cmath>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <string>
#include <vector>
using namespace std;

struct Node {
  int key;
  int height = 1;              // number of levels in this subtree
  Node* left = nullptr;
  Node* right = nullptr;
  Node(int k): key(k) {}
};

int height(Node* n) { return n == nullptr ? 0 : n->height; }
void update(Node* n) { n->height = 1 + max(height(n->left), height(n->right)); }
int balance(Node* n) { return height(n->left) - height(n->right); }

Node* rotateLeft(Node* e) {     // returns the new root of this subtree
  Node* r = e->right;
  e->right = r->left;
  r->left = e;
  update(e);
  update(r);
  return r;
}

Node* rotateRight(Node* e) {
  Node* l = e->left;
  e->left = l->right;
  l->right = e;
  update(e);
  update(l);
  return l;
}

// insert key below n (recursively) and return the new root of the subtree
Node* avlInsert(Node* n, int key) {
  if (n == nullptr) return new Node(key);
  if (key < n->key) n->left = avlInsert(n->left, key);
  else if (key > n->key) n->right = avlInsert(n->right, key);
  else return n;
  update(n);
  int b = balance(n);
  if (b == 2) {                               // left side too high
    if (key > n->left->key) n->left = rotateLeft(n->left);
    return rotateRight(n);
  }
  if (b == -2) {                              // right side too high
    if (key < n->right->key) n->right = rotateRight(n->right);
    return rotateLeft(n);
  }
  return n;
}

// a plain binary search tree insert, with a loop (a chain is very deep)
Node* bstInsert(Node* root, int key) {
  Node* n = new Node(key);
  if (root == nullptr) return n;
  Node* current = root;
  while (true) {
    Node*& next = (key < current->key) ? current->left : current->right;
    if (next == nullptr) { next = n; return root; }
    current = next;
  }
}

// the height and total depth, without recursion
void shape(Node* root, int& h, long& totalDepth) {
  h = 0; totalDepth = 0;
  vector<pair<Node*, int>> stack;
  if (root) stack.push_back({root, 0});
  while (!stack.empty()) {
    auto [n, d] = stack.back();
    stack.pop_back();
    h = max(h, d + 1);
    totalDepth += d;
    if (n->left) stack.push_back({n->left, d + 1});
    if (n->right) stack.push_back({n->right, d + 1});
  }
}

void destroy(Node* root) {
  vector<Node*> stack;
  if (root) stack.push_back(root);
  while (!stack.empty()) {
    Node* n = stack.back(); stack.pop_back();
    if (n->left) stack.push_back(n->left);
    if (n->right) stack.push_back(n->right);
    delete n;
  }
}

template <typename F>
void run(const string& name, const vector<int>& keys, F insert) {
  auto t0 = chrono::steady_clock::now();
  Node* root = nullptr;
  for (int k : keys) root = insert(root, k);
  double s = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  int h; long total;
  shape(root, h, total);
  cout << "  " << name << ": height " << h << ", average depth "
       << double(total)/keys.size() << ", " << s << " s\n";
  destroy(root);
}

int main(int argc, char* argv[]) {
  int n = argc > 1 ? stoi(argv[1]) : 1000000;
  vector<int> keys(n);
  iota(keys.begin(), keys.end(), 0);
  mt19937 rng(1);
  shuffle(keys.begin(), keys.end(), rng);
  cout << "n = " << n << ", log2(n) = " << log2(n) << "\nrandom order\n";
  run("plain BST", keys, bstInsert);
  run("AVL tree ", keys, avlInsert);
  auto t0 = chrono::steady_clock::now();
  { set<int> s(keys.begin(), keys.end()); }
  cout << "  std::set : " << chrono::duration<double>(chrono::steady_clock::now() - t0).count() << " s\n";
  sort(keys.begin(), keys.end());
  cout << "sorted order\n";
  if (n <= 100000) run("plain BST", keys, bstInsert);
  run("AVL tree ", keys, avlInsert);
}
