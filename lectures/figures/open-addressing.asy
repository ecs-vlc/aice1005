// Open addressing with linear probing (hashes.tex):
//   linear-probing-0..6  add 34, 12, 55, 17, 63, 73 ("Linear Probing")
//   pile-up              the full table, its cluster shaded
//   hashfind-0..7        find, and what a plain delete breaks
//                        ("Linear Probing Example")
//   lazyremove-0..5      the same with a "deleted" marker ("Lazy Remove in
//                        Action")
// Each frame is complete, on an opaque white background, and the same size.
import hashtable;
unitsize(1cm);

string[] cells = array(slots, "");
pen[] cellPens = array(slots, black);
string DELETED = "deleted";
int n = 0;

string name;
int frameNo;
void ship() { shipout(name + "-" + string(frameNo)); erase(); ++frameNo; }

void clearPens() { cellPens = array(slots, black); }

// add key by linear probing; draws the frame
void add(int key) {
  background();
  operation("add(" + string(key) + ")");
  pipeline(key);
  int i = slotOf(key);
  while (cells[i] != "" && cells[i] != DELETED) {
    probe(i, (i + 1) % slots);
    i = (i + 1) % slots;
  }
  cells[i] = string(key);
  ++n;
  clearPens();
  cellPens[i] = hl;
  table(cells, cellPens);
  loadFactor(n);
  ship();
}

// find key; a deleted marker is passed over, an empty slot stops the search
bool find(int key, bool draw = true) {
  if (draw) { background(); pipeline(key); }
  int i = slotOf(key);
  bool found = false;
  while (cells[i] != "") {
    if (cells[i] == string(key)) { found = true; break; }
    if (draw) probe(i, (i + 1) % slots);
    i = (i + 1) % slots;
  }
  if (draw) {
    operation("find(" + string(key) + ")", found ? "true" : "fail",
              found ? probePen : hl);
    clearPens();
    if (found) cellPens[i] = probePen;
    table(cells, cellPens);
    loadFactor(n);
    ship();
  }
  return found;
}

void remove(int key, bool lazy) {
  int i = slotOf(key);
  while (cells[i] != string(key)) i = (i + 1) % slots;
  // the frame that finds it ...
  background(); pipeline(key);
  operation("delete(" + string(key) + ")");
  clearPens(); cellPens[i] = hl;
  table(cells, cellPens); loadFactor(n); ship();
  // ... and the frame after it is removed
  cells[i] = lazy ? DELETED : "";
  --n;
  background();
  operation("delete(" + string(key) + ")", lazy ? "marked deleted" : "slot emptied", hl);
  clearPens(); cellPens[i] = lazy ? deletedPen : black;
  table(cells, cellPens); loadFactor(n); ship();
}

// ---- linear probing
name = "linear-probing"; frameNo = 0;
background(); table(cells); digitLegend(); loadFactor(0); ship();
for (int k : new int[] {34, 12, 55, 17, 63, 73}) add(k);

// ---- the pile-up: shade the runs of full slots
for (int i = 0; i < slots; ++i)
  if (cells[i] != "")
    fill(box((tableX, -(i + 1)*rowH), (tableX + tableW, -i*rowH)),
         rgb(1, 0.85, 0.85));
clearPens();
table(cells, cellPens);
shipout("pile-up");
erase();

string[] full = copy(cells);
int fullN = n;

// ---- find and plain delete
name = "hashfind"; frameNo = 0;
background(); table(cells); loadFactor(n); ship();
assert(find(12));
assert(!find(44));
assert(find(73));
remove(12, false);
assert(find(63));
assert(!find(73));            // 73 is still there, but find stops at slot 7
assert(frameNo == 8);

// ---- lazy delete
cells = copy(full); n = fullN;
name = "lazyremove"; frameNo = 0;
background(); table(cells); loadFactor(n); ship();
assert(find(12));
assert(find(73));
remove(12, true);
assert(find(73));             // the marker lets the search carry on
assert(frameNo == 6);
