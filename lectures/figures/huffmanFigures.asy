// Huffman figures for file_compression.tex, from huffmanData.py
// (huffman_data.asy); they replace huffman.fig and huffman-construct.fig.
//   huffmanDecode-N   a code tree, its codes, and decoding "bagged"
//   huffmanBuild-N    Huffman's algorithm, one join per frame
// Every frame is drawn from scratch on the same opaque box.
import myutil;
include "huffman_data.asy";

unitsize(1cm);
pen edgePen = black + linewidth(0.9), hot = red, bitPen = gray(0.35),
    codePen = rgb(0, 0.45, 0);
real dy = 0.9;                        // height of one level of a tree

int f = 0;                            // frame number within an animation
void shipFrame(string stem, pair lo, pair hi) {
  picture bg;
  unitsize(bg, 1cm);
  fill(bg, box(lo, hi), white);
  add(bg, currentpicture);
  shipout(stem + "-" + string(f), bg);
  ++f;
  erase();
}

// monospaced text placed one character at a time, so pieces line up
real cw = 0.19;
void mono(string s, pair o, pen p = black, int skip = 0) {
  for (int k = 0; k < length(s); ++k)
    label("\texttt{" + substr(s, k, 1) + "}", o + ((k + skip)*cw, 0), p);
}

// ---- decoding ------------------------------------------------------------------
pair dpos(int k) { return (decX[k], -decDepth[k]*dy); }

void decTree(int[] hl) {
  bool on(int k) { for (int h: hl) if (h == k) return true; return false; }
  for (int k = 1; k < decParent.length; ++k) {
    pair a = dpos(decParent[k]), b = dpos(k);
    bool h = on(k) && on(decParent[k]);
    draw(a--b, h ? hot + linewidth(1.6) : edgePen);
    label(scale(0.8)*Label(string(decBit[k])), (a + b)/2,
          decBit[k] == 0 ? NW : NE, h ? hot : bitPen);
  }
  for (int k = 0; k < decParent.length; ++k) {
    if (decLabel[k] == "") dot(dpos(k), on(k) ? hot : black);
    else label(decLabel[k], dpos(k), S, on(k) ? hot : black);
  }
}

void decTable(int hl = -1) {
  for (int k = 0; k < decSym.length; ++k) {
    pen p = (k == hl) ? hot : black;
    label(decSym[k], (7.6, -0.45*k), p);
    draw((7.85, -0.45*k)--(8.4, -0.45*k), p, Arrow(5));
    mono(decCode[k], (8.65, -0.45*k), p);
  }
}

pair bitsAt = (0.3, -4.7);
void decBits(int upto) {             // pieces 0..upto-1 decoded, upto-1 red
  int at = 0;
  for (int k = 0; k < decPieces.length; ++k) {
    pen p = (k == upto - 1) ? hot : black;
    mono(decPieces[k], bitsAt, p, at);
    if (k < upto) {
      real mid = (at + (length(decPieces[k]) - 1)/2)*cw;
      label("\texttt{" + substr(decWord, k, 1) + "}", bitsAt + (mid, -0.6), p);
      draw(bitsAt + (at*cw - 0.1, -0.25)--bitsAt + ((at + length(decPieces[k]))*cw - 0.17, -0.25), p);
    }
    at += length(decPieces[k]);
  }
}

pair decLo = (-0.5, -5.7), decHi = (9.6, 0.5);
decTree(new int[]);
decTable();
shipFrame("huffmanDecode", decLo, decHi);
decTree(new int[]);
decTable();
decBits(0);
shipFrame("huffmanDecode", decLo, decHi);
for (int k = 0; k < decPieces.length; ++k) {
  decTree(decPath[k]);
  int row = 0;
  for (int s = 0; s < decSym.length; ++s) if (decSym[s] == substr(decWord, k, 1)) row = s;
  decTable(row);
  decBits(k + 1);
  shipFrame("huffmanDecode", decLo, decHi);
}

// ---- building ----------------------------------------------------------------
// leaves on one row; a joined node drawn at the height of its join
real bx = 1.3, by = 0.75;
pair bpos(int k) { return (bldX[k]*bx, bldStep[k]*by); }

void bldTree(int upto, bool showBits) {
  for (int k = 1; k < bldParent.length; ++k) {
    int p = bldParent[k];
    if (bldStep[p] > upto) continue;
    pair a = bpos(p), b = bpos(k);
    bool h = bldStep[p] == upto && !showBits;
    draw(a--b, h ? hot + linewidth(1.6) : edgePen);
    if (showBits)
      label(scale(0.8)*Label(string(bldBit[k])), (a + b)/2,
            bldBit[k] == 0 ? W : E, bitPen);
  }
  for (int k = 0; k < bldParent.length; ++k) {
    if (bldStep[k] > upto) continue;
    bool h = bldStep[k] == upto && upto > 0 && !showBits;
    if (bldLabel[k] != "")
      label(bldLabel[k] + ": " + string(bldWeight[k]), bpos(k), S);
    else
      label(scale(0.9)*Label(string(bldWeight[k])), bpos(k), N, h ? hot : black);
    dot(bpos(k), h ? hot : black);
  }
}

pair textAt = (-0.2, 5.3);
void bldText(bool bits) {
  label("\texttt{" + bldText + "}", textAt, E, codePen);
  if (bits) {
    draw(textAt + (6.6, 0)--textAt + (7.3, 0), Arrow(6));
    label("\texttt{\small " + substr(bldBits, 0, 28) + "\ldots}", textAt + (7.4, 0), E);
    label(string(length(bldBits)) + " bits (" + string(bldFixed)
          + " with 3 bits each)", textAt + (7.4, -0.55), E, fontsize(9pt));
  }
}

void bldTable() {
  for (int k = 0; k < bldSym.length; ++k)
    label(bldSym[k] + ": \texttt{" + bldCode[k] + "}", (8.2, 3.6 - 0.5*k), E, codePen);
}

pair bldLo = (-0.8, -0.8), bldHi = (14.2, 5.8);
f = 0;
int joins = 0;
for (int s: bldStep) joins = max(joins, s);
for (int upto = 0; upto <= joins; ++upto) {
  bldText(false);
  bldTree(upto, false);
  shipFrame("huffmanBuild", bldLo, bldHi);
}
bldText(false);
bldTree(joins, true);
bldTable();
shipFrame("huffmanBuild", bldLo, bldHi);
bldText(true);
bldTree(joins, true);
bldTable();
shipFrame("huffmanBuild", bldLo, bldHi);
