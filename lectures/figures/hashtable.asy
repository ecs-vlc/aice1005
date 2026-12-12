// Hash tables for the figures of hashes.tex: `import hashtable;`.
//
// A table of 10 slots drawn as a column, slot 0 at the top, with the hash
// function on the left as a pipeline: the key, then d2 + 3 d1 (d1 is the
// units digit, d2 the tens digit), then mod 10, then an arrow to the slot.
// The open-addressing figures write keys in the slots; the chaining figures
// hang linked lists (from listnode.asy) off them.  Every frame gets an
// opaque white background of the same size.
import listnode;

real rowH = 0.62;                 // height of one slot
real tableX = 8.0, tableW = 1.3;  // left edge and width of the table
int slots = 10;
pen call = rgb(0.6, 0, 0.6), probePen = rgb(0, 0.3, 0.9);
pen deletedPen = gray(0.55);
pen hl = red;                      // the slot just changed

int digitsHash(int key) { return (key # 10) + 3*(key % 10); }
int slotOf(int key) { return digitsHash(key) % slots; }

real rowY(int i) { return -(i + 0.5)*rowH; }          // centre of slot i
pair slotLeft(int i) { return (tableX, rowY(i)); }
pair slotRight(int i) { return (tableX + tableW, rowY(i)); }
pair slotCentre(int i) { return (tableX + tableW/2, rowY(i)); }

void background(real right = 13.5) {
  fill(box((-0.6, -slots*rowH - 1.3), (right, 1.0)), white);
}

// the empty table; contents[i] is written in slot i ("" for empty)
void table(string[] contents = new string[], pen[] pens = new pen[]) {
  for (int i = 0; i < slots; ++i) {
    path c = box((tableX, -(i + 1)*rowH), (tableX + tableW, -i*rowH));
    draw(c, linewidth(0.6));
    label(string(i), slotLeft(i) - (0.15, 0), W, fontsize(10pt));
    if (i < contents.length && contents[i] != "")
      label(contents[i] == "deleted" ? scale(0.75)*Label("deleted") : Label(contents[i]),
            slotCentre(i), i < pens.length ? pens[i] : black);
  }
}

// the hash function applied to key, with an arrow to its slot
void pipeline(int key, pen p = black) {
  real y = rowY(4) - 0.3*rowH;
  pair k = (0.3, y), v = (3.4, y), s = (6.75, y);
  pair b1 = (1.85, y), b2 = (5.05, y);
  draw(circle(k, 0.38), p);  label("$" + string(key) + "$", k, p);
  draw(box(b1 - (0.8, 0.3), b1 + (0.8, 0.3)), p);  label("$d_2 + 3d_1$", b1, p);
  draw(circle(v, 0.38), p);  label("$" + string(digitsHash(key)) + "$", v, p);
  draw(box(b2 - (0.95, 0.3), b2 + (0.95, 0.3)), p);  label("$h \bmod 10$", b2, p);
  draw(circle(s, 0.38), p);  label("$" + string(slotOf(key)) + "$", s, p);
  draw((k + (0.38, 0)) -- (b1 - (0.8, 0)), p, Arrow(5));
  draw((b1 + (0.8, 0)) -- (v - (0.38, 0)), p, Arrow(5));
  draw((v + (0.38, 0)) -- (b2 - (0.95, 0)), p, Arrow(5));
  draw((b2 + (0.95, 0)) -- (s - (0.38, 0)), p, Arrow(5));
  draw((s + (0.38, 0)) -- slotLeft(slotOf(key)) - (0.45, 0), p, Arrow(6));
}

void digitLegend() {
  label("$d_1$: units digit, $d_2$: tens digit", (0, rowY(4) - 1.1), E,
        fontsize(9pt));
}

// operation text at the top left, and an optional result after it
void operation(string text, string result = "", pen r = probePen) {
  label("\texttt{" + text + "}", (0, 0.45), E, call);
  if (result != "")
    label(result, (3.2, 0.45), E, r);
}

void loadFactor(int n) {
  label("load factor $\lambda = \frac{" + string(n) + "}{10}$",
        (0, -slots*rowH - 0.55), E);
}

// a probe from slot a to slot b, as an arc on the right of the table
void probe(int a, int b, pen p = probePen) {
  pair s = slotRight(a) + (0.05, 0), e = slotRight(b) + (0.05, 0);
  draw(s{right} .. {left}e, p + linewidth(0.9), Arrow(5));
}
