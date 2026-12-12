// The sparse set (code/sparseSet.h) for set_algorithms.tex: one frame per
// call, showing index[] (top), member[] (bottom) and the links between them.
// Changed entries are red.  Replaces fastSet.asy.
import myutil;

unitsize(1cm);

int n = 10;
pen call = rgb(0, 0.5, 0), hl = red, link = gray(0.6), unused = gray(0.9);
real yIndex = 2.2, yMember = 0;               // bottoms of the two arrays

int[] index = array(n, -1);
int[] member;

void drawRow(int[] a, int length, real y, string name, int[] changed) {
  for (int i = 0; i < n; ++i) {
    path b = box((i, y), (i + 1, y + 0.8));
    if (i >= length)
      fill(b, unused);
    else if (changed[i] == 1)
      fill(b, rgb(1, 0.88, 0.88));
    draw(b);
    if (i < length)
      label("$" + string(a[i]) + "$", (i + 0.5, y + 0.4),
            changed[i] == 1 ? hl : black);
  }
  label("\texttt{" + name + "}", (0, y + 0.4), W);
}

void frame(string op, string result, int[] oldIndex, int[] oldMember) {
  fill(box((-2.3, -1.4), (n + 0.3, 4.4)), white);
  label("\texttt{" + op + "}" + result, (-2.1, 4.0), E, call);
  int[] ci = array(n, 0), cm = array(n, 0);
  for (int i = 0; i < n; ++i) {
    if (index[i] != oldIndex[i]) ci[i] = 1;
    if (i < member.length && (i >= oldMember.length || member[i] != oldMember[i]))
      cm[i] = 1;
  }
  // index[i] points to position index[i] of member[]
  for (int i = 0; i < n; ++i)
    if (index[i] >= 0)
      draw((i + 0.5, yIndex) -- (index[i] + 0.5, yMember + 0.8),
           ci[i] == 1 ? hl : link, Arrow(5));
  drawRow(index, n, yIndex, "index", ci);
  drawRow(member, member.length, yMember, "member", cm);
  for (int i = 0; i < n; ++i) {
    label(scale(0.8)*Label(string(i)), (i + 0.5, yIndex + 0.8), N, gray(0.3));
    label(scale(0.8)*Label(string(i)), (i + 0.5, yMember), S, gray(0.3));
  }
  label("\texttt{size()} $=" + string(member.length) + "$", (-2.1, -1.0), E);
  ship();
  erase();
}

string boolean(bool b) { return " $\to$ \texttt{" + (b ? "true" : "false") + "}"; }

void add(int i) {
  int[] oi = copy(index), om = copy(member);
  bool ok = index[i] == -1;
  if (ok) {
    index[i] = member.length;
    member.push(i);
  }
  frame("add(" + string(i) + ")", boolean(ok), oi, om);
}

void remove(int i) {
  int[] oi = copy(index), om = copy(member);
  bool ok = index[i] != -1;
  if (ok) {
    int last = member[member.length - 1];
    member[index[i]] = last;
    index[last] = index[i];
    member.pop();
    index[i] = -1;
  }
  frame("remove(" + string(i) + ")", boolean(ok), oi, om);
}

void contains(int i) {
  frame("contains(" + string(i) + ")", boolean(index[i] != -1),
        copy(index), copy(member));
}

frame("SparseSet set(10);", "", copy(index), copy(member));
add(4);
add(9);
add(7);
add(4);
add(1);
contains(9);
contains(5);
remove(9);
add(2);
