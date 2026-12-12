// A rack of pigeon holes, numbered in reading order like the elements of an
// array (title picture for arrays.tex; replaces a photo from the web).
settings.outformat = "pdf";
unitsize(1cm);
srand(7);   // the same letters in the same holes every run

int rows = 5, cols = 6;
real w = 1.6, h = 1.3;        // size of one hole
real t = 0.12;                // thickness of the wood
pen wood = rgb(0.55, 0.36, 0.20);
pen back = rgb(0.30, 0.18, 0.10);
pen paper = rgb(0.97, 0.96, 0.92);
pen plate = rgb(0.85, 0.72, 0.35);

// one letter or a bundle of letters standing in a hole whose bottom-left is p
void letters(pair p) {
  int k = rand() % 3 + 1;
  for (int i = 0; i < k; ++i) {
    real x = p.x + 0.25 + 0.3*i + 0.2*unitrand();
    real lean = -12 + 24*unitrand();
    real ht = 0.6 + 0.35*unitrand();
    path env = rotate(lean, (x, p.y)) * box((x, p.y), (x + 0.32, p.y + ht));
    filldraw(env, paper, gray(0.5) + linewidth(0.4));
  }
}

// frame and back panel
fill(box((-t, -t), (cols*w + t, rows*h + t)), wood);
for (int r = 0; r < rows; ++r) {
  for (int c = 0; c < cols; ++c) {
    pair p = (c*w + t/2, (rows - 1 - r)*h + t/2);    // row 0 at the top
    fill(box(p, p + (w - t, h - t)), back);
    if (unitrand() < 0.6)
      letters(p);
  }
}
// number plates last, so the holes below do not cover them: each hole's
// index in reading order, on the shelf under it
for (int r = 0; r < rows; ++r) {
  for (int c = 0; c < cols; ++c) {
    pair q = (c*w + w/2, (rows - 1 - r)*h);
    filldraw(box(q - (0.3, 0.13), q + (0.3, 0.13)), plate, gray(0.3) + linewidth(0.3));
    label(scale(0.8)*("\textsf{" + string(r*cols + c) + "}"), q);
  }
}
