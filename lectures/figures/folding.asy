// Folding a huge table into a small one (hashes.tex, "Hashing").
// Frames 0 and 1: a table indexed by the whole key (2^800 slots for 100-character
// names) would be almost empty.  Frame 2: a table of 10 slots, indexed by
// a hash of the key.  Complete frames of the same size, for \multipdf.
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(12pt));
pen keyPen = rgb(0.8, 0, 0);

string[] names = {"jim smith", "peter pan", "tom jones"};
real cw = 0.75, ch = 0.75;

void cell(real x, string text = "") {
  draw(box((x, 0), (x + cw, ch)), linewidth(0.5));
  if (text != "") {
    fill(circle((x + cw/2, ch/2), 0.09), keyPen);
    label(rotate(-90)*Label(text), (x + cw/2, -0.1), S, keyPen);
  }
}

void background() { fill(box((-0.3, -3.3), (21.3, 2.3)), white); }

// frame 0: the huge table, with a gap standing for most of it
background();
int[] at = {3, 8, 24};
for (int i = 0; i < 28; ++i) {
  if (i >= 12 && i < 17) continue;          // the gap
  string text = "";
  for (int j = 0; j < at.length; ++j) if (at[j] == i) text = names[j];
  cell(i*cw, text);
}
label("$\cdots$", (14.5*cw, ch/2));
label("$2^{800}$ slots, almost all empty", (14.5*cw, ch + 0.5));
label("\texttt{000\ldots0}", (0, ch + 0.5), E, fontsize(9pt));
label("\texttt{111\ldots1}", (28*cw, ch + 0.5), W, fontsize(9pt));
shipout("folding-0");
shipout("folding-1");          // the same, for the second bullet
erase();

// frame 1: folded into 10 slots
background();
int[] slot = {1, 6, 4};
real x0 = (28 - 10)*cw/2;           // centred under the big table
for (int i = 0; i < 10; ++i) {
  string text = "";
  for (int j = 0; j < slot.length; ++j) if (slot[j] == i) text = names[j];
  cell(x0 + i*cw, text);
  label(string(i), (x0 + i*cw + cw/2, ch), N, fontsize(9pt));
}
label("a table of 10 slots, indexed by $h(\mbox{key}) \bmod 10$", (14*cw, ch + 0.95));
shipout("folding-2");
erase();
