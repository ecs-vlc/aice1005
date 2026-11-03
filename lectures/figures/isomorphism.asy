settings.outformat="pdf";
size(400,0);

int n = 10;

struct Edge {
  int x;
  int y;
  static Edge Edge(int xx, int yy) {Edge e = new Edge;
    if (xx<yy) {
      e.x=xx;
      e.y=yy;
    } else {
      e.x=yy;
      e.y=xx;
    }
    return e;}
};
from Edge unravel Edge;

Edge[] edges;
for (int i=0; i<30; ++i) {
  int i = floor(n*(rand()/randMax));
  int j = floor(n*(rand()/randMax));
  while (j==i) {
    j = floor(n*(rand()/randMax));
  }
  edges.push(Edge(i,j));
}

real urand()
{
  return rand()/randMax;
}


pair randpair() {return (1.2+urand(), urand());}

pair[] pos;
for (int i=0; i<n; ++i) {
  pair p = randpair();
  while (true) {
      bool ok = true;
      for (int j=0; j<pos.length; ++j) {
	if (length(pos[j]-p)<0.3) {
	  ok = false;
	  break;
	}
      }
      if (ok)
	break;
      p = randpair();
  }
  pos.push(p);
}

for(int i=0; i<edges.length; ++i) {
  draw(pos[edges[i].x]--pos[edges[i].y]);
}

for (int i=0; i<n; ++i) {
  dot(pos[i], linewidth(10));
}

pair randpair() {return (urand(), urand());}

pair[] pos;
for (int i=0; i<n; ++i) {
  pair p = randpair();
  while (true) {
      bool ok = true;
      for (int j=0; j<pos.length; ++j) {
	if (length(pos[j]-p)<0.2) {
	  ok = false;
	  break;
	}
      }
      if (ok)
	break;
      p = randpair();
  }
  pos.push(p);
}

for(int i=0; i<edges.length; ++i) {
  draw(pos[edges[i].x]--pos[edges[i].y]);
}

for (int i=0; i<n; ++i) {
  dot(pos[i], linewidth(10));
}
