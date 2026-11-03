import graph;
import myutil;
size(500,200,IgnoreAspect);


//draw((0,-2.2)--(0,2.2), Arrow);
//draw((0,0)-(2.1,0), Arrow);

real f(real x) {return x^2-2.0;}

draw(graph(f,0,2,operator..), red);
xaxis("$x$", Ticks);
yaxis("$x^2-2$", Ticks);

picture funcPic = new picture;
add(funcPic, currentpicture);

ship();

real xlow=1;
real xhigh=2;

for(int i=0; ; ++i) {
  erase();
  add(funcPic);
  draw((xlow,0)--(xhigh,0), blue+linewidth(1.5));
  draw((xlow,-0.1)--(xlow,0.1), blue);
  draw((xhigh,-0.1)--(xhigh,0.1), blue);
  ship();
  if (i>5)
    break;
  real xmid = 0.5*(xlow+xhigh);
  label("x", (xmid, 0), blue);
  ship();
  real fmid = f(xmid);
  if (fmid<0)
    xlow = xmid;
  else
    xhigh = xmid;
}
