// Queue operations (declare_intentions.tex).  Replaces the old xfig queue.fig.
// Ships queue-0.pdf ... queue-8.pdf for \multipdf{queue}; the frames must stay
// in step with the \pauselevel{=4}, {=6}, {=9} items on the slide.  Each frame
// is complete, on an opaque white background (see eval.asy).
include "queuecells.asy";

int slots = 7;
real left = 2;
real right = left + slots*cell;
int frame = 0;

void ship() {
  shipout("queue-" + string(frame));
  erase();
  ++frame;
}
void background() { fill(box((-1.2, -0.7), (right + 4.2, 1.8)), white); }

string[] full = {"F", "E", "D", "C", "B", "A"};
string[] start = {"E", "D", "C", "B", "A"};
string[] after = {"F", "E", "D", "C", "B"};

background(); drawQueue(start, left, slots); ship();                      // 0
background(); drawQueue(start, left, slots);
label("F", (-0.6, cellH/2)); operation("enqueue(F)", (-0.2, cellH/2), (left - 0.7, cellH/2)); ship();  // 1
background(); drawQueue(full, left, slots);
operation("enqueue(F)", (-0.2, cellH/2), (left - 0.7, cellH/2)); ship();  // 2
background(); drawQueue(full, left, slots); ship();                       // 3
background(); drawQueue(full, left, slots, 5);
label("\texttt{peek()} gives A", (right + 0.3, cellH/2), E); ship();      // 4
background(); drawQueue(full, left, slots); ship();                       // 5
background(); drawQueue(full, left, slots);
operation("dequeue()", (right + 0.2, cellH/2), (right + 2.6, cellH/2)); ship();  // 6
background(); drawQueue(after, left, slots);
operation("dequeue()", (right + 0.2, cellH/2), (right + 2.6, cellH/2));
label("A", (right + 3.0, cellH/2)); ship();                               // 7
background(); drawQueue(after, left, slots); ship();                      // 8
