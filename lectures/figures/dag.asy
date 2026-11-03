settings.outformat="pdf";
size(300,0);

import generateGraph;

Graph graph = Graph((200,120), true);

graph.addNodes((0,40), (40,20), (40,60), (80,0), (80,40), (80,80),
	       (120,0), (120, 30), (120,70), (160,40));

graph.addEdges((0,1), (0,2), (1,3), (1,4), (2,4), (2,5), (3,6), (3,7),
	       (4,7), (4,8), (5,8), (6,9), (7,9), (8,9));

graph.draw();
