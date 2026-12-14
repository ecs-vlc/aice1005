// Least-significant-digit radix sort in base 10 (sort.tex).  Each pass
// deals the keys one at a time into buckets by one digit (red), then
// collects them back into the array.  The buckets are queues: a key joins
// at the top (the back) and leaves from the bottom (the front), so keys
// with the same digit come back out in the order they went in.  The first
// few moves of each phase are shown one by one, then the rest at once.
// Replaces radixSort.mp.
import arrayfig;
usepackage("xcolor");

int[] a = {29, 51, 13, 79, 43, 26, 52, 11, 37, 51};
int n = a.length;
real bucketW = 1.25, bucketBottom = -5.6, bucketH = 4.0;
pen moved = rgb(1, 0.85, 0.85);

int digit(int x, int d) { return d == 0 ? x % 10 : x # 10; }

// the number with digit d (0 = units, 1 = tens, -1 = none) in red
string show(int x, int d) {
  string tens = string(x # 10), units = string(x % 10);
  if (d == 0) units = "{\color{red}" + units + "}";
  if (d == 1) tens = "{\color{red}" + tens + "}";
  return "$" + tens + units + "$";
}

int[] list;                          // the array; -1 is an empty cell
int[][] buckets = new int[10][];     // each a queue, front first

void frame(int d, string note, int hiList = -1, int hiBucket = -1) {
  background((-0.3, bucketBottom - 1.0), (15.6, 2.0));
  for (int k = 0; k < n; ++k) {
    path b = box((k, 0), (k + 1, cellH));
    if (k == hiList) fill(b, moved);
    draw(b);
    if (list[k] >= 0) label(show(list[k], d), (k + 0.5, cellH/2));
  }
  label(note, (0, 1.5), E, call);
  for (int b = 0; b < 10; ++b) {
    real x = b*bucketW;
    // a tube: in at the top, out at the bottom
    draw((x, bucketBottom + bucketH) -- (x, bucketBottom) ^^
         (x + 1, bucketBottom + bucketH) -- (x + 1, bucketBottom), gray(0.5));
    draw((x, bucketBottom) -- (x + 0.25, bucketBottom) ^^
         (x + 0.75, bucketBottom) -- (x + 1, bucketBottom), gray(0.5));
    label(string(b), (x + 0.5, bucketBottom - 0.15), S, gray(0.4));
    for (int m = 0; m < buckets[b].length; ++m) {
      real y = bucketBottom + 0.05 + m*cellH;
      path c = box((x + 0.05, y), (x + 0.95, y + cellH*0.95));
      bool last = b == hiBucket && m == buckets[b].length - 1;
      if (last) fill(c, moved);
      draw(c);
      label(scale(0.9)*Label(show(buckets[b][m], d)), (x + 0.5, y + cellH*0.475));
    }
  }
  real xr = 9*bucketW + 1.2;          // right of the last bucket
  draw((xr + 0.3, bucketBottom + bucketH + 0.3) -- (xr + 0.3, bucketBottom + bucketH - 0.5),
       gray(0.4), Arrow(5));
  label("in at the back", (xr + 0.5, bucketBottom + bucketH - 0.1), E, gray(0.4) + fontsize(9pt));
  draw((xr + 0.3, bucketBottom + 0.5) -- (xr + 0.3, bucketBottom - 0.3), gray(0.4), Arrow(5));
  label("out at the front", (xr + 0.5, bucketBottom + 0.1), E, gray(0.4) + fontsize(9pt));
  ship();
  erase();
}

void pass(int d, string name, int showDeal, int showCollect) {
  // deal: take keys from the front of the array, add to the back of a bucket
  for (int k = 0; k < n; ++k) {
    int x = list[k];
    list[k] = -1;
    buckets[digit(x, d)].push(x);
    if (k < showDeal)
      frame(d, "deal by the " + name + " digit: $" + string(x)
            + "$ joins the back of bucket " + string(digit(x, d)), k, digit(x, d));
  }
  frame(d, "deal by the " + name + " digit: the rest of the keys");
  // collect: empty the buckets in order, each from its front
  int k = 0;
  for (int b = 0; b < 10; ++b) {
    while (buckets[b].length > 0) {
      int x = buckets[b][0];
      buckets[b].delete(0);
      list[k] = x;
      if (k < showCollect)
        frame(d, "collect: $" + string(x) + "$ leaves the front of bucket "
              + string(b), k);
      ++k;
    }
  }
  frame(d, "collected: sorted by the " + name + " digit");
}

list = copy(a);
frame(-1, "unsorted");
pass(0, "units", 4, 4);
pass(1, "tens", 3, 4);
