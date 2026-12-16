// Solve a small linear program in normal form,
//     maximise c.x  subject to  A x = b,  x >= 0,
// by trying every basic solution: choose m of the n variables to be
// "basic", set the rest to zero, and solve the m equations for the basic
// ones.  The feasible basic solutions (all x >= 0) are the vertices of the
// feasible region, and the best of them is optimal.  This takes C(n,m)
// solves, which is fine here and hopeless for big problems: the simplex
// method (next lecture) visits only a few vertices.
//
// The example: a workshop makes chairs (x1) and tables (x2) for a profit
// of 30 and 50.  A chair needs 2 units of wood and 3 hours of work, a
// table 4 units and 2 hours; there are 40 units and 36 hours.  The slack
// variables x3 and x4 are the unused wood and hours:
//     2 x1 + 4 x2 + x3      = 40
//     3 x1 + 2 x2      + x4 = 36
#include <cmath>
#include <iomanip>
#include <iostream>
#include <vector>
using namespace std;

using Matrix = vector<vector<double>>;

// Solve M y = r by Gaussian elimination with partial pivoting; false if M
// is singular (these columns don't give a basis)
bool solve(Matrix M, vector<double> r, vector<double>& y) {
  int m = M.size();
  for (int col = 0; col < m; ++col) {
    int piv = col;
    for (int i = col + 1; i < m; ++i)
      if (fabs(M[i][col]) > fabs(M[piv][col])) piv = i;
    if (fabs(M[piv][col]) < 1e-12) return false;
    swap(M[col], M[piv]);
    swap(r[col], r[piv]);
    for (int i = col + 1; i < m; ++i) {
      double f = M[i][col] / M[col][col];
      for (int j = col; j < m; ++j) M[i][j] -= f * M[col][j];
      r[i] -= f * r[col];
    }
  }
  y.assign(m, 0);
  for (int i = m - 1; i >= 0; --i) {
    double s = r[i];
    for (int j = i + 1; j < m; ++j) s -= M[i][j] * y[j];
    y[i] = s / M[i][i];
  }
  return true;
}

int main() {
  vector<double> c = {30, 50, 0, 0};
  Matrix A = {{2, 4, 1, 0},
              {3, 2, 0, 1}};
  vector<double> b = {40, 36};
  int m = A.size(), n = c.size();

  vector<double> best;
  double bestValue = -INFINITY;
  int bases = 0, feasible = 0;
  // each subset of m columns, as a bit pattern with m bits set
  for (int S = 0; S < (1 << n); ++S) {
    if (__builtin_popcount(S) != m) continue;
    ++bases;
    vector<int> cols;
    for (int j = 0; j < n; ++j) if (S >> j & 1) cols.push_back(j);
    Matrix M(m, vector<double>(m));
    for (int i = 0; i < m; ++i)
      for (int k = 0; k < m; ++k) M[i][k] = A[i][cols[k]];
    vector<double> y, x(n, 0.0);
    cout << "basic variables";
    for (int j: cols) cout << " x" << j + 1;
    if (!solve(M, b, y)) { cout << ": no solution\n"; continue; }
    for (int k = 0; k < m; ++k) x[cols[k]] = y[k];
    bool ok = true;
    for (double v: x) if (v < -1e-9) ok = false;
    double value = 0;
    for (int j = 0; j < n; ++j) value += c[j] * x[j];
    cout << ":  x = (";
    for (int j = 0; j < n; ++j) cout << (j ? ", " : "") << x[j];
    cout << ")  " << (ok ? "feasible" : "infeasible");
    if (ok) {
      cout << ", profit " << value;
      ++feasible;
      if (value > bestValue) { bestValue = value; best = x; }
    }
    cout << "\n";
  }
  cout << bases << " bases, " << feasible << " of them feasible (vertices)\n";
  cout << "best: chairs " << best[0] << ", tables " << best[1]
       << ", profit " << bestValue << "\n";

  // how many bases a bigger problem would have
  for (int N: {20, 40, 80}) {
    double count = 1;                       // C(N, N/2)
    for (int k = 1; k <= N / 2; ++k) count = count * (N / 2 + k) / k;
    cout << "n = " << N << ", m = " << N / 2 << ": " << count << " bases\n";
  }
}
