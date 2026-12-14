// Merge (sort.tex): one frame per element copied into a, comparing b_i
// with c_j.  Replaces merge.mp.
import arrayfig;

int[] b = {6, 10, 12, 22, 59, 91}, c = {9, 10, 20, 21, 92, 99};
int p = b.length, q = c.length;
string[] a = array(p + q, "");
real yb = 2.2, ya = 0;
real cx = p + 1.5;                    // x offset of c

void row(string[] t, real x0, real y, int active, int done, string name) {
  for (int k = 0; k < t.length; ++k) {
    path bx = box((x0 + k, y), (x0 + k + 1, y + cellH));
    if (k < done) fill(bx, doneFill);
    if (k == active) fill(bx, cmpFill);
    draw(bx);
    if (t[k] != "")
      label("$" + t[k] + "$", (x0 + k + 0.5, y + cellH/2), k < done ? gray(0.5) : black);
  }
  label("$\mathbf{" + name + "}$", (x0 - 0.15, y + cellH/2), W);
}

void frame(int i, int j, int k, string note, int fresh = -1, int freshEnd = -1) {
  if (freshEnd < fresh) freshEnd = fresh;
  background((-1.0, -0.9), (p + q + 1.6, 4.0));
  row(strings(b), 0, yb, i < p ? i : -1, i, "b");
  row(strings(c), cx, yb, j < q ? j : -1, j, "c");
  for (int m = 0; m < p + q; ++m) {
    path bx = box((m, ya), (m + 1, ya + cellH));
    bool isNew = m >= fresh && m <= freshEnd && fresh >= 0;
    if (isNew) fill(bx, rgb(1, 0.85, 0.85));
    draw(bx);
    if (a[m] != "") label("$" + a[m] + "$", (m + 0.5, ya + cellH/2), isNew ? hl : black);
  }
  label("$\mathbf{a}$", (-0.15, ya + cellH/2), W);
  label(note, (0, 3.5), E, call);
  ship();
  erase();
}

int i = 0, j = 0, k = 0;
frame(i, j, k, "");
while (i < p && j < q) {
  string note;
  if (b[i] <= c[j]) {
    note = "$b_" + string(i + 1) + " = " + string(b[i]) + " \le c_" + string(j + 1)
      + " = " + string(c[j]) + "$: take $b_" + string(i + 1) + "$";
    a[k] = string(b[i]); ++i;
  } else {
    note = "$b_" + string(i + 1) + " = " + string(b[i]) + " > c_" + string(j + 1)
      + " = " + string(c[j]) + "$: take $c_" + string(j + 1) + "$";
    a[k] = string(c[j]); ++j;
  }
  frame(i, j, k + 1, note, k);
  ++k;
}
int first = k;
while (i < p) { a[k] = string(b[i]); ++k; ++i; }
while (j < q) { a[k] = string(c[j]); ++k; ++j; }
frame(i, j, k, "one array is used up: copy the rest of the other", first, k - 1);
