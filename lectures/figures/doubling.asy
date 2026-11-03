settings.outformat="pdf";
size(400,0);


filldraw(box((0,0),(32,0.2)));
draw((0,0)--(0,-0.6));
label("0", (0,-2),N);

int sum = 0;
for(int i=1; i<=32; i*=2) {
  draw((i,0)--(i,-0.6));
  string l;
  if (i>1)
    l = string(i)+"\,n";
  else
    l = "n";
  label(l, (i,-2), N);
}
  
