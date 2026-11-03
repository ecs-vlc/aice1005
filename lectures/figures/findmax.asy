settings.outformat="pdf";
size(150,0);


draw(Label("\texttt{T}", (0,0)), box, 2pt);

draw(Label("\texttt{Comparable<T>}", (-1,0)), box, 2pt);

draw((-0.08,0)--(-0.55,0), Arrow(NoFill));

shipout("findmax");

erase();

draw(Label("\texttt{T}", (0,-0.40)), box, 2pt);

draw(Label("\texttt{S}", (0,0)), box, 2pt);

draw(Label("\texttt{Comparable<S>}", (-1,0)), box, 2pt);

draw((-0.08,0)--(-0.55,0), Arrow(NoFill));
draw((0,-0.3)--(0,-0.1), Arrow(NoFill));

shipout("findmax1");
