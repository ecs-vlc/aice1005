// Arrays of numbers drawn as rows of cells, for the search and sort
// animations of analysis.tex: `import arrayfig;`.
// Cell i (0-based) occupies [i, i+1] x [y, y+0.8]; the slides' pseudo-code
// counts from 1, so index labels show i+1.
import myutil;

unitsize(1cm);

real cellH = 0.8;
pen sortedFill = rgb(0.85, 0.92, 1), doneFill = gray(0.88),
    cmpFill = rgb(1, 0.93, 0.7), hl = red, cmpPen = rgb(0, 0.35, 0.9),
    call = rgb(0, 0.5, 0);

pair centre(int i, real y = 0) { return (i + 0.5, y + cellH/2); }

// fills[i] and pens[i] (if given) colour cell i and its number; an empty
// string in text leaves the cell blank
void cells(string[] text, pen[] fills = new pen[], pen[] pens = new pen[],
           real y = 0) {
  for (int i = 0; i < text.length; ++i) {
    path b = box((i, y), (i + 1, y + cellH));
    if (i < fills.length) fill(b, fills[i]);
    draw(b);
    if (text[i] != "")
      label("$" + text[i] + "$", centre(i, y), i < pens.length ? pens[i] : black);
  }
}

string[] strings(int[] a) {
  string[] s;
  for (int v: a) s.push(string(v));
  return s;
}

void indices(int n, real y = 0) {
  for (int i = 0; i < n; ++i)
    label(scale(0.8)*Label(string(i + 1)), (i + 0.5, y), S, gray(0.4));
}

// an arc above the row from cell i to cell j
void hop(int i, int j, pen p = cmpPen, real y = 0, real h = 0.6) {
  pair a = (i + 0.5, y + cellH), b = (j + 0.5, y + cellH);
  draw(a{up} .. (a + b)/2 + (0, h) .. {down}b, p, Arrow(5));
}

// an arc below the row from cell i to cell j
void hopBelow(int i, int j, pen p = cmpPen, real y = 0, real h = 0.5) {
  pair a = (i + 0.5, y), b = (j + 0.5, y);
  draw(a{down} .. (a + b)/2 - (0, h) .. {up}b, p, Arrow(5));
}

// text at the top left: the call in green, then the rest
void caption(string callText, string rest = "", pair at = (0, 2.4)) {
  label("\textsc{" + callText + "}" + rest, at, E, call);
}

void background(pair lo, pair hi) { fill(box(lo, hi), white); }
