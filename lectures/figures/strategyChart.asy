// "Which strategy?": a decision chart for strategies.tex (title, outline
// and summary).  Replaces strategise, a cartoon of unknown origin.
import myutil;

unitsize(1cm);
string[] question = {"A known problem?", "Is $n$ small?", "Splits into independent parts?",
                     "Is the best local choice safe?", "Partial solutions with an order?",
                     "Linear cost and constraints?", "Do constraints prune the search?"};
string[] answer = {"use a known algorithm or library", "brute force, exhaustive search",
                   "divide and conquer", "greedy", "dynamic programming",
                   "linear programming", "backtracking, branch and bound"};
pen qPen = rgb(0.9, 0.95, 1), aPen = rgb(0.9, 1, 0.9), hPen = rgb(1, 0.92, 0.85);
real dy = 1.15, qw = 6.6, aw = 7.0, h = 0.8;

path rbox(pair c, real w, real hh) {           // a box with rounded corners
  real r = 0.15;
  return shift(c)*((-w/2 + r, -hh/2)--(w/2 - r, -hh/2){right}..(w/2, -hh/2 + r)--
                   (w/2, hh/2 - r){up}..(w/2 - r, hh/2)--(-w/2 + r, hh/2){left}..
                   (-w/2, hh/2 - r)--(-w/2, -hh/2 + r){down}..cycle);
}

pair top = (0, 0.9);
filldraw(rbox(top, 3.2, h), gray(0.9), black);
label("a new problem", top);
for (int i = 0; i < question.length; ++i) {
  pair q = (0, -dy*i), a = (qw/2 + 1.2 + aw/2, -dy*i);
  draw((q + (0, i == 0 ? 0.5 : dy - h/2))--(q + (0, h/2)), Arrow(5));
  if (i > 0) label(scale(0.75)*Label("no"), q + (0, dy/2), E);
  filldraw(rbox(q, qw, h), qPen, black);
  label(question[i], q);
  draw((q + (qw/2, 0))--(a - (aw/2, 0)), Arrow(5));
  label(scale(0.75)*Label("yes"), (q + (qw/2, 0) + a - (aw/2, 0))/2, N);
  filldraw(rbox(a, aw, h), aPen, black);
  label(answer[i], a);
}
pair last = (0, -dy*question.length);
draw((last + (0, dy - h/2))--(last + (0, h/2)), Arrow(5));
label(scale(0.75)*Label("no"), last + (0, dy/2), E);
filldraw(rbox(last, qw, h), hPen, black);
label("heuristic search: good, not best", last);
shipout("strategyChart");
