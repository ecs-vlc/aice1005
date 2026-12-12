// A min-heap (heaps.tex): aheap.pdf, the example on "Heaps" (replaces
// aheap.fig), and heap-title.pdf, the same heap as a tree with the array
// that stores it underneath (title and outline).  The heap is given in
// level order, the order it has in the array: the children of entry i are
// entries 2i+1 and 2i+2.
import bintree;
unitsize(1cm);

int[] heap = {2, 5, 12, 8, 7, 13, 17, 13, 12, 9, 7, 14};

// check the heap property: no child is smaller than its parent
for (int i = 1; i < heap.length; ++i)
  assert(heap[(i - 1) # 2] <= heap[i], "not a heap at " + string(i));

// build the tree by position (a heap is not a search tree, so not with
// insert), and place it by level order: node i at depth d is the k-th of
// the 2^d positions on its level
BNode[] node;
for (int i = 0; i < heap.length; ++i) {
  BNode n = new BNode;
  n.key = heap[i];
  n.label = string(heap[i]);
  node.push(n);
}
for (int i = 0; i < heap.length; ++i) {
  if (2i + 1 < heap.length) node[i].left = node[2i + 1];
  if (2i + 2 < heap.length) node[i].right = node[2i + 2];
}
real width = 11.0, dy = 1.1;
for (int i = 0; i < heap.length; ++i) {
  int d = floor(log(i + 1)/log(2) + 1e-9), k = i + 1 - 2^d;
  node[i].pos = ((k + 0.5)*width/2^d, -d*dy);
}

drawTree(node[0]);
shipout("aheap");

// the array underneath, entry i under its index
real cw = width/heap.length, y = -4*dy - 0.6;
for (int i = 0; i < heap.length; ++i) {
  pair a = (i*cw, y);
  draw(box(a, a + (cw, 0.7)), linewidth(0.6));
  label(string(heap[i]), a + (cw/2, 0.35));
  label(scale(0.7)*Label(string(i)), a + (cw/2, 0), S, gray(0.4));
}
shipout("heap-title");
erase();
