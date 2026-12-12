// A Sierpinski carpet, the title picture of recurse.tex (replaces
// spk_carpet.png, an image of unknown origin).  Drawn recursively: a square
// is cut into 3x3; the middle is left empty and the other eight are carpets.
settings.outformat = "pdf";
unitsize(1cm);

pen[] shade = {rgb(0.15, 0.25, 0.55), rgb(0.25, 0.45, 0.75),
               rgb(0.45, 0.65, 0.9), rgb(0.7, 0.85, 1)};

// a carpet with lower-left corner a and side s, `level` levels deep
void carpet(pair a, real s, int level) {
  if (level == 0) {                       // base case: a solid square
    fill(box(a, a + (s, s)), shade[level]);
    return;
  }
  real t = s/3;
  for (int i = 0; i < 3; ++i)
    for (int j = 0; j < 3; ++j)
      if (i != 1 || j != 1)               // leave out the middle
        carpet(a + (i*t, j*t), t, level - 1);
  fill(box(a + (t, t), a + (2t, 2t)), shade[min(level, 3)] + opacity(0.35));
}

carpet((0, 0), 9, 4);
draw(box((0, 0), (9, 9)), shade[0] + linewidth(1));
