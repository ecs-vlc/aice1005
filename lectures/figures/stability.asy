size(400,100, IgnoreAspect);
import myutil;
import graph;
real f(real t) {return exp(-t);}

draw((0,-0.7)--(0,1.3), Arrow);
draw((0,0)--(16,0), Arrow);
label("$x(t)$", (0,1.3),N);
label("$t$", (16,0), E);
for(int i=0; i<=15; i+=1) {
  draw((i,0)--(i,-0.05));
  if (i%5==0) {
    draw((i,0)--(i,-0.1));
    label(string(i),(i,-0.1), S);
  }
}

real T = 15.6;

label("$\ddot{x}(t) = 2 \dot{x}(t) + 3 \dot{x}(t), \quad x(0)=1, \quad\dot{x}(0)=-1$", (T/2, 1));
draw(graph(f, 0, T, operator--), red+dashed);
ship();

pair x = (1,-1);
real dt = 0.1;
guide g = (0,x.x);
real lastt=0;
for(real t=dt; t<T; t+=dt) {
  x = x + (x.y, 2*x.y + 3*x.x)*dt;
  g = g--(t,x.x);
  if (t-lastt>0.2*T) {
    draw(g, blue);
    ship();
    g = (t,x.x);
    lastt = t;
    //    write(x);
  }
}
g = g--(T,x.x);

draw(g, blue);
ship();
