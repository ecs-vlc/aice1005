settings.outformat="pdf";
size(450,0);


real urand()
{
  return rand()/randMax;
}


pair randpair() {return (2*urand(), urand());}

int NoNode = 8;

int[][] adjancyList = new int[NoNode][];

srand(6);
pair centre[] = new pair[NoNode];

for (int i=0; i<NoNode; i+=1) {
  bool ok;
  real dist = 6.0;
  do {
    centre[i] = randpair();
    ok =true;
    for (int j=0; j<i; j+=1) {
      if (length(centre[i]-centre[j])<dist) {
	dist *=0.97;
	ok = false;
	break;
      }
    } 
  } while(!ok);
}

centre[1] += (0,-0.4);
centre[7] += (0.02,0.04);
centre[6] += (0.1,0.2);
centre[2] += (0,-0.05);

int[][] distance = new int[NoNode][NoNode];

for (int i=0; i<NoNode; ++i) {
  distance[i][i]=0;
  for (int j=i+1; j<NoNode; ++j) {
    distance[i][j]=distance[j][i] = floor(50*length(centre[i]-centre[j]));
    if (urand()<0.7 && distance[i][j]<59) {
      adjancyList[i].push(j);
      adjancyList[j].push(i);
    }
  }
}

picture graph;

for (int i=0; i<NoNode; ++i) {
  for(int j=0; j<adjancyList[i].length; ++j) {
    int k = adjancyList[i][j];
    if (k>i) {
      draw(graph, centre[i]--centre[k]);
      label(graph, string(distance[i][k]), 0.5*(centre[i]+centre[k]), blue, UnFill);
    }
  }
  dot(graph, centre[i], gray(0.3)+linewidth(15));
  label(graph, string(i), centre[i], white);
}


struct Edge {
  int x;
  int y;
  static Edge Edge(int xx, int yy) {Edge e = new Edge; 
    e.x=xx;e.y=yy; return e;}
  string string() {
    string s = "(" + string(x) + "," +string(y) + ")";
    return s;
  }
  int dist() {return distance[x][y];}
};
from Edge unravel Edge;

Edge operator init() {return new Edge;}

bool operator <=(Edge lhs, Edge rhs)
{
  return lhs.dist() <= rhs.dist();
}

bool operator <(Edge lhs, Edge rhs)
{
  return lhs.dist() < rhs.dist();
}

bool operator >=(Edge lhs, Edge rhs)
{
  return lhs.dist() >= rhs.dist();
}

bool operator ==(Edge lhs, Edge rhs)
{
  return lhs.dist() == rhs.dist();
}

struct Heap
{
  Edge[] list;

  int size() {return list.length;}

  bool empty() {return list.length==0;}

  void add(Edge v) {
    list.push(v);
    int child = list.length-1;
    int parent;
    while(child>0) {
      parent = quotient(child-1,2);
      if (list[parent]<=list[child])
	break;
      Edge tmp = list[child];
      list[child] = list[parent];
      list[parent] = tmp;
      child = parent;
    }
  }

  Edge getMin() {return list[0];}

  Edge removeMin() {
    Edge minElem = list[0];
    list[0] = list[list.length-1];
    list.pop();
    int parent = 0;
    int child = 1;
    while (child<list.length) {
      if (child<list.length-1 && list[child+1]<list[child])
	child += 1;
      if (list[child]>=list[parent])
	break;
      Edge tmp = list[child];
      list[child] = list[parent];
      list[parent] = tmp;
      parent = child;
      child = 2*parent+1;
    }
    return minElem;
  }

  real xlen = 30;
  real ylen = 20;

