settings.outformat="pdf";
size(300,0);

label("$(x_0\vee \neg x_1 \vee x_2) \wedge (\neg x_0 \vee x_2 \vee \neg x_3) \wedge (x_1 \vee \neg x_2 \vee x_3)$", (1.5,0.5));

int picno=0;
void out() {
  draw(box((-0.3,-1),(3.4,0.6)), white);
  string fn = "vcsat" + string(picno);
  shipout(fn);
  ++picno;
}

out();

struct Var {
  int n;
  pair ppos() {return (n-0.2, 0);}
  pair npos() {return (n+0.2, 0);}
  void pdraw(pen col=white) {
    filldraw(circle(ppos(),0.05), col);
    label("$x_"+string(n)+"$", ppos()+(0,0.05), N);
  }
  void ndraw(pen col=white) {
    filldraw(circle(npos(),0.05), col);
    label("$\neg x_"+string(n)+"$", npos()+(0,0.05), N);
  }
  void draw() {
    draw(ppos()--npos());
    pdraw();
    ndraw();
  }
}

Var[] var;
for (int i=0; i<4; ++i) {
  Var v = new Var;
  v.n = i;
  v.draw();
  var.push(v);
}

struct Clause {
  int n;
  pair pos1() {return (1.5n, -0.5);}
  pair pos2() {return (1.5n-0.2, -0.7);}
  pair pos3() {return (1.5n+0.2, -0.7);}
  void draw1(pen col=white) {
    filldraw(circle(pos1(),0.05), col);
  }
  void draw2(pen col=white) {
    filldraw(circle(pos2(),0.05), col);
  }
  void draw3(pen col=white) {
    filldraw(circle(pos3(),0.05), col);
  }
  void draw() {
    draw(pos1()--pos2()--pos3()--cycle);
    draw1();
    draw2();
    draw3();
  }
}

out();

Clause[] clause;
for (int i=0; i<3; ++i) {
  Clause c = new Clause;
  c.n = i;
  c.draw();
  clause.push(c);
}

out();

picture bones;
add(bones, currentpicture);

draw(clause[0].pos2()--var[0].ppos());
clause[0].draw2();
var[0].pdraw();
out();
draw(clause[0].pos1()--var[1].npos());
draw(clause[0].pos3()--var[2].ppos());


add(bones);

out();

draw(clause[1].pos2()--var[0].npos());
draw(clause[1].pos1()--var[2].ppos());
draw(clause[1].pos3()--var[3].npos());


add(bones);

out();

draw(clause[2].pos2()--var[1].ppos());
draw(clause[2].pos1()--var[2].npos());
draw(clause[2].pos3()--var[3].ppos());


add(bones);

out();

picture problem;

label("Cover all edges using $n+2m = 4 + 2\times3 = 10$ vertices", (1.5,-1), N);

out();

add(problem,currentpicture);

erase();

add(bones);
label("Cover all edges using $n+2m = 4 + 2\times3 = 10$ vertices", (1.5,-1), N);

out();

var[0].pdraw(blue);
var[1].ndraw(blue);
var[2].ndraw(blue);
var[3].pdraw(blue);

out();

clause[0].draw1(blue);
clause[0].draw2(blue);
clause[1].draw2(blue);
clause[1].draw3(blue);
clause[2].draw1(blue);
clause[2].draw3(blue);
out();

erase();

add(problem);
out();

var[0].pdraw(blue);
var[1].ndraw(blue);
var[2].pdraw(blue);
var[3].pdraw(blue);

out();

clause[0].draw1(blue);
clause[0].draw3(blue);
clause[1].draw2(blue);
clause[1].draw3(blue);
clause[2].draw1(blue);
clause[2].draw2(blue);
out();


