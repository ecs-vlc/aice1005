import myutil;
size(50,0);
real x = 1.6;
for(int i=0; i<10; ++i) {
  label(string(x,17), (0,-12*i), E);
  x = sqrt(x);
}
label("$\hspace{4em}\vdots$", (0,-120), E);
for(int i=10; i<50; ++i) {
  x = sqrt(x);
}
label(string(x,17), (0,-132), E);

