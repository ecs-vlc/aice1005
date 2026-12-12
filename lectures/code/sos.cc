#include "sos.h"
#include <cassert>
#include <cmath>

Sos::Sos() {n=0; mu=0.0; Q=0.0;}

void Sos::add(double x) {
  double delta = (x - mu)/(n+1.0);
  Q += n*delta*(x - mu);
  mu += delta;
  n++;
}

// Chan, Golub and LeVeque's formula for combining two sets of statistics
void Sos::add(const Sos& rhs) {
  if (rhs.n == 0)
    return;
  double total = n + rhs.n;
  double diff = rhs.mu - mu;
  mu += rhs.n*diff/total;
  Q += rhs.Q + n*rhs.n*diff*diff/total;
  n += rhs.n;
}

double Sos::mean() const {return mu;}

double Sos::var() const {
  assert(n > 1);          // the variance needs at least two values
  return Q/(n-1.0);
}

double Sos::error() const {
  return std::sqrt(var()/n);
}

std::ostream& operator<<(std::ostream& out, const Sos& s) {
  out << s.mean() << " " << s.error();
  return out;
}
