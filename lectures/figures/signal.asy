// Wavelet figures for file_compression.tex.  All the numbers come from
// waveletData.py via wavelet_data.asy; this file only draws them.
//   signal_example, haar, haar2   a short signal and its Haar transforms
//   daub4                         two levels of Daub4
//   daub6-N                       compression: transform, threshold, invert
//   noiseReduction-N              the same on a noisy signal
// The animations' frames are opaque and all the same size.
import myutil;
include "wavelet_data.asy";
settings.outformat = "pdf";

pen aPen = heavygreen, dPen = red, a2Pen = blue;

// the samples x[lo..hi-1] as dots at (lo, ...) along an axis at s
void drawsignal(real[] x, pair s=(0,0), pen col=black, real w=1,
                bool tick=true, int lo=0, int hi=x.length, bool axis=true) {
  if (axis) draw(s--(s + (x.length - 1, 0)));
  for (int i = lo; i < hi; ++i) {
    if (tick) draw(s + (i, 0)--s + (i, -1));
    dot(s + (i, x[i]), col + linewidth(w));
  }
}

// ---- Haar --------------------------------------------------------------------
size(300, 0);
drawsignal(haarX, (0, 0), black, 2);
shipout("signal_example");

int h = 32;
drawsignal(haar1, (0, -10), aPen, 2, 0, h);
drawsignal(haar1, (0, -10), dPen, 2, h, 2h, false);
label("$\mathbf{a}$", (16, -14), aPen);
label("$\mathbf{d}$", (48, -14), dPen);
shipout("haar");

drawsignal(haar2, (0, -25), a2Pen, 2, 0, 16);
drawsignal(haar2, (0, -25), aPen, 2, 16, 32, false);
drawsignal(haar2, (0, -25), dPen, 2, 32, 64, false);
label("$\mathbf{a}^2$", (8, -29), a2Pen);
label("$\mathbf{d}^2$", (24, -29), aPen);
label("$\mathbf{d}^1$", (48, -29), dPen);
shipout("haar2");
erase();

// ---- Daub4 -------------------------------------------------------------------
size(300, 0);
drawsignal(d4X, (0, 0), black, 0.8, false);
pair s = (0, -150);
drawsignal(d4Y1, s, aPen, 0.8, false, 0, 320);
drawsignal(d4Y1, s, dPen, 0.8, false, 320, 640, false);
label("$\mathbf{a}^1$", s + (160, -40), aPen);
label("$\mathbf{d}^1$", s + (480, -40), dPen);
s = (0, -300);
drawsignal(d4Y2, s, a2Pen, 0.8, false, 0, 160);
drawsignal(d4Y2, s, aPen, 0.8, false, 160, 320, false);
drawsignal(d4Y2, s, dPen, 0.8, false, 320, 640, false);
label("$\mathbf{a}^2$", s + (80, -40), a2Pen);
label("$\mathbf{d}^2$", s + (240, -40), aPen);
label("$\mathbf{d}^1$", s + (480, -40), dPen);
shipout("daub4");
erase();

// ---- Daub6: compression and noise reduction ------------------------------------
// fixed units and an opaque box, so that every frame is the same size
real u = 300/1100;
unitsize(u);
int frameNo;
string stem;
void shipb() {
  picture bg;
  unitsize(bg, u);
  fill(bg, box((-40, 70), (1060, -520)), white);
  add(bg, currentpicture);
  shipout(stem + "-" + string(frameNo), bg);
  ++frameNo;
}

void sequence(string name, real[] x0, real[] x, real[] y, real[] r, real kept,
              real[] clean = new real[]) {
  stem = name;
  frameNo = 0;
  if (x0.length > 0) {                     // the clean signal first
    drawsignal(x0, (0, 0), black, 0.8, false);
    shipb();
    erase();
    unitsize(u);
  }
  drawsignal(x, (0, 0), black, 0.8, false);
  shipb();
  pair t = (0, -230);          // the coefficients reach about +-170
  drawsignal(y, t, black, 0.9, false);
  label("transformed (4 levels of Daub6)", t + (1024, -45), W, fontsize(9pt));
  shipb();
  draw(t + (0, thresh)--t + (1024, thresh), blue);
  draw(t + (0, -thresh)--t + (1024, -thresh), blue);
  label("keep the " + format("%#.1f", kept) + "\% of values outside the blue lines",
        t + (1024, 45), W, blue + fontsize(9pt));
  shipb();
  pair b = (0, -460);
  if (clean.length > 0)
    for (int i = 0; i + 1 < clean.length; ++i)
      draw(b + (i, clean[i])--b + (i + 1, clean[i + 1]), gray(0.7) + linewidth(1.5));
  drawsignal(r, b, black, 0.8, false);
  label("inverse transform", b + (1024, 60), W, fontsize(9pt));
  shipb();
  erase();
  unitsize(u);
}

sequence("daub6", new real[], compX, compY, compR, compKept);
sequence("noiseReduction", compX, noiseX, noiseY, noiseR, noiseKept, compX);
