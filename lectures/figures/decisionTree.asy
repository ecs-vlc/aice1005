// The decision tree of insertion sort on three elements (a, b, c), for
// analysis.tex.  Each diamond is a comparison; the red text above it is
// the order of the array when it is made.  Replaces decisionTree.mp.
import myutil;

unitsize(1cm);
pen state = red, yes = rgb(0, 0.5, 0), no = rgb(0.75, 0, 0);

path diamond(pair c) {
  return shift(c)*((-1.1, 0) -- (0, 0.6) -- (1.1, 0) -- (0, -0.6) -- cycle);
}
path leafBox(pair c) { return box(c - (1.05, 0.35), c + (1.05, 0.35)); }

void test(pair c, string q, string order) {
  filldraw(diamond(c), white);
  label("$" + q + "$", c);
  label("\textsf{" + order + "}", c + (0.45, 0.4), NE, state + fontsize(9pt));
}
void leaf(pair c, string s) {
  filldraw(leafBox(c), rgb(0.85, 0.92, 1));
  label("$" + s + "$", c);
}
void edge(pair start, pair to, bool isYes, bool toLeaf) {
  pair a = start + (isYes ? (-1.1, 0) : (1.1, 0));
  pair b = to + (0, toLeaf ? 0.35 : 0.95);
  draw(a -- (b.x, a.y) -- b, Arrow(5));
  label(isYes ? "yes" : "no", (a + (b.x, a.y))/2, N,
        (isYes ? yes : no) + fontsize(9pt));
}

pair r = (0, 0);
pair L = (-4, -2.4), R = (4, -2.4);
pair LL = (-6, -4.8), LR = (-2, -4.8), RL = (2, -4.8), RR = (6, -4.8);
pair LRL = (-3.2, -7.2), LRR = (-0.8, -7.2), RRL = (4.8, -7.2), RRR = (7.2, -7.2);

test(r, "a \le b", "abc");
edge(r, L, true, false);   edge(r, R, false, false);
test(L, "b \le c", "abc");
test(R, "a \le c", "bac");
edge(L, LL, true, true);   edge(L, LR, false, false);
edge(R, RL, true, true);   edge(R, RR, false, false);
leaf(LL, "a \le b \le c");
test(LR, "a \le c", "acb");
leaf(RL, "b \le a \le c");
test(RR, "b \le c", "bca");
edge(LR, LRL, true, true); edge(LR, LRR, false, true);
edge(RR, RRL, true, true); edge(RR, RRR, false, true);
leaf(LRL, "a \le c \le b");
leaf(LRR, "c \le a \le b");
leaf(RRL, "b \le c \le a");
leaf(RRR, "c \le b \le a");
shipout("decisionTree");
erase();
