// Time summing n ints held in a vector and in a singly linked list whose
// nodes are linked in allocation order or in a random order (as they end up
// after many insertions and deletions).  Notes for the "links" lecture.
//   g++ -std=c++17 -O2 list_vs_vector.cc -o list_vs_vector
//   ./list_vs_vector [n]          (default n = 10000000)
#include <algorithm>
#include <chrono>
#include <iostream>
#include <random>
#include <string>
#include <vector>
using namespace std;

struct Node { int value; Node* next; };

template <typename F> double best_ms(F f) {
  double best = 1e30;
  for (int r = 0; r < 5; ++r) {
    auto t0 = chrono::steady_clock::now();
    f();
    auto t1 = chrono::steady_clock::now();
    best = min(best, chrono::duration<double, milli>(t1 - t0).count());
  }
  return best;
}

int main(int argc, char* argv[]) {
  const int n = argc > 1 ? stoi(argv[1]) : 10000000;
  vector<int> v(n);
  for (int i = 0; i < n; ++i) v[i] = i % 7;
  vector<Node*> nodes(n);
  for (int i = 0; i < n; ++i) nodes[i] = new Node{i % 7, nullptr};

  auto link = [&](const vector<int>& order) {
    for (int i = 0; i + 1 < n; ++i) nodes[order[i]]->next = nodes[order[i+1]];
    nodes[order[n-1]]->next = nullptr;
    return nodes[order[0]];
  };
  vector<int> order(n);
  for (int i = 0; i < n; ++i) order[i] = i;

  volatile long sink = 0;
  double tv = best_ms([&]{ long s = 0; for (int x : v) s += x; sink = s; });
  Node* head = link(order);
  double tl = best_ms([&]{ long s = 0; for (Node* p = head; p; p = p->next) s += p->value; sink = s; });
  mt19937 rng(1);
  shuffle(order.begin(), order.end(), rng);
  head = link(order);
  double ts = best_ms([&]{ long s = 0; for (Node* p = head; p; p = p->next) s += p->value; sink = s; });
  cout << "n = " << n << "\n"
       << "vector                   " << tv << " ms\n"
       << "list (allocation order)  " << tl << " ms\n"
       << "list (shuffled)          " << ts << " ms\n";
  for (Node* p : nodes) delete p;
}
