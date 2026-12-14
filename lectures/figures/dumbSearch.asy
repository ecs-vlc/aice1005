// DumbSearch (linear search) for analysis.tex: one frame per call.
// Replaces dumbSearch.mp.
import arrayfig;

int[] a = {56, 26, 62, 60, 53, 53, 77, 91, 60, 41};

void search(int x) {
  background((-0.3, -0.8), (a.length + 0.3, 3.0));
  pen[] fills = array(a.length, white), pens = array(a.length, black);
  int found = -1;
  if (x >= 0) {
    for (int i = 0; i < a.length; ++i) {
      fills[i] = cmpFill;             // compared
      if (i > 0) hop(i - 1, i);
      if (a[i] == x) { found = i; break; }
    }
    if (found >= 0) { fills[found] = rgb(1, 0.85, 0.85); pens[found] = hl; }
    int k = found >= 0 ? found + 1 : a.length;
    caption("DumbSearch", "$(\mathbf{a}, " + string(x) + ") \to$ \texttt{"
            + (found >= 0 ? "true" : "false") + "}: " + string(k)
            + (k == 1 ? " comparison" : " comparisons"));
  }
  cells(strings(a), fills, pens);
  indices(a.length);
  ship();
  erase();
}

search(-1);   // just the array
search(53);
search(60);
search(12);
