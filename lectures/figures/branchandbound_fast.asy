settings.outformat="pdf";
size(540,0);

int N=5;

pair randpos()
{
  return (150.0*rand()/(1.0+randMax),150.0*rand()/(1.0+randMax));
}

pair[] city = new pair[N];

for (int i=0; i<N; i+=1) {
  city[i] = randpos();
}

real[][] distance = new real[N][N];
for(int i=0; i<N; i+=1) {
  distance[i][i] = 0;
  for(int j=0; j<i; j+=1) {
    distance[i][j]=distance[j][i] = length(city[i]-city[j]);
  }
}

int picno=0;
	  
real bound=10000.0;

struct route
{
  int[] cities;
  int size() {return cities.length;}
  int city(int i) {return cities[i];}
  static route route(route rr)
    {
      route r = new route; 
      r.cities = copy(rr.cities); 
      return r;
    }
  static route route(int[] x)
    {
      route r = new route;
      r.cities=copy(x);
      return r;
    }
};

route operator init() {return new route;}


real greedy(route unvisited)
{
  int cn = 0;
  int current = unvisited.city(cn);
  int init = current;
  unvisited.cities.delete(cn);
  real len = 0;
  while(unvisited.size()>0) {
    real mindist = 1.0e30;
    int min_n = 0;
    for(int i=0; i<unvisited.size(); i+=1) {
      real d = distance[current][unvisited.city(i)];
      if (d<mindist) {
	mindist = d;
	min_n = i;
      }
    }
    len += mindist;
    current = unvisited.city(min_n);
    unvisited.cities.delete(min_n);
  }
  len += distance[current][init];
  return len;
}

bool twoopt(route tour) {
  if (tour.size()<4)
    return true;
  int c3 = tour.city(tour.size()-2);
  int c4 = tour.city(tour.size()-1);
  real dlen = distance[c3][c4];
  for (int i=0; i<tour.size()-3; i+=1) {
    int c1 = tour.city(i);
    int c2 = tour.city(i+1);
    dlen += distance[c1][c2];
    dlen -= distance[c1][c3];
    dlen -= distance[c2][c4];
    if (dlen>0) {
      draw(city[c1]--city[c2], green+dashed+linewidth(2));
      draw(city[c3]--city[c4], green+dashed+linewidth(2));
      draw(city[c1]--city[c3], green+dashed);
      draw(city[c2]--city[c4], green+dashed);
      return false;
    }
  }
  return true;
}

bound = greedy(route.route(sequence(0,N-1)));


picture tree;

struct edge {
  real dist;
  int city1;
  int city2;
  static edge edge(real d, int c1, int c2) {
    edge e = new edge;
    e.dist = d;
    e.city1 = c1;
    e.city2 = c2;
    return e;
  }
};

edge operator init() {return new edge;}

struct PriorityQueue {
  edge[] queue = new edge[quotient(N*(N-1),2)];
  int next = 0;
  void add(edge e) {
    queue[next] = e;
    int current = next;
    next+=1;
    int up = quotient(current-1,2);
    while(current>0 && e.dist<queue[up].dist) {
      queue[current] = queue[up];
      queue[up] = e;
      current = up;
      up = quotient(current-1,2);
    }
  }
  bool empty() {return (next>0);}
  edge pop() {
    edge top = queue[0];
    next-=1;
    queue[0] = queue[next];
    int parent = 0;
    int child = 2*parent+1;
    while (child<next) {
      if (child<next-1 && queue[child+1].dist<queue[child].dist) {
	child+=1;
      }
      if (queue[child].dist<queue[parent].dist) {
	queue[parent] = queue[child];
	queue[child] = queue[next];
      } else {
	break;
      }
      parent = child;
      child = 2*parent+1;
    }
    return top;
  }
};

PriorityQueue operator init() {return new PriorityQueue;}

