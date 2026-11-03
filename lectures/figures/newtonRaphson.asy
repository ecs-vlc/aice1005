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

real x = 1.8;

for(int i=0; ; ++i) {
  erase();
  add(funcPic);
  dot(x, blue+linewidth(3));
  ship();
  if (i>1)
    break;
  real fx = f(x);
  real fp = 2*x;
  draw((x,0)--(x,fx), green+dashed);
  draw((1.2, fx-fp*x+fp*1.2)--(1.9,fx-fp*x+fp*1.9), green);
  x = x - fx/fp;
  dot(x, blue+linewidth(3));
  ship();
}
