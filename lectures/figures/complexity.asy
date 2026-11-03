settings.outformat="pdf";
import graph;
size(250,0);


real f0(real x) {return log(x);}
real f1(real x) {return sqrt(x);}
real f2(real x) {return x;}
real f3(real x) {return x*sqrt(x);}
real f4(real x) {return x*x;}
real f5(real x) {return x*x*x;}
real f6(real x) {return exp(x);}
real f7(real x) {return gamma(x+1);}

real inv(real f(real x), real y)
{
  real x0 = 1.0e-6;
  real x1 = 100;
  do {
    real xmid = 0.5*(x0+x1);
    real fmid = f(xmid);
    if (fmid<y)
      x0 = xmid;
    else
      x1 = xmid;
  } while (x1-x0>1.0e-5);
  return x0;
}

draw(graph(f0,1,100,operator..), blue);
draw(graph(f1,1,100,operator..), magenta);
draw(graph(f2,1,100,operator..), red);
draw(graph(f3,1,100,operator..), green);
draw(graph(f4,1,10,operator..), blue);
draw(graph(f5,1,10,operator..), magenta);
//draw(graph(f6,1,10,operator..), red);
//draw(graph(f7,1,6,operator..), green);

clip((0,0)--(100,0)--(100,70)--(0,70)--cycle);

xaxis(Label("$n$",0.5),0,104,RightTicks,Arrow);
yaxis(0,74,LeftTicks,Arrow);

label("$\log(n)$", (100,f0(100)), E, blue);
label("$\sqrt{n}$", (100,f1(100)), E, magenta);
label("$n$", (inv(f2,70),70), NE, red);
label("$n^{3/2}$", (inv(f3,70),70), NE, green);
label("$n^2$", (inv(f4,70),70), NE, blue);
//label("$n^3$", (inv(f5,70),70), N, magenta);
label("$e^{n}$", (inv(f6,70),70), N, magenta);
