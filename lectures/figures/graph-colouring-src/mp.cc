#include "mp.h"
#include <stdlib.h>

MP::MP(string fn, int nn): ofstream(fn.c_str()), n(nn), file_name(fn), closed(false)
{
  (*this) << "verbatimtex
\\documentclass{article}
\\begin{document}
etex

u=1mm;
pair centre[];
numeric weight[];
pair edge[];
%%%%%%%%%%%%%\n";  
}

MP::~MP()
{
  if (!closed)
    close();
}

void MP::close()
{
  (*this) << "end\n";
  ofstream::close();
  closed = true;
}

void MP::preamble()
{
  (*this) << "%%%%%%%%%%%%%%%%%%%%%%%%%%%%
path node[];
for i:=0 upto n-1:
  node[i]:= fullcircle scaled 6u shifted centre[i];
endfor


def drawnode(expr i)=
  draw node[i];
enddef;

def rectangle(expr xl, xu, yl, yu)=
  (xl,yl)--(xl,yu)--(xu,yu)--(xu,yl)--cycle
enddef;

def hideunder(expr p)=
  fill p withcolor white;
enddef;

def edgepath(expr edge)=
  begingroup
    save i,j;
    i := xpart edge;
    j := ypart edge;
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;

def cross(expr i, x, y)=
  path p;%
  p := (-8,-8)--(8,8);
  draw p shifted (centre[i]+(x,y)*u) withpen pencircle scaled 2;
  p := (-8,8)--(8,-8);
  draw p shifted (centre[i]+(x,y)*u) withpen pencircle scaled 2;
enddef;

color yellow;
yellow=(1,1,0);
blue:=(0.02,0.02,1);
\n";
}

void MP::draw_graph(int x, int y)
{
  (*this) << "  for i:=0 upto n-1:\n";
  (*this) << "     draw node[i] shifted (" << x << "u," << y << "u);\n";
  (*this) << "  endfor;\n";
  (*this) << "    for k:=0 upto no_edges-1:\n";
  (*this) << "      draw edgepath(edge[k]) shifted (" << x << "u," << y << "u);\n";
  (*this) << "    endfor;\n";
}


void MP::beginfig()
{
  (*this) << "beginfig(" << n++ << ")\n";
}

void MP::endfig()
{
  (*this) << "draw frame withcolor white;\n";
  (*this) << "endfig;\n";
}

void MP::show()
{
  close();
  string cmd = "/home/apb/bin/mmp " + file_name;
  system(cmd.c_str());
}
