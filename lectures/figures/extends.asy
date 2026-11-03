settings.outformat="pdf";
size(130,0);


label("\texttt{T}", (0,0));
label("\texttt{method()}", (0,-0.8));
draw(box((-1.2,-1.3),(1.2,0.4)));
draw((-1.2,-0.4)--(1.2,-0.4));

draw(Label("\texttt{?}", (4,0)), box, 2pt);
label("\texttt{extends}", (2.6,0), N);

draw((3.7,0)--(1.2,0), Arrow(NoFill));

