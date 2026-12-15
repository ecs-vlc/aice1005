// Edit distance by dynamic programming.  Inserting or deleting a letter
// costs 1, a match costs 0 and a substitution costs SUB.  With SUB = 2 a
// substitution is no cheaper than a deletion plus an insertion, which is
// the lecture's figure (it has no substitution edges).  With SUB = 1 this is
// the Levenshtein distance.
// Usage: ./edit_distance [A B [SUB]]   (default: ACAATTC AGCAATC 1)
#include <algorithm>
#include <iomanip>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

int main(int argc, char** argv) {
  string a = (argc > 2) ? argv[1] : "ACAATTC";
  string b = (argc > 2) ? argv[2] : "AGCAATC";
  int sub = (argc > 3) ? stoi(argv[3]) : 1;
  int m = a.size(), n = b.size();

  // d[i][j]: the edit distance between the first i letters of a and the
  // first j letters of b
  vector<vector<int>> d(m + 1, vector<int>(n + 1));
  for (int i = 0; i <= m; ++i) d[i][0] = i;      // delete them all
  for (int j = 0; j <= n; ++j) d[0][j] = j;      // insert them all
  for (int i = 1; i <= m; ++i)
    for (int j = 1; j <= n; ++j)
      d[i][j] = min({d[i-1][j] + 1,              // delete a[i-1]
                     d[i][j-1] + 1,              // insert b[j-1]
                     d[i-1][j-1] + (a[i-1] == b[j-1] ? 0 : sub)});

  cout << "    ";
  for (char c: b) cout << setw(3) << c;
  cout << "\n";
  for (int i = 0; i <= m; ++i) {
    cout << (i > 0 ? a[i-1] : ' ');
    for (int j = 0; j <= n; ++j) cout << setw(3) << d[i][j];
    cout << "\n";
  }
  cout << "edit distance " << d[m][n] << "\n";

  // backward pass: rebuild one optimal sequence of edits
  string top, bottom;
  for (int i = m, j = n; i > 0 || j > 0; ) {
    if (i > 0 && j > 0 &&
        d[i][j] == d[i-1][j-1] + (a[i-1] == b[j-1] ? 0 : sub)) {
      top = a[--i] + top;
      bottom = b[--j] + bottom;
    } else if (i > 0 && d[i][j] == d[i-1][j] + 1) {
      top = a[--i] + top;
      bottom = '-' + bottom;
    } else {
      top = '-' + top;
      bottom = b[--j] + bottom;
    }
  }
  cout << top << "\n" << bottom << "\n";
}
