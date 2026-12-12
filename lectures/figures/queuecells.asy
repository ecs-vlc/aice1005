// Helpers for queue.asy and priorityqueue.asy: a queue drawn as a row of
// cells, back on the left and front on the right.
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(14pt));

real cell = 0.9;      // cell width
real cellH = 0.7;     // cell height
pen highlight = paleyellow;

// draw the cells, the leftmost at x = left; the row of slots is open at
// both ends so it reads as a pipe that elements move along
void drawQueue(string[] items, real left, int slots, int highlightIndex = -1) {
  real right = left + slots*cell;
  draw((left - 0.6, 0) -- (right, 0), linewidth(1));
  draw((left - 0.6, cellH) -- (right, cellH), linewidth(1));
  // items fill the right-hand end of the row
  real start = right - items.length*cell;
  for (int i = 0; i < items.length; ++i) {
    pair a = (start + i*cell, 0);
    if (i == highlightIndex)
      fill(box(a, a + (cell, cellH)), highlight);
    draw(a -- a + (0, cellH));
    label(items[i], a + (cell/2, cellH/2));
  }
  draw((right, 0) -- (right, cellH));
}

// arrow with an operation name above it
void operation(string name, pair start, pair end) {
  draw(start -- end, linewidth(1), Arrow(8));
  label("\texttt{" + name + "}", (start + end)/2, N);
}
