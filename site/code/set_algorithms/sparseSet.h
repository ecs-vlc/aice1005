// The sparse set (Briggs and Torczon, 1993): a set of integers 0..n-1 with
// O(1) contains, add, remove and random choice, and iteration in O(size).
#ifndef SPARSESET_H
#define SPARSESET_H

#include <vector>
#include <random>

class SparseSet {
public:
  explicit SparseSet(int n): index(n, -1) {member.reserve(n);}

  int size() const {return member.size();}
  bool empty() const {return member.empty();}
  bool contains(int i) const {return index[i] != -1;}

  bool add(int i) {
    if (contains(i))
      return false;
    index[i] = member.size();
    member.push_back(i);
    return true;
  }

  bool remove(int i) {
    if (!contains(i))
      return false;
    int last = member.back();         // move the last member into i's place
    member[index[i]] = last;
    index[last] = index[i];
    member.pop_back();
    index[i] = -1;
    return true;
  }

  void clear() {                      // O(size), not O(n)
    for (int i: member)
      index[i] = -1;
    member.clear();
  }

  template <typename RNG>
  int randomMember(RNG& gen) const {  // the set must not be empty
    std::uniform_int_distribution<int> pick(0, member.size() - 1);
    return member[pick(gen)];
  }

  auto begin() const {return member.begin();}
  auto end() const {return member.end();}

private:
  std::vector<int> index;    // index[i]: position of i in member, or -1
  std::vector<int> member;   // the members, in no particular order
};

#endif
