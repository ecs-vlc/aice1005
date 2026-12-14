// Selection sort for analysis.tex.  For each i, one frame shows the least
// element of a_i .. a_n and the swap; the next shows the result.  The
// sorted part is blue.  Replaces selectionSort.mp.
import arrayfig;

int[] a = {84, 30, 63, 41, 90, 33, 58, 40};
int n = a.length;

void frame(int sortedTo, pen[] fills, pen[] pens, string note) {
  background((-0.3, -0.8), (n + 0.3, 3.0));
  for (int k = 0; k < sortedTo; ++k) fills[k] = sortedFill;
  label(note, (0, 2.4), E, call);
  cells(strings(a), fills, pens);
  indices(n);
}

frame(0, array(n, white), new pen[], "");
ship(); erase();

for (int i = 0; i < n - 1; ++i) {
  int min = i;
  for (int j = i + 1; j < n; ++j)
    if (a[j] < a[min]) min = j;
  string note = "$i=" + string(i + 1) + "$: least is $a_{" + string(min + 1)
    + "}=" + string(a[min]) + "$";
  if (min == i) note += ", already in place";

  pen[] fills = array(n, white), pens = array(n, black);
  for (int k = i; k < n; ++k) fills[k] = cmpFill;     // searched
  pens[min] = hl;
  frame(i, fills, pens, note);
  if (min != i) {
    hop(i, min, hl, h = 0.5 + 0.08*(min - i));
    hop(min, i, hl, h = 0.5 + 0.08*(min - i));
  }
  ship(); erase();

  int t = a[i]; a[i] = a[min]; a[min] = t;
  pens = array(n, black);
  pens[i] = hl;
  frame(i + 1, array(n, white), pens, note);
  ship(); erase();
}
