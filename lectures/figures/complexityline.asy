settings.outformat="pdf";
size(340,0);

int piccnt = 0;
void out()
{
  // invisible box fixes every frame at the same size; labels reach past 0.5
  draw((-0.6,-0.52)--(3.6,-0.52)--(3.6,0.52)--(-0.6,0.52)--cycle, invisible);
  string fn = "complexityline-" + string(piccnt);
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
out();

draw((0.2,0)--(0.2,-0.3));
label("$\Theta(\log(n))$", (0.2,-0.3),S);
out();

draw((0.5,0)--(0.5,-0.1));
label("$\Theta(\sqrt{n})$", (0.5,-0.1),S);
out();

draw((1.2,0)--(1.2,-0.3));
label("$\Theta(n\log(n))$", (1.2,-0.3),S);
out();

label("$1$", (-0.5,0.1), N, red);
draw((-0.5,0.1)--(0,0), red, Arrow);
out();

label("$6$", (-0.2,0.3), N, red);
draw((-0.2,0.3)--(0,0), red, Arrow);
out();

label("$10\log(n)$", (0.2,0.1), N, red);
draw((0.2,0.1)--(0.2,0), red, Arrow);
out();

label("$10n$", (0.8,0.1), N, red);
draw((0.8,0.1)--(1,0), red, Arrow);
out();

label("$4n+2$", (1.2,0.3), N, red);
draw((1.2,0.3)--(1,0), red, Arrow);
out();


label("$5n^2+4n+2$", (2,0.2), N, red);
draw((2,0.2)--(2,0), red, Arrow);
out();
