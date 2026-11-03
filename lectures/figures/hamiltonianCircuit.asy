size(50,0);
import myutil;

struct Node {
  string name;
  pair pos;
  int[] neighbour;
  static Node Node(string n, pair p ... int[] neigh) {
    Node node = new Node;
    node.name = n;
    node.pos = p;
    node.neighbour = copy(neigh);
    return node;
  }
}

from Node unravel Node;

Node[] node;
node.push(Node("a", (0,0), 1, 2, 3));
node.push(Node("b", (2,0), 0, 2, 5));
node.push(Node("c", (1,-1), 0, 1, 2, 3, 4));
node.push(Node("d", (0,-2), 0, 2, 4));
node.push(Node("e", (2,-2), 2, 3, 5));
node.push(Node("f", (3,-1), 1, 4));


void drawGraph(string[] route, int current) {
  erase();
  draw(box((-0.6, 0.6), (3.6, -2.6)), white);
  for (int i=0; i<route.length; ++i) {
    int n1 = ascii(route[i]) - ascii('a');
    int n2 = ascii(substr(route[i],1)) - ascii('a');
    draw(node[n1].pos--node[n2].pos, linewidth(1.3));
  }
  for (int i=0; i<node.length; ++i) {
    for (int j=0; j<node[i].neighbour.length; ++j) {
      int n = node[i].neighbour[j];
      if (n>i)
	draw(node[i].pos--node[n].pos);
    }
    filldraw(circle(node[i].pos, 0.5), lightgray, black);
    label(node[i].name, node[i].pos);
  }
  draw(circle(node[current].pos,0.5), linewidth(1));
  ship();
}

string[] route = {};
bool[] seen = {true, false, false, false, false, false};
int cnt = 1;


bool solve(int current, bool[] seen, string[] route, int cnt) {
  drawGraph(route, current);
  if (cnt==6)
    if (node[current].neighbour[0]==0) {
      route.push(node[current].name+node[0].name);
      drawGraph(route, 0);
      return true;
    } else
      return false;
  int[] neigh;
  for (int i=0; i<node[current].neighbour.length; ++i) {
    int n = node[current].neighbour[i];
    if (seen[n])
      continue;
    route.push(node[current].name+node[n].name);
    seen[n] = true;
    if(solve(n, seen, route, cnt+1))
      return true;
    route.pop();
    seen[n]=false;
    drawGraph(route, current);
  }
  return false;
}

solve(0, seen, route, cnt);