  picture draw() {
    picture pic;
    if (list.length==0)
      return pic;
    label(pic, "PQ",(-30,0),W, deepgreen);
    int maxlayer = floor(log(list.length)/log(2));
    int k = 0;
    real spacing = 2^max(3,maxlayer)*xlen;
    draw(pic, box((-spacing/2-2,6),(spacing/2+2,-3*ylen-6)),white);
    real offset = 0;
    int width = 1;
    for (int layer=0; layer<=maxlayer; layer+=1, width*=2) {
      pair pos = (offset, -layer*ylen);
      for (int i=0; i<width; i+=1) {
	if (2*k+1<list.length) {
	  draw(pic, pos--(pos+(-spacing/4,-ylen)), deepgreen);
	}
	if (2*k+2<list.length) {
	  draw(pic, pos--(pos+(spacing/4,-ylen)), deepgreen);
	}
	picture l;
	label(l,"("+string(list[k].dist())+", "+ list[k].string()+")", pos, deepgreen);
	add(pic,bbox(l,white,FillDraw));
	add(pic,l);
	k += 1;
	if (k==list.length)
	  return pic;
	pos += (spacing,0);
      }
      spacing /= 2;
      offset -= spacing/2;
    }
    return pic;
  }
}


Heap operator init() {return new Heap;}


Heap heap;

real[] dist = new real[NoNode];
for (int i=0; i<dist.length; i+=1) {
  dist[i] = 1.0e30;
}

picture drawdist() {
  picture pic;
  label(pic, "\texttt{d[]}",(0,7),W);
  draw(pic, box((0,0),(28*dist.length,14)));
  for (int i=0; i<NoNode; i+=1) {
    label(pic, string(i), (28*i+7,20));
    draw(pic, (28*i,0)--(28*i,14));
    if(dist[i]>1000.0) {
      label(pic, "$\infty$", (28*i+14,7), blue);
    } else {
      label(pic, string(dist[i]), (28*i+14,7), blue);
    }
  }
  return pic;
}


Edge operator init() {return new Edge;}

Edge mst[];

int piccnt = 0;

int node = -1;

void out() {
  add(graph);
  for (int i=0; i<mst.length; ++i) {
    int x = mst[i].x;
    int y = mst[i].y;
    draw(centre[x]--centre[y], red+linewidth(3));
    label(string(distance[x][y]), 0.5*(centre[x]+centre[y]), blue, UnFill);
    dot(centre[x], red+linewidth(15));
    label(string(x), centre[x], white);
    dot(centre[y], red+linewidth(15));
    label(string(y), centre[y], white);
  }
  
  if (node>=0) {
    dot(centre[node], purple+linewidth(15));
    label(string(node), centre[node], white);
  }
  add(heap.draw(), (2, 1.7));
  add(drawdist(),(0.4,2));
  draw(box((0,-0.1),(3.5,2.2)),white);
  string fn = "prim-"+string(piccnt);
  shipout(fn);
  ++piccnt;
  erase();
}

out();

node = 0;
for (int j=0; j<NoNode-1; ++j) {
  dist[node] = 0;
  label("node="+string(node),(0.15,1.7),E);
  out();
  for (int i=0; i<adjancyList[node].length; ++i) {
    int neigh = adjancyList[node][i];
    Edge e = Edge(node, neigh);
    if (e.dist()<dist[neigh]) {
      draw(centre[node]--centre[neigh], blue+linewidth(3));
      dist[neigh] = e.dist();
      heap.add(e);
    } else
      draw(centre[node]--centre[neigh], blue+linewidth(3)+dashed);
  }
  label("neighbours of node "+string(node)+" added to PQ", (2.2,1.9), red);
  label("node="+string(node),(0.15,1.7),E);
  out();
  Edge edge = heap.getMin();
  label("node="+string(node),(0.15,1.7),E);
  draw((2.3,1.7)--(2.6,1.7),red,Arrow);
  label("nearest node="+string(edge.y),(2.6,1.7),E,red);
  out();
  do {
    edge = heap.removeMin();
    if (dist[edge.y]==0) {
      label("node "+string(edge.y)+" already in MST", (2.2,1.9), red);
      label("node="+string(node),(0.15,1.7),E);
      draw((2.3,1.7)--(2.6,1.7),red,Arrow);
      Edge edge1 = heap.getMin();
      label("nearest node="+string(edge1.y),(2.6,1.7),E,red);
      out();
    }
  } while (dist[edge.y]==0);
  node = edge.y;
  label("add edge " + edge.string() + " to MST", (2.2,1.9), red);
  mst[j] = edge;
}


label("Finished MST", (2.6,1), red);


out();
