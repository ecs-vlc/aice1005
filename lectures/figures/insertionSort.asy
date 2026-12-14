// Insertion sort for analysis.tex.  For each i, one frame takes v = a_i
// out and shows the larger sorted elements moving right; the next puts v
// in its place.  The sorted part is blue.  Replaces insertionsort.mp.
import arrayfig;

int[] a = {37, 84, 23, 69, 50, 90, 39, 74};
int n = a.length;

void frame(string[] text, int sortedTo, pen[] pens, string note) {
  background((-0.3, -1.4), (n + 0.3, 3.0));
  pen[] fills = array(n, white);
  for (int k = 0; k < sortedTo; ++k) fills[k] = sortedFill;
  label(note, (0, 2.4), E, call);
  cells(text, fills, pens);
  indices(n);
}

frame(strings(a), 1, new pen[], "");
ship(); erase();

for (int i = 1; i < n; ++i) {
  int v = a[i];
  int j = i;
  while (j > 0 && a[j-1] > v) --j;    // v goes in position j
  string note = "$i=" + string(i + 1) + "$, $v=" + string(v) + "$: ";
  note += (j == i) ? "already in place"
                   : string(i - j) + (i - j == 1 ? " move" : " moves");

  // take v out; the larger elements a_j .. a_{i-1} move one place right
  string[] text = strings(a);
  text[i] = "";
  frame(text, i, new pen[], note);
  label("$" + string(v) + "$", centre(i, 1.1), hl);
  draw(box((i + 0.1, 1.15), (i + 0.9, 1.85)), hl);
  for (int k = i - 1; k >= j; --k)
    hopBelow(k, k + 1);
  if (j < i)
    draw((i + 0.5, 1.15) .. (j + 0.5, cellH + 0.05), hl + dashed, Arrow(5));
  ship(); erase();

  for (int k = i; k > j; --k) a[k] = a[k-1];
  a[j] = v;
  pen[] pens = array(n, black);
  pens[j] = hl;
  frame(strings(a), i + 1, pens, note);
  ship(); erase();
}
