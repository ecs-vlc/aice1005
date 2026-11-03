/* mp.h: */

#ifndef __MP_H__
#define __MP_H__

#include <iostream>
#include <fstream>
using namespace std;

/* MP: */

class MP: public ofstream {
public:
  MP(string fn, int n=0);
  void draw_graph(int x, int y);
  void preamble();
  void beginfig();
  void endfig();
  void show();
  void close();
  string filename();
  ~MP();
private:
  int n;
  string file_name;
  bool closed;
};


#endif /*  __MP_H__ */
