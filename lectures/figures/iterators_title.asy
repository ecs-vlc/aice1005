// Title picture for iterators.tex: a range of elements, begin() at the
// first, end() one past the last, and ++it stepping between them.
// Replaces an AI-generated cartoon (iterators_cartoon.png).
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(12pt));

string[] items = {"3", "1", "4", "1", "5", "9"};
pen[] fills = {rgb(1, 0.85, 0.7), rgb(0.8, 0.9, 1), rgb(0.85, 1, 0.8),
               rgb(1, 0.95, 0.7), rgb(0.95, 0.85, 1), rgb(1, 0.8, 0.85)};
real w = 1.3, h = 1.3, gap = 0.25;    // size of a cell and the gap between
int n = items.length;

real x(int i) { return i*(w + gap); }  // left edge of cell i

for (int i = 0; i < n; ++i) {
  path c = box((x(i), 0), (x(i) + w, h));
  filldraw(c, fills[i], linewidth(1.2));
  label(scale(1.6)*("\texttt{" + items[i] + "}"), (x(i) + w/2, h/2));
}
// the position one past the last element: not an element
draw(box((x(n), 0), (x(n) + w, h)), gray(0.6) + dashed + linewidth(1));

// ++it between neighbouring positions
for (int i = 0; i < n; ++i)
  draw((x(i) + w/2, h + 0.15){up} .. (x(i) + w + gap/2, h + 0.7)
       .. {down}(x(i+1) + w/2, h + 0.15), blue + linewidth(0.9), Arrow(6));
label("\texttt{++it}", (x(n # 2) + w + gap/2, h + 0.75), N, blue);

// begin() and end()
pen green = rgb(0, 0.5, 0), red = rgb(0.8, 0, 0);
draw((x(0) + w/2, -1.0) -- (x(0) + w/2, -0.1), green + linewidth(1.5), Arrow(8));
label("\texttt{begin()}", (x(0) + w/2, -1.0), S, green);
draw((x(n) + w/2, -1.0) -- (x(n) + w/2, -0.1), red + linewidth(1.5), Arrow(8));
label("\texttt{end()}", (x(n) + w/2, -1.0), S, red);
// *it at an element in the middle
draw((x(3) + w/2, -1.0) -- (x(3) + w/2, -0.1), black + linewidth(1.5), Arrow(8));
label("\texttt{*it} is \texttt{1}", (x(3) + w/2, -1.0), S);
