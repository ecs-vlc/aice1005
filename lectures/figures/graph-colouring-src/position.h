/* position.h: */

#ifndef __POSITION_H__
#define __POSITION_H__

#include <ostream>
using namespace std;

class Position {
public:
  Position(double x, double y) {xx=x; yy=y;}
  Position() {}
  double x() const {return xx;}
  double y() const {return yy;}
  double norm2() const {return hypot(xx,yy);}
private:
  double xx;
  double yy;
};

double dot(const Position& p1, const Position& p2);
double dist(const Position& p1, const Position& p2);
double dist(const Position& x, const Position& y, const Position& z);

ostream& operator<<(ostream& out, const  Position& p);

#endif /*  __POSITION_H__ */
