import myutil;
size(400,200,IgnoreAspect);

int n = 20;
draw((0,-5)--(0,5), Arrow);
draw((0,0)--(n+0.2,0), Arrow);
for(int i=0; i<=n; ++i) {
  draw((i,0)--(i,0.2));
  label(string(i), (i,0.2), N);
}

for(int i=5; i>=-5; i-=1) {
  draw((0,i)--(-0.05,i));
  label(string(i), (-0.05,i), W);
}

label("Iteration, $n$", (n/2, 1.3), N);
label(rotate(90)*Label("$\log_{10}(|S_n-\exp(5)|)$"), (-1.5,0), W);

label("$\displaystyle S_n = \sum_{i=1}^n \frac{5^i}{i!}$", (10,4));

real x = 5;
real approx = 1;
real tmp = 1;
for (int i=0; i<=n; ++i) {
  dot((i,log10(abs(approx-exp(5)))), blue+linewidth(5));
  write(i,log10(abs(approx-exp(5))));
  tmp *= x/(i+1);
  approx += tmp;
}

