// Doubly linked lists for links.tex:
//   double-entry.pdf         one node and its fields ("Doubly linked list")
//   doubly-linked-list.pdf   a circular list with a dummy node ("Dummy Node")
//   doubly-linked-list-insert-0.pdf ... -5.pdf  ("Time Complexity"):
//     0 the list           3 compare with B: found
//     1 insertAfter(B,C)   4 new node C, pointing to B and D
//     2 compare with A     5 B and D point to C; size 4
// The insert frames are complete, on an opaque white background, and the
// same size, for \multipdf.
import listnode;
unitsize(1cm);

pen call = rgb(0.6, 0, 0.6);
pen object = blue;
real s = 3.0;                    // distance between nodes

// ---------------------------------------------------------------- one node
DListNode A = DListNode((0, 0), "A");
DListNode B = DListNode((s, 0), "B");
DListNode C = DListNode((2s, 0), "C");
draw(A, gray(0.6));
draw(C, gray(0.6));
draw(B, changed);
link(B.next() -- (C.W(), B.next().y), changed);
link(B.prev() -- (A.E(), B.prev().y), changed);
string[] field = {"previous", "value", "next"};
for (int i = 0; i < 3; ++i) {
  pair at = (B.pos.x + 1.6*(i - 1), -1.3);
  label(tt(field[i]), at, changed);
  draw((at + (0, 0.25)) -- (B.pos.x + cellW*(i - 1), B.S()), changed + thin,
       Arrow(5));
}
label("$\cdots$", (A.W(), 0), W, gray(0.6));
label("$\cdots$", (C.E(), 0), E, gray(0.6));
shipout("double-entry");
erase();

// ------------------------------------------------ list with a dummy node
Pointer header = Pointer((0, 0), "header");
string[] names = {"", "A", "B", "D"};     // "" is the dummy node
DListNode[] list;
for (int i = 0; i < names.length; ++i)
  list.push(DListNode((2.8 + s*i, 0), names[i]));
DListNode dummy = list[0], nodeB = list[2], nodeD = list[3];
DListNode nodeC = DListNode(((nodeB.pos.x + nodeD.pos.x)/2, -2.4), "C");
real top = 1.0, bottom = -1.0;   // the links that close the circle

// the list at frame k of the insert animation (k = -1: the static figure)
void drawList(int k) {
  bool spliced = (k >= 5);
  draw(box((-0.9, -2.3), (0.9, 0.9)), object + thin);
  label(tt("LinkedList<T>"), (-0.9, -2.3), SE, object);
  draw(header);
  link(header.dot() -- (dummy.W(), 0));
  counter((0, -1.2), "size", spliced ? "4" : "3", k == 5 ? changed : black);

  for (int i = 0; i < list.length; ++i) {
    pen p = (k == 2 && i == 1) || (k == 3 && i == 2) ? changed : black;
    draw(list[i], p, dummy = (i == 0));
    if (i == list.length - 1)
      break;
    if (spliced && i == 2)
      continue;                  // B and D now point to C instead
    link(list[i].next() -- (list[i+1].W(), dy));
    link(list[i+1].prev() -- (list[i].E(), -dy));
  }
  // the last node points round to the dummy node, and back again
  real x = nodeD.E() + 0.35;
  link(nodeD.next() -- (x, dy) -- (x, top) -- (dummy.pos.x, top)
       -- (dummy.pos.x, dummy.N()));
  link(dummy.prev() -- (dummy.prev().x, bottom) -- (nodeD.pos.x, bottom)
       -- (nodeD.pos.x, nodeD.S()));

  if (k >= 1)
    label(tt("insertAfter(B,C)"), (list[1].pos.x, -2.2), call);
  if (k == 2)
    label(tt("A==B")+"? no", (list[1].pos.x, -1.4), changed);
  if (k == 3)
    label(tt("B==B")+"? yes", (nodeB.pos.x, -1.4), changed);
  if (k >= 4) {
    pen p = (k == 4) ? changed : black;
    draw(nodeC, p);
    link(nodeC.prev() -- (nodeC.prev().x, nodeB.S()), p);
    link(nodeC.next() -- (nodeC.next().x, nodeD.S()), p);
  }
  if (spliced) {
    link(nodeB.next() -- (nodeB.next().x, nodeC.N()), changed);
    link(nodeD.prev() -- (nodeD.prev().x, nodeC.N()), changed);
  }
}

drawList(-1);
shipout("doubly-linked-list");
erase();

for (int k = 0; k < 6; ++k) {
  fill(box((-1.0, -3.1), (nodeD.E() + 0.6, top + 0.3)), white);
  drawList(k);
  shipout("doubly-linked-list-insert-" + string(k));
  erase();
}
