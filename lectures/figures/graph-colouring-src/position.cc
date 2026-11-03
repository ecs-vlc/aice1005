#include "position.h"


/* Position: */


Position operator+(const Position& p1, const Position& p2)
{
  return Position(p1.x()+p2.x(), p1.y()+p2.y());
}

Position operator-(const Position& p1, const Position& p2)
{
  return Position(p1.x()-p2.x(), p1.y()-p2.y());
}

Position operator*(double z, Position& p)
{
  return Position(z*p.x(), z*p.y());
}


double dist(const Position& p1, const Position& p2)
{
  return (p1-p2).norm2();
}


double dot(const Position& p1, const Position& p2)
{
  return p1.x()*p2.x()+p1.y()*p2.y();
}

ostream& operator<<(ostream& out, const  Position& p)
{
  out << '(' << p.x() << ',' << p.y() << ')';
  return out;
}

double dist(const Position& x, const Position& y, const Position& z)
{
  Position w=y-x;
  double t = dot(w,z-x)/dot(w,w);
  if (t<0.0 || t>1.0)
    return 10000;
  return (x+t*w-z).norm2();
}

