import myutil;
size(500,0);

fill(box((0,0),(1,3)), pink);
fill(box((1,0),(12,3)), lightblue);
fill(box((12,0),(64,3)), lightgreen);

draw((0,0)--(64,0));
draw((0,3)--(64,3));
for(int i=0; i<=64; ++i) {
  draw((i,0)--(i,3));
}

draw((0.5,-1.2)--(0.5,0), red, Arrow);
draw((1,3.2)..(1.2,3.3)..(2,3.4)..(4,3.5)..(6.3,3.4)--(6.5,3.8)--(6.7,3.4)..(9,3.5)..(11,3.4)..(11.8,3.3)..(12,3.2), blue);
label("sign", (0.5,-0.7), S, red);
label("signed exponent", (7,3.4), N, blue);
label("mantissa", (38,-0.1), S, darkgreen);

shipout("realRepresentation");
erase();

draw(box((-0.17,-1.5),(8.1,0.42)),white);

draw((0,0)--(7,0));
draw((0,-0.15)--(0,0.15));
for(int e=-3; e<=3; ++e) {
  real f = 2.0^e;
  for (int j=4; j<8; ++j) {
    if (j==4)
      draw((j*f/8,-0.15)--(j*f/8,0.15));
    else
      draw((j*f/8,-0.1)--(j*f/8,0.1));
  }
}

for(int i=0; i<8; ++i)
  label(string(i), (i, -0.15), S);

ship();

label(rotate(90)*Label("Overflow"), (7,0), E);
draw((7.4,0)--(8,0), Arrow);

ship();

picture insert = new picture;

size(insert, 100,0);

draw(shift(0.25,0)*scale(0.35,0.1)*unitcircle);
fill(insert, shift(0.25,0)*scale(0.35,0.1)*unitcircle, pink);
draw(insert,(0,0)--(0.5,0));
draw(insert,(0,-0.075)--(0,0.075));
for(int e=-3; e<=-1; ++e) {
  real f = 2.0^e;
  for (int j=4; j<8; ++j) {
    if (j==4)
      draw(insert,(j*f/8,-0.075)--(j*f/8,0.075));
    else
      draw(insert,(j*f/8,-0.05)--(j*f/8,0.05));
  }
}

draw(insert,(0,-0.09)--(0.125/2,-0.09), Arrows);
add(insert.fit(), (1,-1));
label("underflow ``hole''", (1,-1.2), S);

ship();


