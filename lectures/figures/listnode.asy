// Nodes of linked lists for the figures of links.tex: `import listnode;`.
//
// A ListNode is drawn as a thick box holding two cells, [value | next]; a
// DListNode holds three, [previous | value | next].  Each pointer is a dot
// in its cell.  N(), S(), W(), E() give the y or x coordinate of the faces
// of the box, next() and prev() the dots, so an arrow from one node to the
// next is
//     draw(a.next() -- (b.W(), a.next().y), Arrow);
// Sizes are in units of unitsize (the figures use unitsize(1cm)).
settings.outformat = "pdf";
defaultpen(fontsize(11pt));

real cellW = 0.7;        // width of one cell
real cellH = 0.5;        // height of a cell
real pad = 0.08;         // gap between the cells and the outer box
real dotSize = 4.5;      // linewidth of a pointer's dot
pen thick = linewidth(1.2);
pen thin = linewidth(0.5);
pen changed = red;       // a pointer or value that has just changed

string tt(string s) { return "\texttt{" + s + "}"; }

void pointerDot(pair p, pen q = black) { dot(p, q + linewidth(dotSize)); }

// a cell with lower-left corner a, holding text (maybe nothing)
void cell(pair a, string text = "", pen p = black, pen fillpen = nullpen) {
  path c = box(a, a + (cellW, cellH));
  if (fillpen != nullpen)
    fill(c, fillpen);
  draw(c, p + thin);
  if (text != "")
    label(text, a + (cellW, cellH)/2, p);
}

// "null" in a pointer cell whose centre is c
void nullCell(pair c, pen p = black) {
  label(scale(0.7)*tt("null"), c, p);
}

struct ListNode {
  pair pos;              // centre of the node
  string element;

  void operator init(pair pos, string element) {
    this.pos = pos;
    this.element = element;
  }

  real W() { return pos.x - cellW - pad; }
  real E() { return pos.x + cellW + pad; }
  real N() { return pos.y + cellH/2 + pad; }
  real S() { return pos.y - cellH/2 - pad; }

  // the dot of the next-node pointer
  pair next() { return pos + (cellW/2, 0); }
  // centre of the value cell
  pair value() { return pos - (cellW/2, 0); }
}

// isNull: the next pointer is null (written in the cell instead of a dot)
void draw(ListNode n, pen p = black, bool isNull = false, pen fillpen = white) {
  fill(box((n.W(), n.S()), (n.E(), n.N())), fillpen);
  draw(box((n.W(), n.S()), (n.E(), n.N())), p + thick);
  cell((n.pos.x - cellW, n.pos.y - cellH/2), tt(n.element), p);
  cell((n.pos.x, n.pos.y - cellH/2), p);
  if (isNull)
    nullCell(n.next(), p);
  else
    pointerDot(n.next(), p);
}

real dy = 0.1;           // next pointers run above the middle, previous below

struct DListNode {
  pair pos;
  string element;

  void operator init(pair pos, string element) {
    this.pos = pos;
    this.element = element;
  }

  real W() { return pos.x - 1.5*cellW - pad; }
  real E() { return pos.x + 1.5*cellW + pad; }
  real N() { return pos.y + cellH/2 + pad; }
  real S() { return pos.y - cellH/2 - pad; }

  // the dots sit towards the outer ends of their cells, leaving room for
  // vertical arrows into the cells of a node drawn below
  pair next() { return pos + (cellW + 0.2, dy); }
  pair prev() { return pos - (cellW + 0.2, dy); }
  pair value() { return pos; }
}

// dummy: the dummy node of a list, whose value cell is unused (shaded)
void draw(DListNode n, pen p = black, bool dummy = false, pen fillpen = white) {
  fill(box((n.W(), n.S()), (n.E(), n.N())), fillpen);
  draw(box((n.W(), n.S()), (n.E(), n.N())), p + thick);
  real y = n.pos.y - cellH/2;
  cell((n.pos.x - 1.5*cellW, y), p);
  cell((n.pos.x - 0.5*cellW, y), dummy ? "" : tt(n.element), p,
       dummy ? gray(0.8) : nullpen);
  cell((n.pos.x + 0.5*cellW, y), p);
  pointerDot(n.next(), p);
  pointerDot(n.prev(), p);
}

// A pointer variable (head, tail, ...): a small box with its name above
struct Pointer {
  pair pos;              // the dot, at the centre of the box
  string name;

  void operator init(pair pos, string name) {
    this.pos = pos;
    this.name = name;
  }

  pair dot() { return pos; }
  real W() { return pos.x - cellW/2; }
  real E() { return pos.x + cellW/2; }
  real N() { return pos.y + cellH/2; }
  real S() { return pos.y - cellH/2; }
}

void draw(Pointer v, pen p = black) {
  draw(box((v.W(), v.S()), (v.E(), v.N())), p + thin);
  label(tt(v.name), (v.pos.x, v.N()), N, p);
  pointerDot(v.pos, p);
}

// A counter such as noElements: its value in a box, its name below
void counter(pair pos, string name, string value, pen p = black) {
  draw(box(pos - (cellW/2, cellH/2), pos + (cellW/2, cellH/2)), thin);
  label(tt(value), pos, p);
  label(tt(name), pos - (0, cellH/2), S);
}

// an arrow from a pointer's dot along a path of straight segments
void link(path g, pen p = black) {
  draw(g, p + linewidth(0.8), Arrow(7));
}
