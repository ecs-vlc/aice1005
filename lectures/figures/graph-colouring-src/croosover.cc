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


void drawedge(ostream& out, int i, int j, int x, int y)
{
  out << "draw edgepath((" << i << ',' << j;
  out << ")) shifted (" << x << "u,"<< y  << "u) ";
  out << " withpen pencircle scaled 3 withcolor red;\n";
}

void drawnodes(ostream& out, const vector<int>& colouring, int x, int y)
{
  char* colours[]={"red", "green", "blue", "yellow"};

  for(unsigned int i=0; i<colouring.size(); i++) {
    out << "fill node[" << i << "] shifted (" << x << "u,"<< y << "u) ";
    out << "withcolor " << colours[colouring[i]] << ";\n";
    out << "draw node[" << i << "] shifted (" << x << "u,"<< y << "u);\n";    
  }
}

void drawnode(ostream& out, int node, int col, int x, int y)
{
  char* colours[]={"red", "green", "blue", "yellow"};

  out << "fill node[" << node << "] shifted (" << x << "u,"<< y << "u) ";
  out << "withcolor " << colours[col] << ";\n";
  out << "draw node[" << node << "] shifted (" << x << "u,"<< y << "u);\n";    
}



void highlightnode(ostream& out, int i, int x, int y)
{
  out << "draw fullcircle scaled 12u shifted centre[" << i << "] ";
  out << " shifted (" << x << "u,"<< y << "u) ";
  out << "withcolor red dashed evenly;\n";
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

Population::crossover(int mu, int nu)
{
  vector<int> child1(length());
  vector<int> child2(length());
  for(unsigned int i=0; i<length; i++) {
    if (drand()>0.5) {
      child1[i] = colours[mu][i];
      child2[i] = colours[nu][i];
    } else {
      child2[i] = colours[mu][i];
      child1[i] = colours[nu][i];
    }
  }
}

int Pop::compute_cost(int mu)
{
  int cnt=0;
  for(unsigned int i=0; i<g.size(); i++) {
    for(unsigned int j=0; j<g.edge_no(i); j++) {
      int k = g.edge(i,j);
      if (k>i)
	break;
      if (colours[mu][i]==colours[mu][k]) {
	cnt++;
      }
    }
  }
  return cnt;  
}


vector<int> Pop::select(double beta)
{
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
      cnt++;
    }
  }
  return sel;
}  

int main(int argc, char *argv[])
{
  int n = 20;
  int T = 4;
  int seed = 11231;
  double p = 0.89;
  double beta = 0.1;

  ArgReader ar;
  ar.set(n, "-n", "number of vertices");
  ar.set(p, "-p", "probability of edge");
  ar.set(T, "-T", "number of generations");
  ar.set(beta, "-beta", "beta");
  ar.set(seed, "-seed", "random seed");
  ar.read(argc, argv);

  srand(seed);

  Frame f(0,100,0,70,7);
  Frame f1(0,350,-10,170,7);

  Graph g(n,p,f);

  MP out("GraphClouring.mp");
  out << f1 << g;
  out.preamble();

  Pop pop(6,n,g);

  for(unsigned int t=0; t<T; t++) {
    out.beginfig();
    out << "hideunder(frame);\n";
    out << "label.rt(btex Generation " << t << " etex scaled 3, (2,170u));\n";
    int mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	out.draw_graph(120*x,90*y);
	drawnodes(out, pop(mu), 120*x,90*y);
	int cost = drawcosts(out, pop(mu), g, 120*x,90*y);
	out << "label(\"cost=" << cost << "\" infont defaultfont scaled 3, (";
	out << 65+120*x << "u," << 90*y-6 << "u));\n";
	mu++;
      }
    }
    out.endfig();
    
    vector<int> sel(pop.select(beta));
    out.beginfig();
    out << "label.rt(btex Generation " << t << " Selection etex scaled 3, (2,170u));\n";
    mu = 0;
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	cerr << mu << " " << sel[mu] << endl;
	out << "label(\"" << sel[mu] << "\" infont defaultfont scaled 6, (";
	out << 105+120*x << "u," << 90*y+50 << "u)) withcolor blue;\n";
      mu++;
      }
    }
    out.endfig();
    
    out.beginfig();
    mu = 0;
    out << "hideunder(frame);\n";
    out << "label.rt(btex Generation " << t << " etex scaled 3, (2,170u));\n";
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	out.draw_graph(120*x,90*y);
	drawnodes(out, pop(mu), 120*x,90*y);
	int cost = drawcosts(out, pop(mu), g, 120*x,90*y);
	out << "label(\"cost=" << cost << "\" infont defaultfont scaled 3, (";
	out << 65+120*x << "u," << 90*y-6 << "u));\n";
	mu++;
      }
    }
    out.endfig();

    out.beginfig();
    mu = 0;
    out << "hideunder(frame);\n";
    out << "label.rt(btex Generation " << t << " Mutation etex scaled 3, (2,170u));\n";
    for(int y=0; y<2; y++) {
      for(int x=0; x<3; x++) {
	int node = pop.mutate(mu);
	out.draw_graph(120*x,90*y);
	drawnodes(out, pop(mu), 120*x,90*y);
	highlightnode(out, node, 120*x,90*y);
	out << "label(\"cost=" << pop.cost(mu) << "\" infont defaultfont scaled 3, (";
	out << 65+120*x << "u," << 90*y-6 << "u));\n";
	mu++;
      }
    }
    out.endfig();


  }
  out.show();
}
  
