settings.outformat="pdf";
import graph;
size(250,0);

real x0 = 2;
real x1 = 4;
real x2 = 0.5*(x1 - x0);

real ff = 1.4;

real f0(real x) {return 0.25*ff*(x+x0)-0.5*ff;}
real f1(real x) {return 0.125*ff*(x+x0)*sqrt(x+x0)-0.3*ff;}
real f2(real x) {return 0.05*ff*(x+x0)*(x+x0);}

draw(graph(f0,0,x1-x0,operator..), deepblue);
draw(graph(f1,0,x1-x0,operator..), red);
draw(graph(f2,0,x1-x0,operator..), deepgreen);

xaxis("$n$",Arrow);
yaxis(Label("Run Time, $T(n)$",0.5),Arrow);
label("Lower bound, $\Omega(n)$", (x2,f0(x2)), SE, deepblue);
label("T(n)", (x2,f1(x2)), E, red);
label("Upper bound, $O(n^2)$", (x2,f2(x2)), NW, deepgreen);
