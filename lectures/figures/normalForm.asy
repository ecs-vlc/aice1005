import graph3;
import myutil;
import settings;
render = 0;
size(0,320);
size3(320,IgnoreAspect);

// frames are opaque, so the second sequence (which starts again) hides
// the first; the white constraint planes fix every frame's size
int frameNo = 0;
void shipo() {
  frame f = currentpicture.fit();
  frame g;
  fill(g, box(min(f), max(f)), white);
  add(g, f);
  shipout("normalForm-" + string(frameNo), g);
  ++frameNo;
}

triple pa = (0.7, 0, 0);
triple pb = (0, 0.5, 0);
triple pc = (0, 0, 0.6);
real c1 = 0.6;
real c2 = 0.4;
triple p1 = c1*pa + (1-c1)*pb;
triple p2 = c2*pb + (1-c2)*pc;
path3 feasibleRegion = pa--pb--pc--cycle;
triple u = unit(p2-p1);
triple t = pc-pb;
triple v = unit(t-dot(t,u)*u);
real s = (v.y*p1.x/v.x - p1.y + pb.y)/(u.y-v.y*u.x/v.x);
triple p3 = u*s+p1;
path3 constraint1 = shift(p3)*scale3(0.6)*((u+v)--(u-v)--(-u-v)--(-u+v)--cycle);
triple t2 = 3*pc-pb;
triple v2 = unit(t2-dot(t2,u)*u);
path3 constraint2 = shift(p3)*scale3(0.6)*((u+v2)--(u-v2)--(-u-v2)--(-u+v2)--cycle);
path3 commonLine = p3-0.6u--p3+0.6u;
draw(constraint1, white);
draw(constraint2, white);

string toString(triple t) {
  string str = "\footnotesize$\pmatrix{";
  str += string(t.x,2) + "\cr";
  str += string(t.y,2) + "\cr";
  str += string(t.z,2) + "}$";
  return str;
}
		
xaxis3(XZ()*"$x_1$", 0, 1, Arrow3);
yaxis3(YZ()*"$x_2$", 0, 1, Arrow3);
zaxis3(XZ()*"$x_3$", 0, 1, Arrow3);
shipo();
label("$\mbox{equality}\atop\mbox{constraint}$",(0.3,0,0.7));
draw(constraint1);
shipo();
draw(surface(feasibleRegion), pink+opacity(0.5));
draw(feasibleRegion);
label("$\mbox{feasible}\atop\mbox{region}$", (0,0,0));
shipo();
dot(pa, red+linewidth(5));
dot(pb, red+linewidth(5));
dot(pc, red+linewidth(5));
label(toString(pa), pa, W, red);
label(toString(pb), pb, E, red);
label(toString(pc), pc, E, red);
triple p4 =(0.1,0,-0.3);
label("$\mbox{basic feasible}\atop\mbox{points}$", p4, red);
draw(p4+0.4(pa-p4)--pa, red, Arrow3);
draw(p4+0.4(pb-p4)--pb, red, Arrow3);
draw(p4+0.1(pc-p4)--pc, red, Arrow3);
shipo();


erase();
size(0,320);
size3(320,IgnoreAspect);
draw(constraint1, white);
draw(constraint2, white);

xaxis3(XZ()*"$x_1$", 0, 1, Arrow3);
yaxis3(YZ()*"$x_2$", 0, 1, Arrow3);
zaxis3(XZ()*"$x_3$", 0, 1, Arrow3);
draw(constraint1);
draw(surface(feasibleRegion), pink+opacity(0.5));
draw(feasibleRegion);
shipo();
draw(constraint2);
draw(commonLine);
shipo();
draw(p1--p2, blue+linewidth(2));
label("$\mbox{feasible}\atop\mbox{region}$", p3, W, blue);
shipo();
dot(p1, red+linewidth(5));
dot(p2, red+linewidth(5));
label(toString(p1), p1, W, red);
label(toString(p2), p2, E, red);
triple p5 = (0.1,0.25,-0.25);
label("$\mbox{basic feasible}\atop\mbox{points}$", p5, red);
draw(p5+0.35(p1-p5)--p1, red, Arrow3);
draw(p5+0.12(p2-p5)--p2, red, Arrow3);
shipo();

