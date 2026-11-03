/* Time sort */

#include <math.h>
#include <stdlib.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <args.h>
#include <test.h>
#include <my_random.h>
#include <sos.h>
#include <fstream>
#include <queue>
#include "ps.h"
#include "position.h"
using namespace std;


/* Frame: */

class Frame {
public:
  Frame(double x0, double x1, double y1, double y2, double dd)
  {xmin=x0; xmax=x1, ymin=y1, ymax=y2, d=dd;}
  double xmin, xmax, ymin, ymax, d;
};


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
  out << "/red [1 0 0] def
/green [0 1 0] def
/blue [0 0 1] def
/yellow [1 1 0] def

0.5 setlinewidth
/DoCircle { aload pop /col exch def aload pop 5 0
     360 arc gsave  col aload pop setrgbcolor fill grestore stroke} def
/DoLine {
aload
pop
/y1 exch def
/x1 exch def
aload
pop
/y2 exch def
/x2 exch def
/dx x2 x1 sub def
/dy y2 y1 sub def
/const 5 dx dx mul dy dy mul add sqrt div def
/dx dx const mul def
/dy dy const mul def
x1 dx add y1 dy add moveto
x2 dx sub y2 dy sub lineto
stroke
} def
\n";

  out << "\n% Positions\n";
  for(unsigned int i=0; i<g.size(); i++) {
    out << "/node" << i << " [" << g.centre(i).x();
    out << " " << g.centre(i).y() << "] def\n";
  }

  out << "\n% Edges\n/edges [";
  int edgecnt = 0;
  for(unsigned int i=0; i<g.size(); i++) {
    for(unsigned int k=0; k<g.edge_no(i); k++) {
      if (g.edge(i,k)>i) {
	out << "[node" << i << " node" << g.edge(i,k) << "] ";
	edgecnt++;
      }
    }
  }
  out << "] def\n";
  out << "/drawgraph {edges {aload pop DoLine} forall} def\n\n";
}

