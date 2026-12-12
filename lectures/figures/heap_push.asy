import myutil;
import heap;
size(250,0);

// every frame on an opaque white background: the frames change, and the
// printed handout overlays them all
void opaqueShip() {
  static int n = 0;
  picture bg;
  size(bg, 250,0);           // as size() above
  fill(bg, box(min(currentpicture, true), max(currentpicture, true)), white);
  add(bg, currentpicture);
  shipout(outprefix() + "-" + string(n), bg);
  ++n;
}

srand(3);



Heap heap = Heap();

for(int i=0; i<12; ++i) {
  heap.push(rand()%100);
}

heap.graph();
heap.list();
opaqueShip();
heap.push(4, true);


while(!heap.empty())
  write(heap.pop());
