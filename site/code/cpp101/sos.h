// Second order statistics: the mean, the variance and the estimated error
// in the mean, updated one value at a time.  This is the class in the
// "C++ 101" lecture.
//
//   Sos stats;
//   stats += 3.2;                  // or stats.add(3.2)
//   cout << stats.mean() << " " << stats.error() << endl;
//   cout << stats << endl;         // prints the mean and the error
#ifndef SOS_H
#define SOS_H

#include <iostream>

class Sos {
private:
  int n;        // number of values added
  double mu;    // their mean
  double Q;     // sum of squared differences from the mean

public:
  Sos();
  void add(double x);
  void add(const Sos& rhs);   // combine with the values in another Sos
  Sos& operator+=(double x) { add(x); return *this; }
  Sos& operator+=(const Sos& rhs) { add(rhs); return *this; }
  int count() const { return n; }
  double mean() const;
  double var() const;         // unbiased estimate of the variance
  double error() const;       // estimated error in the mean
};

std::ostream& operator<<(std::ostream& out, const Sos& s);

#endif
