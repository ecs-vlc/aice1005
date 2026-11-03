import graph;
import stats;
import myutil;
size(450,0);

srand(2);
int piccnt = 0;

real f(real x) {
  real[] C = {1,0.3,0.2,0.5,0.2,0.3,0.4};
  real[] y = {0,0.1,0.2,-0.2,0.6,0.8,-0.7};
  real[] a = {1,5,6,12,9,7,8};
  real res = 0.0;
  for (int i=0; i<C.length; i+=1) {
    real z = a[i]*(x-y[i]);
    res += -C[i]*exp(-z*z);
  }
  return -log(1-res);
}

path p=graph(f,-1,1,operator..);
draw(p);
frame f = bbox(currentpicture,0,0.5);
erase();


real x = -0.8;
real y = f(x);

void step(real T)
{
  draw(p);
  draw((0,-0.95),white);
  draw((x,y), red+linewidth(10));
  real nx = x + 0.1*Gaussrand();
  real ny = f(nx);
  draw((x,y)--(nx,ny), red, Arrow);
  real r = rand()/(1.0+randMax);
  //  write(r,exp((y-ny)/T));
  if (r<exp((y-ny)/T)) {
    x = nx;
    y = ny;
  }
  label("?",(nx,ny),red);
  ship();
  erase();
  draw(p);
  draw((0,-0.95),white);
  draw((x,y), red+linewidth(10));
  ship();
  erase();
}

for(int t=0; t<20; t+=1)
     step(1.0/(1.2*t+3.0));
