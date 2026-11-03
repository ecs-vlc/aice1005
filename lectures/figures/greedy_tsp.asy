size(200,0);
import myutil;

pair[] pos;

int n = 15;

for(int i=0; i<n; ++i) {
  pos.push((rand(),2*rand())/randMax);
  dot(pos[i], linewidth(5));
  //  label(string(i), pos[i], W);
}

ship();

real greedyTour(int currentCity, int cnt, int[] visited, real tourLength) {
  visited[currentCity] = cnt;
  real nextDistance = 1000;
  int next;
  for(int i=0; i<n; ++i) {
    if (visited[i] == -1) {
      real d = length(pos[currentCity]-pos[i]);
      if (d<nextDistance) {
	nextDistance =d;
	next = i;
      }
    }
  }
  draw(pos[currentCity]--pos[next], linewidth(2)+red);
  dot(pos[currentCity], linewidth(5));
  dot(pos[next], linewidth(5));
  ship();
  tourLength += nextDistance;
  ++cnt;
  visited[next] = cnt;
  if (cnt==n-1) {
    draw(pos[next]--pos[0], linewidth(2)+red);
    dot(pos[0], linewidth(5));
    dot(pos[next], linewidth(5));
    ship();
    return tourLength;
  }
  else
    return greedyTour(next, cnt, visited, tourLength);
}

int[] visited = array(n, -1);
greedyTour(0, 0, visited, 0.0);
