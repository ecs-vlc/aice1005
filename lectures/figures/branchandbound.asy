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

picture tree;


void drawcities(route tour, real len)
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
  label("length = "+string(len,5), (40,145), E);
  string fn = "bb_" + string(picno);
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

void bbsearch(route visited, route unvisited, real len, pair pos) {
  int current = visited.city(visited.size()-1);
  if (unvisited.size()>1) {
    for (int i=0; i<unvisited.size(); i+=1) {
      int next = unvisited.city(i);
      real newlen = len + distance[current][next];
      route newvisited = route.route(visited);
      newvisited.cities.push(next);
      pair newpos = pos 
	+ (10+7*visited.size(),(6*fac[unvisited.size()-1])*(0.5*(unvisited.size()-1)-i));
      draw(tree, (pos+(2+7*visited.size(),0))--(newpos-(2,0)));
      printroute(tree, newvisited, newpos);
      printroute(newvisited, (40,10));
      drawcities(newvisited, newlen);
      if (newlen>bound) {
	continue;
      }
      route newunvisited = route.route(unvisited);
      newunvisited.cities.delete(i);
      bbsearch(newvisited, newunvisited, newlen, newpos);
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
    pair newpos = pos+(10+7*visited.size(),0);
    draw(tree, (pos+(7*visited.size(),0))--(newpos-(2,0)));
    visited.cities.push(unvisited.city(0));
    printroute(tree, visited, newpos, nb);
    printroute(visited, (40,10));
    drawcities(visited,len);
  }
  return;
}

int[] init = {0};

bbsearch(route.route(init), route.route(sequence(1,N-1)), 0, pos);
