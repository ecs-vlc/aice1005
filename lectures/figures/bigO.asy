settings.outformat="pdf";
size(340,0);

int piccnt = 0;
void out()
{
  // invisible box fixes every frame at the same size; labels reach past 0.5
  draw((-0.6,-0.52)--(3.6,-0.52)--(3.6,0.52)--(-0.6,0.52)--cycle, invisible);
  string fn = "bigO-" + string(piccnt);
  piccnt += 1;
  shipout(fn);
  erase();
}

draw((-0.5,0)--(3.5,0), linewidth(1), Arrow);
draw((0,0)--(0,-0.1));
draw((1,0)--(1,-0.1));
draw((2,0)--(2,-0.1));
draw((3,0)--(3,-0.1));
label("$\Theta(1)$", (0,-0.1),S);
label("$\Theta(n)$", (1,-0.1),S);
label("$\Theta(n^2)$", (2,-0.1),S);
label("$\Theta(n^3)$", (3,-0.1),S);
draw((0.2,0)--(0.2,-0.3));
label("$\Theta(\log(n))$", (0.2,-0.3),S);
draw((0.5,0)--(0.5,-0.1));
label("$\Theta(\sqrt{n})$", (0.5,-0.1),S);
draw((1.2,0)--(1.2,-0.3));
label("$\Theta(n\log(n))$", (1.2,-0.3),S);
out();

draw((-0.5,0)--(1.2,0), magenta+linewidth(1.2));
dot((1.2,0), magenta+linewidth(3.5));
label("$O(n\,\log(n))$", (1.2,0), N, magenta);
out();

label("$6$", (-0.1,0.05), N, red);
draw((0,0.05)--(1.2,0), red, Arrow);
out();

label("$10\log(n)$", (0.25,0.1), N, red);
draw((0.25,0.1)--(1.2,0), red, Arrow);
out();

label("$4n$+1", (0.8,0.1), N, red);
draw((1,0.1)--(1.2,0), red, Arrow);
out();

label("$5n\log(n)+4n+2$", (1.2,0.3), NW, red);
draw((0.9,0.3)--(1,0.2), red, Arrow);
out();
