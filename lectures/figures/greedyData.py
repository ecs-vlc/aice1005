"""The steps of Prim's, Kruskal's and Dijkstra's algorithms on the graph of
graph_algorithms.tex (the graph of the old PrimGraph.mp), checked against
networkx.  Writes greedy_data.asy for greedyFigures.asy.

Run with /opt/miniconda3/bin/python.
"""
import heapq
import networkx as nx

pos = [(189.822, 73.8316), (4.45207, 11.8466), (11.9753, 56.1887),
       (121.298, 89.7917), (101.131, 45.5083), (165.512, 36.5268),
       (32.7797, 52.7991), (165.464, 73.9053), (145.551, 5.7556),
       (104.401, 1.0191)]
edges = [(0, 5, 45), (0, 7, 24), (1, 2, 45), (1, 4, 102), (1, 9, 101),
         (2, 6, 21), (3, 4, 49), (3, 5, 69), (3, 6, 96), (3, 7, 47),
         (3, 8, 87), (4, 5, 65), (4, 6, 69), (4, 7, 70), (4, 8, 60),
         (4, 9, 45), (5, 7, 37), (5, 8, 37), (6, 9, 88), (7, 9, 95),
         (8, 9, 41)]
n = len(pos)
adj = {v: [] for v in range(n)}
for a, b, w in edges:
    adj[a].append((b, w))
    adj[b].append((a, w))
G = nx.Graph()
G.add_weighted_edges_from(edges)


def eid(a, b):
    return next(k for k, (x, y, w) in enumerate(edges) if {x, y} == {a, b})


# Prim from vertex 0, lazy priority queue as on the slides
inTree = [False] * n
pq, prim = [], []
node = 0
for _ in range(n - 1):
    inTree[node] = True
    for nb, w in adj[node]:
        if not inTree[nb]:
            heapq.heappush(pq, (w, node, nb))
    while True:
        w, a, b = heapq.heappop(pq)
        if not inTree[b]:
            break
    prim.append(eid(a, b))
    node = b
mst = {tuple(sorted(e)) for e in nx.minimum_spanning_tree(G).edges}
assert {tuple(sorted(edges[k][:2])) for k in prim} == mst

# Kruskal: edges in increasing weight (ties by index), union-find
parent = list(range(n))


def find(x):
    while parent[x] != x:
        x = parent[x]
    return x


kruskal, accepted = [], 0
for k in sorted(range(len(edges)), key=lambda k: (edges[k][2], k)):
    if accepted == n - 1:
        break
    a, b, w = edges[k]
    ok = find(a) != find(b)
    if ok:
        parent[find(a)] = find(b)
        accepted += 1
    kruskal.append((k, 1 if ok else 0))
assert {tuple(sorted(edges[k][:2])) for k, ok in kruskal if ok} == mst

# Dijkstra from vertex 0
dist = [10**9] * n
dist[0] = 0
done = [False] * n
pq, dij, order = [(0, -1, 0)], [], []
while pq:
    d, a, b = heapq.heappop(pq)
    if done[b]:
        continue
    done[b] = True
    order.append(b)
    if a >= 0:
        dij.append(eid(a, b))
    for nb, w in adj[b]:
        if d + w < dist[nb]:
            dist[nb] = d + w
            heapq.heappush(pq, (dist[nb], b, nb))
ref = nx.single_source_dijkstra_path_length(G, 0)
assert all(dist[v] == ref[v] for v in range(n))

out = ["// written by greedyData.py -- do not edit"]
out.append("pair[] gPos = {" + ", ".join(f"({x/20:.3f}, {y/20:.3f})" for x, y in pos) + "};")
out.append("int[][] gEdges = {" + ", ".join(f"{{{a}, {b}}}" for a, b, w in edges) + "};")
out.append("int[] gW = {" + ", ".join(str(w) for a, b, w in edges) + "};")
out.append("int[] primOrder = {" + ", ".join(map(str, prim)) + "};")
out.append("int[] kruskalEdge = {" + ", ".join(str(k) for k, ok in kruskal) + "};")
out.append("int[] kruskalOk = {" + ", ".join(str(ok) for k, ok in kruskal) + "};")
out.append("int[] dijOrder = {" + ", ".join(map(str, order)) + "};")
out.append("int[] dijEdge = {" + ", ".join(map(str, dij)) + "};")
out.append("int[] dist = {" + ", ".join(map(str, dist)) + "};")
with open("greedy_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
print("prim", [edges[k][:2] for k in prim])
print("kruskal", [(edges[k][:2], edges[k][2], ok) for k, ok in kruskal])
print("dijkstra order", order, "dist", dist)
