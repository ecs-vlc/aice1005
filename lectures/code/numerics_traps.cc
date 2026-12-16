// Traps in floating-point arithmetic, from the numerics lecture.
// Usage: ./numerics_traps
#include <cmath>
#include <cstdio>
#include <initializer_list>
using namespace std;

int main() {
  // 1. decimal fractions are not exact, and addition is not associative
  double a = 0.1, b = 0.2, c = 0.3, big = 1e16;
  printf("1. 0.1 + 0.2 == 0.3 is %s; 0.1 + 0.2 = %.17g\n",
         a + b == c ? "true" : "false", a + b);
  printf("   (0.1 + 0.2) + 0.3 = %.17g,  0.1 + (0.2 + 0.3) = %.17g\n",
         (a + b) + c, a + (b + c));
  printf("   (1e16 + 1) - 1e16 = %g,  (1e16 - 1e16) + 1 = %g\n\n",
         (big + 1.0) - big, (big - big) + 1.0);

  // 2. the order of a sum matters: add 1/k for k = 1..N in single precision
  const int N = 10000000;
  float forward = 0, backward = 0;
  double exact = 0;
  for (int k = 1; k <= N; ++k) forward += 1.0f / k;
  for (int k = N; k >= 1; --k) backward += 1.0f / k;
  for (int k = N; k >= 1; --k) exact += 1.0 / k;
  printf("2. sum of 1/k, k = 1..%d:  float forwards %.6f,  float backwards %.6f,"
         "  double %.6f\n\n", N, forward, backward, exact);

  // 3. finite differences: too small a step loses precision
  printf("3. derivative of sin at 1 by (sin(1+e) - sin(1-e))/(2e):\n");
  for (double e = 1e-2; e > 1e-15; e /= 100) {
    double d = (sin(1 + e) - sin(1 - e)) / (2 * e);
    printf("   e = %.0e   relative error %.1e\n", e, fabs(d - cos(1.0)) / cos(1.0));
  }
  printf("\n");

  // 4. the small root of x^2 + 1e8 x + 1 = 0 (it is close to -1e-8)
  double qa = 1, qb = 1e8, qc = 1;
  double sq = sqrt(qb * qb - 4 * qa * qc);
  double naive = (-qb + sq) / (2 * qa);
  double x1 = (-qb - copysign(sq, qb)) / (2 * qa);    // no cancellation
  double stable = qc / (qa * x1);
  printf("4. small root of x^2 + 1e8 x + 1:  textbook formula %.17g,"
         "  stable %.17g\n\n", naive, stable);

  // 5. bisection against Newton-Raphson for sqrt(2)
  double lo = 1, hi = 2;
  int nb = 0;
  while (hi - lo > 1e-15) {
    double mid = (lo + hi) / 2;
    (mid * mid > 2 ? hi : lo) = mid;
    ++nb;
  }
  // stop when x stops changing: asking for |x*x - 2| below the rounding
  // error of a double would never stop
  double x = 2, previous = 0;
  int nn = 0;
  while (x != previous && nn < 100) { previous = x; x = (x * x + 2) / (2 * x); ++nn; }
  printf("5. sqrt(2) to 15 digits: bisection %d steps, Newton-Raphson %d steps\n\n",
         nb, nn);

  // 6. Euler's method for x'' = 2x' + 3x, x(0) = 1, x'(0) = -1; the exact
  //    solution is exp(-t), but errors excite the growing solution exp(3t)
  printf("6. Euler's method for x'' = 2x' + 3x (exact solution exp(-t)):\n");
  for (double h: {1e-2, 1e-3, 1e-4}) {
    double p = 1, v = -1, t = 0;
    printf("   step %.0e:", h);
    for (int target: {10, 20, 30, 40}) {
      while (t < target - 1e-12) {
        double acc = 2 * v + 3 * p;
        p += h * v;
        v += h * acc;
        t += h;
      }
      printf("  x(%d) = %.2e", target, p);
    }
    printf("\n");
  }
  printf("   exact:      ");
  for (int target: {10, 20, 30, 40}) printf("  x(%d) = %.2e", target, exp(-target));
  printf("\n");
}
