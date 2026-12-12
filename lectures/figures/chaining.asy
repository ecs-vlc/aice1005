// Separate chaining (hashes.tex): hash-anim-0..7 adds 34, 12, 55, 17, 63,
// 14, 88 ("Separate Chaining"); each new key goes on the front of its
// slot's list, as add() does in the linked-list lecture.  hash-ex.pdf is a
// small table for "Iterating Over a Hash Table"; the order an iterator
// visits its keys is written to stdout.  Complete frames on a white
// background, all the same size.
import hashtable;
unitsize(1cm);

int[][] chains = array(slots, new int[]);
int n = 0, frameNo = 0;
real chainX = tableX + tableW + 1.4, chainDx = 2.1;

void drawChains(int newKey = -1) {
  for (int i = 0; i < slots; ++i) {
    pair c = slotCentre(i);
    if (chains[i].length == 0) {
      label(scale(0.75)*Label("\texttt{null}"), c);
      continue;
    }
    pointerDot(c);
    ListNode[] nodes;
    for (int j = 0; j < chains[i].length; ++j)
      nodes.push(ListNode((chainX + j*chainDx, rowY(i)), string(chains[i][j])));
    link(c -- (nodes[0].W(), rowY(i)));
    for (int j = 0; j < nodes.length; ++j) {
      bool last = (j == nodes.length - 1);
      draw(nodes[j], chains[i][j] == newKey ? hl : black, isNull = last);
      if (!last) link(nodes[j].next() -- (nodes[j+1].W(), rowY(i)));
    }
  }
}

void add(int key) {
  int i = slotOf(key);
  chains[i].insert(0, key);          // on the front of the list
  ++n;
}

void frame(int newKey) {
  background(15.8);
  if (newKey >= 0) { operation("add(" + string(newKey) + ")"); pipeline(newKey); }
  else digitLegend();
  table();
  drawChains(newKey);
  loadFactor(n);
  shipout("hash-anim-" + string(frameNo)); erase(); ++frameNo;
}

frame(-1);
for (int k : new int[] {34, 12, 55, 17, 63, 14, 88}) { add(k); frame(k); }

// ---- a smaller table to iterate over
chains = array(slots, new int[]);
n = 0;
for (int k : new int[] {34, 12, 55, 17, 63}) add(k);
table();
drawChains();
shipout("hash-ex");
erase();
string order;
for (int i = 0; i < slots; ++i)
  for (int k : chains[i]) order += (order == "" ? "" : ", ") + string(k);
write("iteration order: " + order);