void preamble(ostream& out, double x, double y, double dx, double dy)
{
  out << "/label {\n";
  out << "  gsave\n";  
  out << "  " << x << " " << x+dx << " " << y << " " << y+dy;
  out << " rectangle 1 setgray fill\n";
  out << " 0 setgray fill\n";
  out << "  " << x << " " << (y+3) << " moveto\n  show\n";
  out << "  grestore\n";  
  out << "} def\n\n";  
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

void drawgraph(ostream& out, int x, int y)
{
  out << "gsave\n";
  out << "newpath\n";
  out << x << " " << y << " translate\n";
  out << "drawgraph\n";
  out << "grestore\n";
}

void drawedge(ostream& out, int i, int j, int x, int y)
{
  out << "gsave\n";
  out << x << " " << y << " translate\n";
  out << "1.5 setlinewidth\n";
  out << "1 0 0 setrgbcolor\n";
  out << "node" << i << " node" << j;
  out << " DoLine\n";
  out << "grestore\n";
}

void drawnodes(ostream& out, const vector<int>& colouring, int x, int y)
{
  char* colours[]={"red", "green", "blue", "yellow"};

  out << "gsave\n";
  out << "newpath\n";
  out << x << " " << y << " translate\n";
  out << "[";
  for(unsigned int i=0; i<colouring.size(); i++) {
    out << "[node" << i << " " << colours[colouring[i]] << "] ";
  }
  out << "] {DoCircle} forall\n";
  out << "grestore\n";
}




void highlightnode(ostream& out, int i, int x, int y)
{
  out << "gsave\n";
  out << "newpath\n";
  out << "node" << i << " aload pop translate\n";
  out << x << " " << y << " translate\n";
  out << "0 0 10 0 360 arc\n";
  out << "[3 3] 0 setdash\n stroke\n";
  out << "grestore\n";
}

int drawcosts(ostream& out, const vector<int>& colouring, const Graph& g, int x, int y)
{
  int cnt=0;
  for(unsigned int i=0; i<g.size(); i++) {
    for(unsigned int j=0; j<g.edge_no(i); j++) {
      int k = g.edge(i,j);
      if (k>i)
	break;
      if (colouring[i]==colouring[k]) {
	cnt++;
	drawedge(out, i, k, x, y);
      }
    }
  }
  return cnt;
}

int cost(const vector<int>& colouring, const Graph& g)
{
  int cnt=0;
  for(unsigned int i=0; i<g.size(); i++) {
    for(unsigned int j=0; j<g.edge_no(i); j++) {
      int k = g.edge(i,j);
      if (k>i)
	break;
      if (colouring[i]==colouring[k]) {
	cnt++;
      }
    }
  }
  return cnt;
}

/* Pop: */

class Pop {
public:
  Pop(int P, int n, const Graph& graph);
  const vector<int>& operator()(int mu) const {return colours[mu];}
  int operator()(int mu, int node) const {return colours[mu][node];}
  int mutate(int mu);
  vector<int> select(double beta);
  int cost(int mu) const {return costs[mu];}
  int size() const {return colours.size();}
  int length() const {return colours[0].size();}
  void crossover(int mu, int nu);
private:
  int compute_cost(int mu);
  vector< vector<int> > colours;
  vector<int> costs;
  const Graph& g;
};

Pop::Pop(int P, int n, const Graph& graph): colours(P,n), costs(P), g(graph)
{
  for(unsigned int mu=0; mu<P; mu++) {
    for(unsigned int j=0; j<n; j++) {
      colours[mu][j]=nrand(4);
    }
    costs[mu] = compute_cost(mu);
  }
}

int Pop::mutate(int mu)
{
  int i = nrand(colours[mu].size());
  colours[mu][i] = (colours[mu][i] + nrand(2)+1)%4;
  costs[mu] = compute_cost(mu);
  return i;
}

void Pop::crossover(int mu, int nu)
{
  vector<int> child1(length());
  vector<int> child2(length());
  for(unsigned int i=0; i<length(); i++) {
    if (drand()>0.5) {
      child1[i] = colours[mu][i];
      child2[i] = colours[nu][i];
    } else {
      child2[i] = colours[mu][i];
      child1[i] = colours[nu][i];
    }
  }
  colours[mu] = child1;
  colours[nu] = child2;
  compute_cost(mu);
  compute_cost(nu);
}

int Pop::compute_cost(int mu)
{
  return (costs[mu]=::cost(colours[mu], g));
}


vector<int> Pop::select(double beta)
{
  Sos fitness;
  for(unsigned int mu=0; mu<size(); mu++) {
    compute_cost(mu);
    fitness += cost(mu);
  }
  beta /= fitness.sd();
  vector<double> weights(size());
  weights[0]=exp(-beta*cost(0));
  for(unsigned int mu=1; mu<size(); mu++) {
    weights[mu]=weights[mu-1]+exp(-beta*cost(mu));
  }
  vector<int> sel(size(),0);
  double step = weights[size()-1]/size();
  double x = step*drand();
  int nu = 0;
  for(unsigned int mu=0; mu<size(); mu++) {
    while(x>weights[nu])
      nu++;
    sel[nu]++;
    x += step;
  }
  nu = 0;
  int cnt = 1;
  for(unsigned int mu=0; mu<size(); mu++) {
    if (sel[mu]==0) {
      while (sel[nu]<=cnt) {
	cnt = 1;
	nu++;
      }
      colours[mu] = colours[nu];
      costs[mu] = costs[nu];
      cnt++;
    }
  }
  return sel;
}  

int main(int argc, char *argv[])
{
  int n = 20;
  int T = 8;
  int seed = 11231;
  double p = 0.89;
  double beta = 1.0;

  ArgReader ar;
  ar.set(n, "-n", "number of vertices");
  ar.set(p, "-p", "probability of edge");
  ar.set(T, "-T", "number of generations");
  ar.set(beta, "-beta", "beta");
  ar.set(seed, "-seed", "random seed");
  ar.read(argc, argv);

  srand(seed);

  Frame f(0,100,0,70,7);

  Graph g(n,p,f);

  PS out("GC", -10,364,-15,190);

  Pop pop(6,n,g);

  for(unsigned int t=0; t<T; t++) {
    out.beginfig();
    out.clear();
    out << g;
    preamble(out, 0, 176, 350, 12);
    out << "(Generation " << t << ") label\n";
    int mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	drawgraph(out, 120*x,90*y);
	drawnodes(out, pop(mu), 120*x,90*y);
	mu++;
      }
    }
    out.endfig();

    out.beginfig();
    out << g;
    preamble(out, 0, 176, 350, 12);
    out << "(Generation " << t << ": evaluate fitness) label\n";
    mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	int cost = drawcosts(out, pop(mu), g, 120*x,90*y);
	out << "newpath\n";
	out << 65+120*x << " " << 90*y-14 << " ";
	out << "(Cost = " << cost << ") CentreString\n";
	mu++;
      }
    }
    out.endfig();

    vector<int> sel(pop.select(beta));
    out.beginfig();
    out << g;
    preamble(out, 0, 176, 350, 12);
    out << "(Generation " << t << ": selection) label\n";
    mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	out << "gsave\n";
	out << "newpath\n";
	out << "0 0 1 setrgbcolor\n";
	out << "/Helvitica findfont 24 scalefont setfont\n";
	out << 105+120*x << " " << 90*y+50 << " ";
	out << "(x " << sel[mu] << ") CentreString\n";
	out << "grestore\n";
	mu++;
      }
    }
    out.endfig();

    out.beginfig();
    out.clear();
    out << g;
    preamble(out, 0, 176, 350, 12);
    out << "(Generation " << t << ": selection) label\n";
    mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	drawgraph(out, 120*x,90*y);
	drawnodes(out, pop(mu), 120*x,90*y);
	out << "newpath\n";
	out << 65+120*x << " " << 90*y-14 << " ";
	out << "(Cost = " << pop.cost(mu) << ") CentreString\n";
	mu++;
      }
    }
    out.endfig();

    out.beginfig();
    out.clear();
    out << g;
    preamble(out, 0, 176, 350, 12);
    out << "(Generation " << t << ": mutation) label\n";
    mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	int node = pop.mutate(mu);
	drawgraph(out, 120*x,90*y);
	drawnodes(out, pop(mu), 120*x,90*y);
	highlightnode(out, node, 120*x,90*y);
	mu++;
      }
    }
    out.endfig();

    vector<int> list(pop.size());
    for(unsigned int i=0; i<pop.size(); i++) {
      list[i] = i;
    }
    random_shuffle(list.begin(), list.end());

    out.beginfig();
    preamble(out, 0, 176, 350, 12);
    out << "(Generation " << t << ": crossover) label\n";
    mu = 0;
    vector<int> xcoord(pop.size());
    vector<int> ycoord(pop.size());
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	xcoord[mu] = 120*x+50;
	ycoord[mu] = 90*y+35;
	mu++;
      }
    }
    out << "gsave\n";
    out << "3 setlinewidth\n";
    out << "newpath\n";
    out << xcoord[list[0]] << " " << ycoord[list[0]]<< " moveto\n";
    out << xcoord[list[1]] << " " << ycoord[list[1]]<< " lineto\n";
    out << "stroke\n";
    out << "newpath\n";
    out << xcoord[list[2]] << " " << ycoord[list[2]]<< " moveto\n";
    out << xcoord[list[3]] << " " << ycoord[list[3]]<< " lineto\n";
    out << "stroke\n";
    out << "grestore\n";
    out.endfig();

    pop.crossover(list[0],list[1]);
    pop.crossover(list[2],list[3]);
    out.beginfig();
    out.clear();
    out << g;
    preamble(out, 0, 176, 350, 12);
    out << "(Generation " << t << ": crossover) label\n";
    mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	drawgraph(out, 120*x,90*y);
	drawnodes(out, pop(mu), 120*x,90*y);
	mu++;
      }
    }
    out.endfig();
  }
  out.beginfig();
  out << g;
  preamble(out, 0, 176, 350, 12);
  out << "(Final Population) label\n";
  int mu = 0;
  for(int y=0; y<2; y++) {
    for(int x=0; x<3; x++) {
	int cost = drawcosts(out, pop(mu), g, 120*x,90*y);
	out << "newpath\n";
	out << 65+120*x << " " << 90*y-14 << " ";
	out << "(Cost = " << cost << ") CentreString\n";
	mu++;
    }
  }
  out.endfig();


}
  
