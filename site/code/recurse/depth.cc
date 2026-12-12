// How deep can recursion go?  ./depth n  calls count(n), which recurses n deep
#include <iostream>
#include <string>
using namespace std;

long count(long n) {
  if (n == 0)
    return 0;
  return 1 + count(n - 1);         // not a tail call: the + comes after
}

long count_tail(long n, long sofar) {
  if (n == 0)
    return sofar;
  return count_tail(n - 1, sofar + 1);   // tail call
}

int main(int argc, char* argv[]) {
  long n = stol(argv[1]);
  cout << count(n) << " " << count_tail(n, 0) << endl;
}
