// Evaluating (((7+3)/5)*(7-5)) with a number stack and an operator stack
// (declare_intentions.tex).  Replaces the old xfig eval.fig.
// Ships eval-0.pdf ... eval-14.pdf for \multipdf{eval}.  Every frame is a
// complete picture on an opaque white background: \multipdf shows one frame
// at a time, and in the printed handout, where all frames are overlaid, only
// the last one shows.
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(12pt));

string[] tokens = {"(", "(", "(", "7", "+", "3", ")", "/", "5", ")",
                   "*", "(", "7", "-", "5", ")", ")"};
real tokenWidth = 0.5;
pair exprPos = (0.5, 4.3);
real width = 12, height = 5;   // the same box for every frame

void drawStack(string[] items, pair pos, string name) {
  real w = 1.2, h = 2.4;
  draw(pos + (0, h) -- pos -- pos + (w, 0) -- pos + (w, h), linewidth(1.2));
  for (int i = 0; i < items.length; ++i)
    label(items[i], pos + (w/2, 0.35 + 0.6*i));
  label(name, pos + (w/2, 0), S);
}

int frame = 0;
string[] done;   // reductions so far, listed on the right
// current = index of the token being read (-1: none); stacks may be empty
void ship(int current, bool showStacks, string[] numbers, string[] ops,
          string note = "") {
  fill(box((-0.5, -1), (width, height)), white);
  for (int i = 0; i < tokens.length; ++i) {
    pair p = exprPos + (i*tokenWidth, 0);
    pen tp = (i == current) ? red + fontsize(18pt) : (i < current ? gray : black) + fontsize(16pt);
    label(tokens[i], p, tp);
  }
  if (current >= 0)
    draw(exprPos + (current*tokenWidth, -0.85) -- exprPos + (current*tokenWidth, -0.35),
         red, Arrow(4));
  if (showStacks) {
    drawStack(numbers, (1, 0), "Number");
    drawStack(ops, (4, 0), "Operator");
  }
  if (note != "")
    done.push(note);
  for (int i = 0; i < done.length; ++i)
    label(done[i], (7, 2.2 - 0.6*i), E, (i == done.length - 1 && note != "") ? blue : gray);
  shipout("eval-" + string(frame));
  erase();
  ++frame;
}

string[] none;
ship(-1, false, none, none);
ship(-1, true, none, none);
ship(3, true, new string[] {"7"}, none);
ship(4, true, new string[] {"7"}, new string[] {"+"});
ship(5, true, new string[] {"7", "3"}, new string[] {"+"});
ship(6, true, new string[] {"10"}, none, "\texttt{)}: $7+3 = 10$");
ship(7, true, new string[] {"10"}, new string[] {"/"});
ship(8, true, new string[] {"10", "5"}, new string[] {"/"});
ship(9, true, new string[] {"2"}, none, "\texttt{)}: $10/5 = 2$");
ship(10, true, new string[] {"2"}, new string[] {"*"});
ship(12, true, new string[] {"2", "7"}, new string[] {"*"});
ship(13, true, new string[] {"2", "7"}, new string[] {"*", "-"});
ship(14, true, new string[] {"2", "7", "5"}, new string[] {"*", "-"});
ship(15, true, new string[] {"2", "2"}, new string[] {"*"}, "\texttt{)}: $7-5 = 2$");
ship(16, true, new string[] {"4"}, none, "\texttt{)}: $2\times2 = 4$");
erase();
