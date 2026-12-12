// Reversing the words of a sentence with a stack (arrays.tex, "Using
// MyStack").  The words are pushed one at a time, then popped one at a time.
// Ships stack-rev-0.pdf ... stack-rev-14.pdf for \multipdf{stack-rev}.  The
// frames are not cumulative (the sentences shrink and grow), so each one is
// complete, on an opaque white background: \multipdf shows one frame at a
// time, and the printed handout, which overlays them all, shows the last.
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(14pt));
texpreamble("\usepackage{xcolor}");

string[] words = {"you", "can", "cage", "a", "swallow", "can't", "you"};
int n = words.length;

real boxW = 2.2, boxH = 0.6;           // one word on the stack
pair stackPos = (8.5, 0);              // bottom-left corner of the stack
pen moved = red;                       // the word that has just moved
int frame = 0;

void ship() {
  shipout("stack-rev-" + string(frame));
  erase();
  ++frame;
}

// the stack holding words[0..count-1]; the top one in red if highlightTop
void drawStack(int count, bool highlightTop) {
  real w = boxW + 0.2, h = n*boxH + 0.5;
  draw(stackPos + (0, h) -- stackPos -- stackPos + (w, 0) -- stackPos + (w, h),
       linewidth(1.5));
  for (int i = 0; i < count; ++i) {
    pair a = stackPos + (0.1, 0.1 + i*boxH);
    pen p = (highlightTop && i == count-1) ? moved : black;
    draw(box(a, a + (boxW, boxH - 0.05)), p);
    label(words[i], a + (boxW/2, boxH/2), p);
  }
}

// a sentence, typeset by TeX so the spacing is right; word `mark` in red
void sentence(string[] ws, real y, int mark = -1) {
  string s;
  for (int i = 0; i < ws.length; ++i) {
    string w = (i == mark) ? "\textcolor{red}{" + ws[i] + "}" : ws[i];
    s += (i == 0 ? "" : " ") + w;
  }
  label(s, (0, y), E);
}

void background() { fill(box((-0.3, -0.3), (11.5, n*boxH + 0.6)), white); }

// pushing: the sentence shrinks from the front as its words go on the stack
for (int j = 0; j <= n; ++j) {
  background();
  string[] rest = words[j:];
  label("input:", (0, 3.9), E, gray);
  sentence(rest, 3.3);
  drawStack(j, j > 0);
  ship();
}
// popping: the top word comes off and is added to the output sentence
for (int j = n-1; j >= 0; --j) {
  background();
  string[] out;
  for (int i = n-1; i >= j; --i)
    out.push(words[i]);
  label("output:", (0, 1.4), E, gray);
  sentence(out, 0.8, out.length - 1);
  drawStack(j, false);
  ship();
}
