// Binary search for analysis.tex: each frame shows low, mid and high and
// the comparison made; cells already ruled out are grey.
// Replaces binary-search.asy, whose array came from rand().
import arrayfig;

int[] a = {3, 8, 12, 17, 21, 26, 30, 35, 41, 44, 50, 57, 63, 68, 74, 82};
int n = a.length;

// pointer labels under the array; several may share a cell
void pointers(int low, int mid, int high) {
  string[] names = {"low", "mid", "high"};
  int[] at = {low, mid, high};
  pen[] ps = {hl, call, cmpPen};
  for (int k = 0; k < 3; ++k) {
    if (at[k] < 0 || at[k] >= n) continue;
    int below = 0;                    // stack labels that share a cell
    for (int m = 0; m < k; ++m)
      if (at[m] == at[k]) ++below;
    pair p = (at[k] + 0.5, -0.55 - 0.55*below);
    draw(p + (0, 0.25) -- (at[k] + 0.5, -0.05), ps[k], Arrow(4));
    label("\textsf{" + names[k] + "}", p, S, ps[k] + fontsize(9pt));
  }
}

void frame(int x, int low, int mid, int high, string note) {
  background((-0.3, -2.6), (n + 0.3, 3.0));
  pen[] fills = array(n, white), pens = array(n, black);
  for (int i = 0; i < n; ++i)
    if (i < low || i > high) { fills[i] = doneFill; pens[i] = gray(0.5); }
  if (mid >= 0) fills[mid] = cmpFill;
  caption("BinarySearch", "$(\mathbf{a}, " + string(x) + ")$\quad " + note);
  cells(strings(a), fills, pens);
  for (int i = 0; i < n; ++i)
    label(scale(0.8)*Label(string(i + 1)), (i + 0.5, cellH), N, gray(0.4));
  pointers(low, mid, high);
  ship();
  erase();
}

string sub(int i) { return "a_{" + string(i + 1) + "}"; }

void binarySearch(int x) {
  int low = 0, high = n - 1;
  frame(x, low, -1, high, "");
  while (low <= high) {
    int mid = (low + high) # 2;
    if (x > a[mid]) {
      frame(x, low, mid, high, "$" + string(x) + " > " + sub(mid) + " = "
            + string(a[mid]) + "$: low $\leftarrow$ mid $+\,1$");
      low = mid + 1;
    } else if (x < a[mid]) {
      frame(x, low, mid, high, "$" + string(x) + " < " + sub(mid) + " = "
            + string(a[mid]) + "$: high $\leftarrow$ mid $-\,1$");
      high = mid - 1;
    } else {
      frame(x, low, mid, high, "$" + string(x) + " = " + sub(mid)
            + "$: return \texttt{true}");
      return;
    }
  }
  frame(x, low, -1, high, "low $>$ high: return \texttt{false}");
}

binarySearch(63);
binarySearch(20);
