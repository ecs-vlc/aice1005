#include "ps.h"
#include <util.h>

PS::PS(string fn, double x0, double x1, double y0, double y1, int nn):
  file_name(fn), xmin(x0), xmax(x1), ymin(y0), ymax(y1), n(nn) {}

void PS::beginfig()
{
  current_file_name = file_name + "_" + to_string(n) + ".eps";
  ofstream::open(current_file_name.c_str());
  (*this) << "%!PS-Adobe-3.0 EPSF-3.0\n";
  (*this) << "%%BoundingBox: " << xmin << " ";
  (*this) << ymin << " " << xmax << " " << ymax << "\n\n";
  (*this) << "1 setlinewidth\n";
  (*this) << "/Times-Roman findfont 12 scalefont setfont\n\n";
  (*this) << " /rectangle {\n";
  (*this) << "  /y1 exch def\n";
  (*this) << "  /y0 exch def\n";
  (*this) << "  /x1 exch def\n";
  (*this) << "  /x0 exch def\n";
  (*this) << "  newpath\n";
  (*this) << "  x0 y0 moveto\n";
  (*this) << "  x0 y1 lineto\n";
  (*this) << "  x1 y1 lineto\n";
  (*this) << "  x1 y0 lineto\n";
  (*this) << "  closepath\n";
  (*this) << "} def\n\n";
  (*this) << "/CentreString {\n  /str exch def\n";
  (*this) << "  /y exch def\n  /x exch def\n";
  (*this) << "  x str stringwidth pop 2 div sub y moveto\n";
  (*this) << "  str show\n} def\n\n";
}


void PS::endfig()
{
  ofstream::close();
  n++;
}

void PS::clear()
{
  (*this) << "gsave\n";
  (*this) << "1 setgray\n";
  (*this) << xmin << " " << xmax << " " << ymin << " " << ymax;
  (*this) << " rectangle fill\n";
  (*this) << "grestore \n";
  (*this) << "\n";
}
