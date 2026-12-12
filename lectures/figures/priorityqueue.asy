// Priority queue operations (declare_intentions.tex).  Replaces the old xfig
// priorityqueue.fig.  Ships priorityqueue-0.pdf ... -5.pdf for
// \multipdf{priorityqueue}; the frames must stay in step with the
// \pauselevel{=4} item on the slide.  Each frame is complete, on an opaque
// white background (see eval.asy).  Elements are kept in priority order,
// smallest priority at the front (right), which is what findMin() returns.
include "queuecells.asy";

cell = 1.2;
int slots = 5;
real left = 2.5;
real right = left + slots*cell;
int frame = 0;

void ship() {
  shipout("priorityqueue-" + string(frame));
  erase();
  ++frame;
}
void background() { fill(box((-1.5, -0.7), (right + 4.6, 2.6)), white); }

string e(string name, int p) { return name + "\,{\small " + string(p) + "}"; }
string[] start = {e("B",5), e("A",3), e("C",1)};
string[] added = {e("B",5), e("D",4), e("A",3), e("C",1)};
string[] after = {e("B",5), e("D",4), e("A",3)};
// arrow from the label to the gap between B and A, where D goes
void insertArrow() {
  pair gap = (right - 2*cell, cellH + 0.05);   // B|A boundary once 3 items are in
  pair start = (gap.x - 3.2, 2.0);
  draw(start -- gap, linewidth(1), Arrow(8));
  label("\texttt{insert(D,4)}", start, W);
}

background(); drawQueue(start, left, slots); ship();                      // 0
background(); drawQueue(start, left, slots); insertArrow(); ship();       // 1
background(); drawQueue(added, left, slots); insertArrow(); ship();       // 2
background(); drawQueue(added, left, slots, 3);
label("\texttt{findMin()} gives C", (right + 0.3, cellH/2), E); ship();   // 3
background(); drawQueue(added, left, slots);
operation("deleteMin()", (right + 0.2, cellH/2), (right + 2.8, cellH/2)); ship();  // 4
background(); drawQueue(after, left, slots);
operation("deleteMin()", (right + 0.2, cellH/2), (right + 2.8, cellH/2));
label("C", (right + 3.2, cellH/2)); ship();                               // 5
