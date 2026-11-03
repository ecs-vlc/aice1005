settings.outformat="pdf";
size(400,0);


real v = 6;
real x = 1.1;

draw(Label("\texttt{Object}", (0,0)), box, 2pt);

draw(Label("\texttt{Number}", (-15,-v)), box, 2pt);
draw(Label("\texttt{String}", (0,-v)), box, 2pt);
draw(Label("\texttt{Shape}", (15,-v)), box, 2pt);

draw((-15,-v+x)--(-15,-0.5v)--(-2,-0.5v)--(-2,-x), Arrow(NoFill));
draw((0,-v+x)--(0,-x), Arrow(NoFill));
draw((15,-v+x)--(15,-0.5v)--(2,-0.5v)--(2,-x), Arrow(NoFill));

draw(Label("\texttt{Integer}", (-20,-2v)), box, 2pt);
draw(Label("\texttt{Double}", (-10,-2v)), box, 2pt);

draw((-20,-2v+x)--(-20,-1.5v)--(-17,-1.5v)--(-17,-v-x), Arrow(NoFill));
draw((-10,-2v+x)--(-10,-1.5v)--(-13,-1.5v)--(-13,-v-x), Arrow(NoFill));

draw(Label("\texttt{Regular}", (5,-2v)), box, 2pt);
draw(Label("\texttt{Rectangle}", (15,-2v)), box, 2pt);
draw(Label("\texttt{Circle}", (25,-2v)), box, 2pt);

draw((5,-2v+x)--(5,-1.5v)--(13,-1.5v)--(13,-v-x), Arrow(NoFill));
draw((15,-2v+x)--(15,-v-x), Arrow(NoFill));
draw((25,-2v+x)--(25,-1.5v)--(17,-1.5v)--(17,-v-x), Arrow(NoFill));

draw(Label("\texttt{Square}", (15,-3v)), box, 2pt);
draw((15,-3v+x)--(15,-2v-x), Arrow(NoFill));
draw((12.2,-3v)--(5,-3v)--(5,-2v-x), Arrow(NoFill));

shipout("Object");

label("is a", (-8.5,-0.5v), N, blue);
label("is a", (0,-v+2x), N, blue);
label("is a", (8.5,-0.5v), N, blue);
label("is a", (-19,-1.5v), N, blue);
label("is a", (-11,-1.5v), N, blue);
label("is a", (8,-1.5v), N, blue);
label("is a", (15,-1.5v-x), N, blue);
label("is a", (19,-1.5v), N, blue);
label("is a", (15,-2.5v-x), N, blue);
label("is a", (10,-3v), N, blue);
shipout("Object1");
