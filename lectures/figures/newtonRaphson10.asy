import graph;
import myutil;
size(500,200,IgnoreAspect);


//draw((0,-2.2)--(0,2.2), Arrow);
//draw((0,0)-(2.1,0), Arrow);

real f(real x) {return x^6-1.0;}

draw(graph(f,0, 6.1,operator--), red);
xaxis("$x$", 0, 6, Ticks);
yaxis("$x^{6}-1$", Ticks);

picture funcPic = new picture;
add(funcPic, currentpicture);

ship();

real x = 0.5;

for(int i=0; ; ++i) {
  write(x);
  erase();
  add(funcPic);
  dot(x, blue+linewidth(6));
  ship();
  if (i>7)
    break;
  real fx = f(x);
  real fp = 6*x^5;
  draw((x,0)--(x,fx), green+dashed);
  real xhigh = 1.02*x;
  real xlow = x - fx/fp;
  draw((xlow, fx-fp*x+fp*xlow)--(xhigh,fx-fp*x+fp*xhigh), green);
  x = x - fx/fp;
  dot(x, blue+linewidth(6));
  ship();
}

