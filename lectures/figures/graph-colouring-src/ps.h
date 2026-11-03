/* ps.h: */

#ifndef __PS_H__
#define __PS_H__

#include <ostream>
#include <fstream>

using namespace std;

/* PS: */

class PS: public ofstream {
public:
  PS(string fn, double x0, double x1, double y0, double y1, int n=0);
  void beginfig();
  void endfig();
  void clear();
  string filename() {return current_file_name;}
private:
  int n;
  string file_name;
  string current_file_name;
  double xmin;
  double xmax;
  double ymin;
  double ymax;
};


#endif /*  __PS_H__ */
