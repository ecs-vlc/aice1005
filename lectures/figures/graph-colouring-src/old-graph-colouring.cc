/* Time sort */

#include <math.h>
#include <stdlib.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <args.h>
#include <test.h>
#include <my_random.h>
#include <fstream>
#include <queue>
#include "mp.h"
#include "position.h"
using namespace std;


/* Frame: */

class Frame {
public:
  Frame(double x0, double x1, double y1, double y2, double dd)
  {xmin=x0; xmax=x1, ymin=y1, ymax=y2, d=dd;}
  double xmin, xmax, ymin, ymax, d;
};

ostream& operator<<(ostream& out, const Frame& f)
{
  out << "path frame;\n";
  out << "frame:= (" << f.xmin-f.d << "u," << f.ymin-f.d << "u)";
  out << "--(" << f.xmin-f.d << "u," << f.ymax+f.d << "u)";
  out << "--(" << f.xmax+f.d << "u," << f.ymax+f.d << "u)";
  out << "--(" << f.xmax+f.d << "u," << f.ymin-f.d << "u)--cycle;\n";
  return out;
}

Position randPos(const Frame& f)
{
  return Position((f.xmax-f.xmin)*drand()+f.xmin,
		  (f.ymax-f.ymin)*drand()+f.ymin);
}


/* Graph: */

class Graph {
public:
  Graph(int n, double p, const Frame& f);
  unsigned int size() const {return position.size();}
  Position centre(int n) const {return position[n];}
  int edge_no(int n) const {return edges[n].size();}
  int edge(int n, int k) const {return edges[n][k];}
private:
  vector< vector<int> > edges;
  vector<Position> position;
};

Graph::Graph(int n, double p, const Frame& f): edges(n), position(n)
{
  for(unsigned int i=0; i<n; i++) {
    bool found;
    do {
      position[i] = randPos(f);
      found = true;
      for(unsigned int j=0; j<i; j++) {
	if (dist(position[i],position[j])<2*f.d) {
	  found = false;
	  break;
	}
      }
      //      cerr << i << " " << found << " " << position[i] << endl;
    } while (!found);
  }

  for(unsigned int i=0; i<n-1; i++) {
    for(unsigned int j=i+1; j<n; j++) {
      if (drand()<p) {
	bool ok = true;;
	for(unsigned int k=0; k<n; k++) {
	  if (k==i || k==j)
	    continue;
	  if (dist(position[i],position[j],position[k])<1.5*f.d){
	    ok = false;
	    break;
	  }
	}
	if (ok) {
	  edges[i].push_back(j);
	  edges[j].push_back(i);
	}
      }
    }
  }
}

ostream& operator<<(ostream& out, const Graph g)
{

  out << "n:=" << g.size() << ";\n";
  out << "% Positions\n";
  for(unsigned int i=0; i<g.size(); i++) {
    out << "centre[" << i << "]:=" << g.centre(i) << "*u;\n";
  }

  out << "% Edges\n";
  int edgecnt = 0;
  for(unsigned int i=0; i<g.size(); i++) {
    for(unsigned int k=0; k<g.edge_no(i); k++) {
      if (g.edge(i,k)>i) {
	out << "edge[" << edgecnt << "]:=";
	out << '(' << i << ',' << g.edge(i,k) << ");\n";
	edgecnt++;
      }
    }
  }
  out << "no_edges:=" << edgecnt << ";\n";
}

/* Edge: */

class Edge {
public:
  Edge(int n1, int n2, double w): node1(n1), node2(n2), weight(w) {}
  Edge() {}
  int node1;
  int node2;
  double weight;
};


void drawedge(ostream& out, int i, int j)
{
  out << "draw edgepath((" << i << ',' << j;
  out << ")) withpen pencircle scaled 3 withcolor red;\n";
}

void drawnodes(ostream& out, const vector<int>& colouring)
{
  char* colours[]={"red", "green", "blue", "(green+blue)"};

  for(unsigned int i=0; i<colouring.size(); i++) {
    out << "fill node[" << i << "] withcolor ";
    out << colours[colouring[i]] << ";\n";
    out << "draw node[" << i << "];\n";    
  }
}


int drawcosts(ostream& out, const vector<int>& colouring, const Graph& g)
{
  int cnt=0;
  for(unsigned int i=0; i<g.size(); i++) {
    for(unsigned int j=0; j<g.edge_no(i); j++) {
      int k = g.edge(i,j);
      if (k>i)
	break;
      if (colouring[i]==colouring[k]) {
	cnt++;
	drawedge(out, i, k);
      }
    }
  }
  return cnt;
}

int main(int argc, char *argv[])
{
  int n = 20;
  int seed = 11231;
  double p = 0.89;

  ArgReader ar;
  ar.set(n, "-n", "number of vertices");
  ar.set(p, "-p", "probability of edge");
  ar.set(seed, "-seed", "random seed");
  ar.read(argc, argv);

  srand(seed);

  Frame f(0,130,0,70,7);
  Frame f1(0,130,-10,70,7);

  Graph g(n,p,f);

  vector<int> colouring(n);
  for(unsigned int i=0; i<n; i++) {
    colouring[i] = nrand(4);
  }

  MP out("GraphClouring.mp");
  out << f1 << g;
  out.preamble();
  out.beginfig();
  out.draw_graph(0,0);
  drawnodes(out, colouring);
  out.endfig();
  out.beginfig();
  int cost = drawcosts(out, colouring, g);
  out << "label(\"cost=" << cost << "\" infont defaultfont scaled 2, (65u,-6u));\n";
  out.endfig();
  out.show();
}
  
