settings.outformat="pdf";
size(400,0);

void test(string s, pair p) {
  label(s, p);
  draw(shift(p)*((0,1)--(1,0)--(0,-1)--(-1,0)--cycle));
}

frame f = newframe;
path bb = ellipse(f, Label("start", (0,0)));
add(f);
test("$a\leq b$", (0,3));
