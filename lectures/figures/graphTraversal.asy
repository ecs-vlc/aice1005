import myutil;
size(300,0);

import generateGraph;

srand(15);

Graph graph = createGraph(6,0.5,(150,150));

int picno = 0;
void ship() {
  string fn = "graphTraversal" + string(picno);
  ++picno;
  shipout(fn);
}

struct Queue {
  int[] data;
  int head;
  int noEntries;
  void enqueue(int i) {
    ++noEntries;
    data.push(i);
  }
  int dequeue() {
    --noEntries;
    ++head;
    return data[head];
  }
  static Queue Queue() {
    Queue q = new Queue;
    q.head = -1;
    q.noEntries = 0;
    return q;
  }
};

from Queue unravel Queue;

pair s = (0,0);

void highlightNode(Graph graph, int i, pen col, pair s) {
  real d = min(graph.range.x, graph.range.y)/30.0;
  filldraw(circle(s+graph.pos(i), d), white, col+linewidth(1.5));
  label(string(i), s+graph.pos(i), col);
}

void highlightEdge(Graph graph, int v1, int v2, pen col, pair s) {
  pair a = s+graph.pos(v1);
  pair b = s+graph.pos(v2);
  pair diff = unit(b-a);
  real d = min(graph.range.x, graph.range.y)/30.0+1;
  draw(a+d*diff--b-d*diff, col+linewidth(2));
}


void processVertexEarly(int v, int p) {
  highlightNode(graph, v, red, s);
  if (p>=0)
    highlightEdge(graph, v, p, green, s);
  ship();
}

void processVertexLate(int v) {
  //  highlightNode(graph,v, blue, (0,0));
  //  ship();
}


void processEdge(int v1, int v2) {
  //  highlightEdge(graph, v1, v2, green, (0,0));
  //  ship();
}

void bfs(Graph graph, int startNode) {
  Queue queue = Queue();
  queue.enqueue(startNode);
  bool[] discovered = new bool[graph.size()];
  bool[] processed = new bool[graph.size()];
  int[] parent = new int[graph.size()];
  
  for(int i=0; i<discovered.length; ++i) {
    discovered[i] = false;
    processed[i] = false;
    parent[i] = -1;
  }
  discovered[startNode] = true;

  while (queue.noEntries>0) {
    int currentNode = queue.dequeue();
    processVertexEarly(currentNode, parent[currentNode]);
    processed[currentNode] = true;
    for(int i=0; i<graph.node[currentNode].neighbour.length; ++i) {
      int successorNode = graph.node[currentNode].neighbour[i];
      if (!processed[successorNode] || graph.directed)
	processEdge(currentNode, successorNode);
      if (!discovered[successorNode]) {
	queue.enqueue(successorNode);
	discovered[successorNode] = true;
	parent[successorNode] = currentNode;
      }
    }
    processVertexLate(currentNode);
  }
}


void dfs1(Graph graph, int node, bool[] discovered, bool[] processed,
	  int[] parent, int[] entryTime, int[] exitTime,
	  int time, bool finished) {
  if (finished)
    return;
  discovered[node] = true;
  entryTime[node] = time;
  ++time;
  processVertexEarly(node, parent[node]);
  for(int i=0; i<graph.node[node].neighbour.length; ++i) {
    int successorNode = graph.node[node].neighbour[i];
    if (!discovered[successorNode]) {
      parent[successorNode] = node;
      processEdge(node, successorNode);
      dfs1(graph, successorNode, discovered, processed, parent,
	   entryTime, exitTime, time, finished);
    } else if ((!processed[successorNode]) || graph.directed) {
      processEdge(node, successorNode);
    }
    if (finished)
      return;
  }
  processVertexLate(node);
  ++time;
  exitTime[node] = time;
  processed[node] = true;
}
      

void dfs(Graph graph, int node) {
  bool[] discovered = new bool[graph.size()];
  bool[] processed = new bool[graph.size()];
  int[] entryTime = new int[graph.size()];
  int[] exitTime = new int[graph.size()];
  int[] parent = new int[graph.size()];
  int time = 0;
  bool finished = false;
  
  for(int i=0; i<discovered.length; ++i) {
    discovered[i] = false;
    processed[i] = false;
    parent[i] = -1;
  }

  dfs1(graph, node, discovered, processed, parent, entryTime, exitTime, time, finished);
}

draw(box((-2,-5), (240,150)), white);
graph.draw();
label("\textbf{bfs}", (50,0));
graph.draw((130,0));
label("dfs", (180,0));
ship();
bfs(graph, 0);
s = (130,0);
label("bfs", (50,0), UnFill);
label("\textbf{dfs}", (180,0), UnFill);
dfs(graph, 0);
