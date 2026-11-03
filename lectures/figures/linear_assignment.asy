settings.outformat="pdf";
size(200,0);

srand(2);

int n=6;

draw((0,0)--(3,-1), red+linewidth(3));
draw((0,-1)--(3,-2), red+linewidth(3));
draw((0,-2)--(3,-5), red+linewidth(3));
draw((0,-4)--(3,0), red+linewidth(3));
draw((0,-5)--(3,-4), red+linewidth(3));

for(int i=0; i<n; ++i) {
  if (i==n-3)
    continue;
  for(int j=0; j<n; ++j) {
    if (j!=n-3 && rand()>0.5*randMax) {
      draw((0,-i)--(3,-j));
      int r = 1+floor(9.0*rand()/randMax);
      label(string(r), 0.8*(0,-i)+0.2*(3,-j), Fill(white));
    }
  }
}

draw((0,0)--(3,-1));
label("3", 0.8*(0,0)+0.2*(3,-1), Fill(white));

draw((0,-5)--(3,-5));
label("3", 0.8*(0,-5)+0.2*(3,-5), Fill(white));


for(int i=0; i<n; ++i) {
  if (i==n-3) {
    label("\huge $\vdots$", (0,-i));
    label("\huge $\vdots$", (3,-i));
    continue;
  }
  filldraw(circle((0,-i),0.3), white, black);
  filldraw(circle((3,-i),0.3), white, black);
  string idx = (i==n-1)? "n": (i==n-2)? "n-1":string(i);
  label("$A_{"+idx+"}$", (0,-i));
  label("$B_{"+idx+"}$", (3,-i));
}