real mst(route tour) {
  real total_dist = 0.0;
  real[] dist = new real[tour.size()];
  for(int i=0; i<dist.length; i+=1) {
    dist[i] = 1.0e30;
  }
  int current = tour.size()-1;
  PriorityQueue pq;
  for (int n=0; n<tour.size()-1; n+=1) {
    int current_city = tour.city(current);
    dist[current] = 0;
    for(int j; j<tour.size(); j+=1) {
      if (distance[current][j]<dist[j]) {
	dist[j] = distance[current][j];
	pq.add(edge.edge(dist[j], current, j));
      }
    }
    edge next;
    do {
      next = pq.pop();
    } while (dist[next.city2]==0);
    total_dist += next.dist;
    current = next.city2;
  }
  return total_dist;
}

void drawcities(route tour, real len, real mst_len)
{
  for(int i=1; i<tour.size(); i+=1) {
    draw(city[tour.city(i-1)]--city[tour.city(i)], blue);
  }
  if (tour.size()==N)
    draw(city[tour.city(N-1)]--city[tour.city(0)], blue);
  for(int i=0; i<N; i+=1) {
    draw(city[i], red+linewidth(8));
    label("\small "+string(i), city[i]+(1,0), E, red);
  }
  label("bound = "+string(bound,5), (40,155), E);
  label("length = "+string(len,5)+" + "+string(mst_len,5)+" = "+string(len+mst_len,5), (40,145), E);
  string fn = "bbfast_" + string(picno);
  picno += 1;
  add(tree);
  shipout(fn);
  erase();
}

pair pos = (-130,80);
label(tree, "(0)", pos);
real[] fac = {1.0};
for(int i = 1; i<=N; i+=1) {
  fac.push(fac[i-1]*i);
}

void printroute(picture pic=currentpicture, route r, pair pos, bool b=false) {
  string s = "(" + string(r.city(0));
  for (int i=1; i<r.size(); i+=1)
    s = s + "," + string(r.city(i));
  s = s + ")";
  if (b)
    s = s+"*";
  label(pic, s, pos, E);
};

void bbsearch(route visited, route unvisited, real len, pair pos, bool one) {
  int current = visited.city(visited.size()-1);
  if (unvisited.size()>1) {
    real mst_len = 0;
    if (unvisited.size()>2) {
      route rest = route.route(unvisited);
      rest.cities.push(visited.cities[0]);
      mst_len = mst(rest);
    } else {
      mst_len =distance[visited.cities[visited.size()-1]][unvisited.cities[0]];
      mst_len =distance[visited.cities[0]][unvisited.cities[0]];
    }
    for (int i=0; i<unvisited.size(); i+=1) {
      bool newone = one;
      int next = unvisited.city(i);
      if (next==1)
	newone = true;
      if ((next==2)&&(!newone))
	continue;
      real newlen = len + distance[current][next];
      route newvisited = route.route(visited);
      newvisited.cities.push(next);
      pair newpos = pos 
	+ (10+7*visited.size(),(6*fac[unvisited.size()-1])*(0.5*(unvisited.size()-1)-i));
      draw(tree, (pos+(2+7*visited.size(),0))--(newpos-(2,0)));
      printroute(tree, newvisited, newpos);
      printroute(newvisited, (40,10));
      if (newlen+mst_len>bound)
	label("lower bound exceeded", (40,30), E, red);
      bool ok = twoopt(newvisited);
      if (!ok)
	label("Not 2-opt", (40,20), E, red);
      drawcities(newvisited, newlen, mst_len);
      if ((newlen+mst_len>bound)||(!ok)) {
	continue;
      }
      route newunvisited = route.route(unvisited);
      newunvisited.cities.delete(i);
      bbsearch(newvisited, newunvisited, newlen, newpos, newone);
    }
  } else {
    int next = unvisited.city(0);
    len += distance[current][next];
    len += distance[next][visited.city(0)];
    bool nb = false;
    if (len<bound) {
      bound = len;
      nb = true;
    }
    if (!twoopt(visited))
      label("Not 2-opt", (40,20), E, red);
    visited.cities.push(unvisited.city(0));
    pair newpos = pos+(10+7*visited.size(),0);
    draw(tree, (pos+(7*visited.size(),0))--(newpos-(2,0)));
    printroute(tree, visited, newpos, nb);
    printroute(visited, (40,10));
    drawcities(visited,len,0);
  }
  return;
}

int[] init = {0};

bbsearch(route.route(init), route.route(sequence(1,N-1)), 0, pos, false);

