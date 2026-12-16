// The simplex method in dictionary form, for
//     maximise c.x  subject to  A x <= b,  x >= 0,  with b >= 0
// (so x = 0 is a vertex and no phase one is needed).  Each basic variable
// and f are kept as  constant + sum of coefficient * non-basic variable.
//   ./simplex          the chairs-and-tables example, printing each step
//   ./simplex N        the Klee-Minty cube in N dimensions: count pivots
//                      with Dantzig's rule and with Bland's rule
#include <cmath>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <vector>
using namespace std;

struct Dictionary {
  int m, n;                       // m constraints, n original variables
  vector<int> basic, nonbasic;    // variable numbers (0-based; slacks n..n+m-1)
  vector<vector<double>> a;       // basic[i] = b[i] + sum_j a[i][j] * nonbasic[j]
  vector<double> b;
  vector<double> c;               // f = v + sum_j c[j] * nonbasic[j]
  double v = 0;

  Dictionary(const vector<vector<double>>& A, const vector<double>& bb,
             const vector<double>& cc)
      : m(A.size()), n(cc.size()), a(m, vector<double>(cc.size())), b(bb), c(cc) {
    for (int j = 0; j < n; ++j) nonbasic.push_back(j);
    for (int i = 0; i < m; ++i) {
      basic.push_back(n + i);
      for (int j = 0; j < n; ++j) a[i][j] = -A[i][j];
    }
  }

  void print() const {
    auto term = [](double x, int var) {
      cout << (x < 0 ? " - " : " + ") << fabs(x) << " x" << var + 1;
    };
    cout << "  f  = " << v;
    for (int j = 0; j < n; ++j) term(c[j], nonbasic[j]);
    cout << "\n";
    for (int i = 0; i < m; ++i) {
      cout << "  x" << basic[i] + 1 << " = " << b[i];
      for (int j = 0; j < n; ++j) term(a[i][j], nonbasic[j]);
      cout << "\n";
    }
  }

  // one pivot; false when optimal.  bland: choose the lowest-numbered
  // variable that improves f (and break ties in the ratio test the same
  // way); otherwise Dantzig's rule, the largest coefficient
  bool step(bool bland, bool verbose) {
    int e = -1;
    for (int j = 0; j < n; ++j)
      if (c[j] > 1e-12) {
        if (e < 0) e = j;
        else if (bland ? nonbasic[j] < nonbasic[e] : c[j] > c[e]) e = j;
      }
    if (e < 0) return false;                       // no coefficient positive
    int l = -1;
    double limit = INFINITY;
    for (int i = 0; i < m; ++i)
      if (a[i][e] < -1e-12) {                      // x_basic[i] falls as x_e rises
        double t = b[i] / -a[i][e];
        if (t < limit - 1e-12 || (fabs(t - limit) <= 1e-12 && basic[i] < basic[l])) {
          limit = t;
          l = i;
        }
      }
    if (l < 0) { cout << "unbounded\n"; exit(1); }
    if (verbose)
      cout << "x" << nonbasic[e] + 1 << " enters (coefficient " << c[e]
           << "), x" << basic[l] + 1 << " leaves (at x" << nonbasic[e] + 1
           << " = " << limit << ")\n";
    // solve row l for the entering variable ...
    double p = -a[l][e];
    vector<double> row(n);
    for (int j = 0; j < n; ++j) row[j] = a[l][j] / p;
    row[e] = -1 / p;                               // coefficient of the leaving variable
    double rb = b[l] / p;
    // ... and substitute it into every other row and into f
    for (int i = 0; i < m; ++i) {
      if (i == l) continue;
      double t = a[i][e];
      b[i] += t * rb;
      for (int j = 0; j < n; ++j) a[i][j] = (j == e ? 0 : a[i][j]) + t * row[j];
    }
    double t = c[e];
    v += t * rb;
    for (int j = 0; j < n; ++j) c[j] = (j == e ? 0 : c[j]) + t * row[j];
    a[l] = row;
    b[l] = rb;
    swap(basic[l], nonbasic[e]);
    return true;
  }
};

int main(int argc, char** argv) {
  if (argc == 1) {
    Dictionary d({{2, 4}, {3, 2}}, {40, 36}, {30, 50});
    d.print();
    while (d.step(false, true)) d.print();
    cout << "optimal: f = " << d.v << "\n";
    return 0;
  }
  // Klee-Minty: maximise sum_j 2^(N-j) x_j subject to
  //   sum_{j<i} 2^(i-j+1) x_j + x_i <= 5^i  for i = 1..N
  int N = atoi(argv[1]);
  vector<vector<double>> A(N, vector<double>(N, 0));
  vector<double> b(N), c(N);
  for (int i = 0; i < N; ++i) {
    for (int j = 0; j < i; ++j) A[i][j] = pow(2, i - j + 1);
    A[i][i] = 1;
    b[i] = pow(5, i + 1);
    c[i] = pow(2, N - 1 - i);
  }
  for (bool bland: {false, true}) {
    Dictionary d(A, b, c);
    long pivots = 0;
    while (d.step(bland, false)) ++pivots;
    cout << (bland ? "Bland's rule:   " : "Dantzig's rule: ") << pivots
         << " pivots, optimum " << d.v << "\n";
  }
}
