// From recursion to a loop: Euclid's gcd (recurse.tex, "Implementation of
// GCD").  The code stays in place; only the lines that change are redrawn,
// in red, in the frame where they change.
//   0 the recursive code (tail recursive)
//   1 the call takes new values of a and b
//   2 the tail call becomes a jump back to the start: a while loop
// Ships gcd-0.pdf ... gcd-2.pdf for \multipdf; every frame is complete, on
// an opaque white background, and the same size.
settings.outformat = "pdf";
unitsize(1cm);
texpreamble("\usepackage{courier}");
defaultpen(fontsize(12pt));

pen code = rgb(0, 0.5, 0);           // DarkGreen, as on the code slides
pen changed = red;
real dx = 0.254;                     // width of a Courier character at 12pt
real dy = 0.55;                      // line spacing

// TeX for one line of C++: keywords bold, braces and % escaped
string cppline(string s) {
  s = replace(s, "{", "\{");
  s = replace(s, "}", "\}");
  s = replace(s, "%", "\%");
  string[] keywords = {"long", "return", "while", "true", "if"};
  for (string k: keywords)
    s = replace(s, k, "\textbf{" + k + "}");
  return "\texttt{" + s + "}";
}

// line `row` (0 at the top), indented by `col` characters
void line(int row, int col, string s, pen p = code) {
  label(cppline(s), (col*dx, -row*dy), E, p);
}

string[] caption = {
  "The recursive call is the last thing done: \emph{tail recursion}",
  "Give \texttt{a} and \texttt{b} their new values, then call",
  "Calling again with the new values is just a loop"};

for (int k = 0; k < 3; ++k) {
  fill(box((-0.2, -12.6*dy), (11.0, 0.5*dy)), white);
  line(0, 0, "long gcd(long a, long b)");
  line(1, 0, "{");
  if (k == 2)
    line(2, 2, "while(true) {", changed);
  line(3, 5, "if (b==0) {");
  line(4, 8, "return a;");
  line(5, 5, "}");
  if (k == 0) {
    line(6, 5, "return gcd(b, a%b);");
    line(7, 0, "}");
  } else {
    pen p = (k == 1) ? changed : code;
    line(6, 5, "long c = a%b;", p);
    line(7, 5, "a = b;", p);
    line(8, 5, "b = c;", p);
    if (k == 1)
      line(9, 5, "return gcd(a, b);", changed);
    else
      line(9, 2, "}", changed);
    line(10, 0, "}");
  }
  label("\textsf{" + caption[k] + "}", (0, -11.6*dy), E);
  shipout("gcd-" + string(k));
  erase();
}
