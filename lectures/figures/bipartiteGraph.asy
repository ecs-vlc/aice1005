size(300,0);

import generateGraph;
import myutil;

srand(15);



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

void highlightNode(Graph graph, int i, pen col, pair s=(0,0)) {
  real d = min(graph.range.x, graph.range.y)/30.0;
  filldraw(circle(s+graph.pos(i), d), white, col+linewidth(1.5));
  label(string(i), s+graph.pos(i), col);
}

void highlightEdge(Graph graph, int v1, int v2, pen col, pair s=(0,0)) {
  pair a = s+graph.pos(v1);
  pair b = s+graph.pos(v2);
  pair diff = unit(b-a);
  real d = min(graph.range.x, graph.range.y)/30.0+1;
  draw(a+d*diff--b-d*diff, col+linewidth(2));
}


void processVertexEarly(int v, int p) {
}

void processVertexLate(int v) {
  //  highlightNode(graph,v, blue, (0,0));
  //  ship();
}

int[] colour;
bool bipartite;

void processEdge(int v1, int v2) {
  if (colour[v1]==colour[v2])
    bipartite = false;
  colour[v2] = 1-colour[v1];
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

bool twoColour(Graph graph) {
  colour = new int[graph.size()];
  for(int i=0; i<graph.size(); ++i) {
    colour[i] = -1;
  }
  bipartite = true;
  for (int i=0; i<graph.size(); ++i) {
    if (colour[i] == -1) {
      colour[i] = 0;
      bfs(graph,i);
    }
  }
  return bipartite;
}

srand(1);

draw(box((0,20), (257,150)), white);
Graph graph = createGraph(10,0.32,(250,150));

while (!twoColour(graph)) {
  graph = createGraph(10,0.32,(250,150));
}


graph.draw();
ship();
for (int i=0; i<graph.size(); ++i) {
  if (colour[i]==0)
    highlightNode(graph, i, red);
  else
    highlightNode(graph, i, blue);
}
ship();
