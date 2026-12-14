// Partition (sort.tex), following the slide's pseudo-code: the pivot p is
// a_right; i stops at an element >= p, j at an element <= p, and they
// swap.  Blue cells are known to be <= p, orange ones >= p.
// Replaces the frames of partition.mp.
import arrayfig;

int[] a = {52, 49, 11, 73, 29, 87, 6, 60, 10, 47, 33, 40};
int n = a.length, right = n - 1;
int p = a[right];
pen low = rgb(0.85, 0.92, 1), high = rgb(1, 0.9, 0.75), pivotPen = rgb(0.6, 0, 0.6);

void pointer(int k, string name, pen q, int level = 0) {
  pair at = (k + 0.5, -0.55 - 0.55*level);
  draw(at + (0, 0.25) -- (k + 0.5, -0.05), q, Arrow(4));
  label("$" + name + "$", at, S, q);
}

void frame(int i, int j, string note, bool done = false) {
  background((-0.3, -2.0), (n + 0.3, 3.0));
  pen[] fills = array(n, white), pens = array(n, black);
  for (int k = 0; k < n; ++k) {
    if (k < i) fills[k] = low;
    if (k > j && k < right) fills[k] = high;
  }
  if (done) {
    for (int k = 0; k < n; ++k) fills[k] = k < i ? low : k > i ? high : white;
    pens[i] = pivotPen;
  } else
    pens[right] = pivotPen;
  cells(strings(a), fills, pens);
  for (int k = 0; k < n; ++k)
    label(scale(0.8)*Label(string(k + 1)), (k + 0.5, cellH), N, gray(0.4));
  label("$p = " + string(p) + "$", (n + 0.2, cellH/2), E, pivotPen);
  if (!done) {
    pointer(i, "i", hl);
    if (j >= 0) pointer(j, "j", cmpPen, j == i ? 1 : 0);
  }
  label(note, (0, 2.4), E, call);
  ship();
  erase();
}

string at(int k) { return "a_{" + string(k + 1) + "} = " + string(a[k]); }

int i = 0, j = right - 1;
frame(i, j, "start: $i = 1$, $j = " + string(j + 1) + "$");
while (true) {
  while (a[i] < p) ++i;
  while (j > i && a[j] > p) --j;
  if (i >= j) {
    frame(i, j, "$i$ stops at $" + at(i) + "$; now $i \ge j$: stop");
    break;
  }
  frame(i, j, "$i$ stops at $" + at(i) + "$, $j$ at $" + at(j) + "$");
  int t = a[i]; a[i] = a[j]; a[j] = t;
  ++i; --j;
  frame(i, j, "swap them, then $i \leftarrow i+1$, $j \leftarrow j-1$");
}
int t = a[i]; a[i] = a[right]; a[right] = t;
frame(i, j, "swap $a_i$ with the pivot: $p$ is in place at $" + string(i + 1)
      + "$", true);
