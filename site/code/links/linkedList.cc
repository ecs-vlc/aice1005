#include <iostream>
#include "mylist.h"
using namespace std;

// The stack of the "links" lecture, built on MyList
template <typename T>
class Stack
{
  MyList<T> list;
public:
  void push(const T& obj) {list.add(obj);}

  T top() const {return list.get_head();} // error if empty

  T pop() {
    T tmp = list.get_head();
    list.remove_head();
    return tmp;
  }

  bool empty() const {return list.empty();}
};

int main() {
  MyList<int> list;

  for(int i=0; i<10; ++i) {
    list.add(i*i);
  }

  for(auto pt=list.begin(); pt!=list.end(); ++pt) {
    cout << *pt << ' ';
  }
  cout << endl;

  for(int elem: list) {
    cout << elem << ' ';
  }
  cout << endl;

  Stack<int> stack;
  for(int i=1; i<=5; ++i) {
    stack.push(i);
  }
  while (!stack.empty()) {
    cout << stack.pop() << ' ';
  }
  cout << endl;
  // list still holds its 10 nodes: its destructor deletes them here
}
