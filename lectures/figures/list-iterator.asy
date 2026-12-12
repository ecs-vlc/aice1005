// An iterator over the singly linked MyList (iterators.tex, "Linked-List
// Iterators").  The iterator is drawn as what it is: a box holding a Node*
// (its member entry).
//   0 the list                     3 ++it: entry = entry->next
//   1 auto it = list.begin();      4 ++it; ++it;  and list.end(), null
//   2 *it is entry->value          5 ++it: null, equal to end(): stop
// Ships list-iterator-0.pdf ... -5.pdf for \multipdf; every frame is
// complete, on an opaque white background, and the same size.
import listnode;
unitsize(1cm);

Pointer head = Pointer((0, 0), "head");
string[] names = {"A", "B", "C", "D"};
ListNode[] list;
for (int i = 0; i < names.length; ++i)
  list.push(ListNode((2.2 + 2.4*i, 0), names[i]));
Pointer it = Pointer((0, -1.8), "it");
Pointer end = Pointer((0, -3.3), "list.end()");
pair code = (1.6, -3.3);              // where the line of code goes
pen codepen = rgb(0, 0.4, 0);

// the iterator's arrow up into node i (i = -1: null)
void iterator(int i, pen p) {
  if (i < 0) {
    filldraw(box((it.W(), it.S()), (it.E(), it.N())), white, p + thin);
    label(tt("it"), (it.pos.x, it.N()), N, p);
    nullCell(it.pos, p);
  } else {
    draw(it, p);
    link(it.dot() -- (list[i].value().x, it.pos.y)
         -- (list[i].value().x, list[i].S()), p);
  }
}

void drawFrame(int k) {
  fill(box((-1.4, -4.2), (10.4, 0.9)), white);
  draw(head);
  link(head.dot() -- (list[0].W(), 0));
  for (int i = 0; i < list.length; ++i) {
    pen p = (k == 2 && i == 0) ? changed : black;
    draw(list[i], p, isNull = (i == list.length - 1));
    if (i < list.length - 1)
      link(list[i].next() -- (list[i+1].W(), 0));
  }
  string line;
  if (k == 1) { iterator(0, changed); line = "auto it = list.begin();"; }
  if (k == 2) { iterator(0, black);   line = "*it  is  A  (entry->value)"; }
  if (k == 3) { iterator(1, changed); line = "++it;  (entry = entry->next)"; }
  if (k == 4) { iterator(3, changed); line = "++it;  ++it;"; }
  if (k == 5) { iterator(-1, changed); line = "++it;  it != list.end() is false: stop"; }
  if (k >= 4) {
    draw(box((end.W(), end.S()), (end.E(), end.N())), thin);
    label(tt("list.end()"), (end.pos.x, end.N()), N);
    nullCell(end.pos);
  }
  if (line != "")
    label(tt(line), code, E, codepen);
}

for (int k = 0; k < 6; ++k) {
  drawFrame(k);
  shipout("list-iterator-" + string(k));
  erase();
}
