// The n-queens problem by backtracking, as on the slides: place a queen in
// each row in turn, and back up when a row has no legal square.
#include <iostream>
#include <vector>
#include <cstdlib>
using namespace std;

// can a queen go in column col of row row, given queens in rows 0..row-1?
bool legalQueen(int col, int row, const vector<int>& sol) {
  for (int r = 0; r < row; ++r)
    if (sol[r] == col || sol[r] - row + r == col || sol[r] + row - r == col)
      return false;                   // same column, or same diagonal
  return true;
}

// a solution extending queens (one column per row so far), or {} if none
vector<int> nextRow(int noRows, int row, vector<int> queens) {
  if (row == noRows) return queens;
  for (int col = 0; col < noRows; ++col) {
    if (legalQueen(col, row, queens)) {
      queens.push_back(col);
      vector<int> solution = nextRow(noRows, row + 1, queens);
      if (!solution.empty())
        return solution;
      queens.pop_back();              // backtrack
    }
  }
  return {};                          // no solution
}

int main(int argc, char* argv[]) {
  int n = argc > 1 ? atoi(argv[1]) : 8;
  vector<int> sol = nextRow(n, 0, {});
  if (sol.empty()) {
    cout << "no solution for n = " << n << "\n";
    return 0;
  }
  for (int r = 0; r < n; ++r) {
    for (int c = 0; c < n; ++c) cout << (sol[r] == c ? " Q" : " .");
    cout << "\n";
  }
}
