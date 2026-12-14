// Merge sort as a picture, for sort.tex: the array is split level by level
// (top half), then merged level by level (bottom half).
//   mergesort8.pdf       n = 8, for the Algorithm slide
//   mergeTime8-0,1,2     n = 8, adding the O(n) width and log2(n) heights
//   mergeTime16.pdf      n = 16, annotated
//   mergeinsort.pdf      n = 16, split only down to 4, then insertion sort
// Replaces mergesort.mp, mergesort16.mp and mergeinsort.mp.
import myutil;

unitsize(1cm);
real w = 0.62, h = 0.5;              // cell width and height
real rowGap = 1.05;                  // vertical distance between rows
real g = 0.35;                       // gap between groups
pen splitPen = gray(0.45), mergePen = rgb(0, 0.35, 0.9), ann = red,
    insPen = rgb(0, 0.5, 0);

// one row: the array split into groups of size s (the last ones may be
// smaller); returns the x of the left edge of each element
real[] xs(int n, int s, real centre) {
  real[] x;
  for (int i = 0; i < n; ++i) x.push(i*w + g*(i # s));
  real width = x[n-1] + w;
  for (int i = 0; i < n; ++i) x[i] += centre - width/2;
  return x;
}

void row(int[] a, int s, real y, real centre = 0) {
  real[] x = xs(a.length, s, centre);
  for (int i = 0; i < a.length; ++i) {
    draw(box((x[i], y), (x[i] + w, y + h)));
    label(scale(0.7)*Label(string(a[i])), (x[i] + w/2, y + h/2));
  }
}

// centre of the group containing element i in a row of group size s
pair groupTop(int n, int s, int i, real y) {
  real[] x = xs(n, s, 0);
  int first = (i # s)*s, last = min(first + s, n) - 1;
  return ((x[first] + x[last] + w)/2, y + h);
}
pair groupBottom(int n, int s, int i, real y) {
  return groupTop(n, s, i, y) - (0, h);
}

int[] sortedGroups(int[] a, int s) {
  int[] b = copy(a);
  for (int first = 0; first < b.length; first += s) {
    int last = min(first + s, b.length);
    int[] part = sort(b[first:last]);
    for (int k = first; k < last; ++k) b[k] = part[k - first];
  }
  return b;
}

// draws the split levels down to group size stop, then (if insertion)
// the sorted small groups, then the merge levels; returns the y of the
// bottom row and the number of levels each way
real mergePicture(int[] a, int stop = 1, bool insertion = false) {
  int n = a.length;
  real y = 0;
  int s = n;
  // split
  while (true) {
    row(a, s, y);
    if (s <= stop) break;
    int t = (s + 1) # 2;
    for (int first = 0; first < n; first += s) {
      pair top = groupBottom(n, s, first, y);
      draw(top -- groupTop(n, t, first, y - rowGap), splitPen, Arrow(4));
      if (first + t < n)
        draw(top -- groupTop(n, t, first + t, y - rowGap), splitPen, Arrow(4));
    }
    s = t;
    y -= rowGap;
  }
  if (insertion) {
    int[] b = sortedGroups(a, s);
    for (int first = 0; first < n; first += s)
      draw(groupBottom(n, s, first, y) -- groupTop(n, s, first, y - rowGap),
           insPen, Arrow(4));
    for (int first = 0; first < n; first += s)
      label(scale(0.6)*Label("insertion sort"),
            (groupBottom(n, s, first, y) + groupTop(n, s, first, y - rowGap))/2,
            E, insPen);
    y -= rowGap;
    row(b, s, y);
  }
  // merge
  while (s < n) {
    int t = 2*s;
    for (int first = 0; first < n; first += s)
      draw(groupBottom(n, s, first, y) -- groupTop(n, t, first, y - rowGap),
           mergePen, Arrow(4));
    s = t;
    y -= rowGap;
    row(sortedGroups(a, s), s, y);
  }
  return y;
}

// a vertical measurement arrow with its label on the right
void heightArrow(real x, real y0, real y1, string text) {
  draw((x - 0.15, y0) -- (x + 0.15, y0) ^^ (x - 0.15, y1) -- (x + 0.15, y1), ann);
  draw((x, y0) -- (x, y1), ann, Arrows(4));
  label(text, (x + 0.1, (y0 + y1)/2), E, ann);
}

int levels(int n) { int k = 0; while (2^k < n) ++k; return k; }

void annotate(int n, real bottom, bool heights, bool widthArrow) {
  real[] x = xs(n, 1, 0);
  real left = x[0], right = x[n-1] + w;
  int k = levels(n);
  if (widthArrow) {
    real y = bottom - 0.5;
    draw((left, y - 0.15) -- (left, y + 0.15) ^^ (right, y - 0.15) -- (right, y + 0.15), ann);
    draw((left, y) -- (right, y), ann, Arrows(4));
    label("$O(n)$ work per level", ((left + right)/2, y), S, ann);
  }
  if (heights) {
    real xa = right + 0.4;
    real yMid = -k*rowGap;           // the row of single elements
    heightArrow(xa, h, yMid + h/2, "$\log_2 n$ levels");
    heightArrow(xa, yMid + h/2, bottom, "$\log_2 n$ levels");
  }
}

// a white background big enough for all three frames of an n = 8 figure
void background(int n, real bottom) {
  real[] x = xs(n, 1, 0);
  fill(box((x[0] - 0.3, bottom - 1.4), (x[n-1] + w + 3.2, h + 0.3)), white);
}

int[] a8 = {52, 17, 84, 31, 9, 66, 23, 40};
int[] a16 = {61, 66, 87, 5, 34, 76, 2, 67, 29, 95, 89, 25, 34, 7, 87, 92};

real b = mergePicture(a8);
shipout("mergesort8");
erase();

for (int f = 0; f < 3; ++f) {
  background(8, -6*rowGap);
  b = mergePicture(a8);
  annotate(8, b, f >= 2, f >= 1);
  shipout("mergeTime8-" + string(f));
  erase();
}

b = mergePicture(a16);
annotate(16, b, true, true);
shipout("mergeTime16");
erase();

b = mergePicture(a16, 4, true);
shipout("mergeinsort");
erase();
