settings.outformat="pdf";
size(420,0);

pair[] cities;
cities[0] = (1,0.6);
cities[1] = (0.4, 0.8);
cities[2] = (0.2, 0.7);
cities[3] = (0.0, 0.6);
cities[4] = (0.0, 0.5);
cities[5] = (0.1, 0.3);
cities[6] = (0.5, 0.1);

picture citiespic;
for(int i=0; i<cities.length; ++i) {
  dot(citiespic, cities[i], linewidth(10)+blue);
}
draw(citiespic, box((-0.05,0),(1.05, 0.82)),white);

int picno=0;
void show() {
  add(citiespic);
  string fn = "tsp-count" + string(picno);
  shipout(fn);
  erase();
  ++picno;
}

pair labelpos = (0.25,0.04);
label(citiespic, "Number of tours = ", labelpos, W);

add(citiespic);
show();

for (int i = 0; i<3; ++i) {
  real[] angle;
  for(int j=i+1; j<cities.length; ++j) {
    draw(cities[i]--cities[j], green);
    pair pos = 0.5*(cities[i]+cities[j]);
    fill(circle(pos,0.02),white);
    label("?", pos, green);
    angle.push(angle(cities[j]-cities[i]));
  }
  real maxa, mina;
  if (i>0) {
    maxa = max(angle);
    mina = min(angle);
  } else {
    mina = angle[0];
    maxa = angle[angle.length-1]+2pi;
  }
  draw(arc(cities[i], 0.08, 180/pi*mina, 180/pi*maxa), red);
  string l = "$(N-"+string(i+1)+")$";
  label(l, cities[i]+0.15*expi(0.5*(mina+maxa)), red);
  if (i>0) 
    l = "$\times$" + l;
  label(citiespic, l, labelpos, E);
  labelpos += 0.12;
  if (i>0)
    labelpos += 0.025;
  show();
  draw(citiespic, cities[i]--cities[i+1], linewidth(2));
}

for (int i = 3; i<cities.length-3; ++i) {
  draw(citiespic, cities[i]--cities[i+1], linewidth(2));
}
int i = cities.length-3;
draw(cities[i]--cities[i+1], green);
pair pos = 0.5*(cities[i]+cities[i+1]);
fill(circle(pos,0.02),white);
label("?", pos, green);
draw(cities[i]--cities[i+2], green);
pair pos = 0.5*(cities[i]+cities[i+2]);
fill(circle(pos,0.02),white);
label("?", pos, green);
real mina = angle(cities[i+1]-cities[i]);
real maxa = angle(cities[i+2]-cities[i]);
draw(arc(cities[i], 0.08, 180/pi*mina, 180/pi*maxa), red);
label("$2$", cities[i]+0.15*expi(0.5*(mina+maxa)), red);
label(citiespic, "$\times\,\cdots\,2$", labelpos, E);
show();
draw(citiespic, cities[i]--cities[i+1], linewidth(2));
++i;
draw(citiespic, cities[i]--cities[i+1], linewidth(2));
++i;
draw(citiespic, cities[i]--cities[0], linewidth(2));
labelpos += 0.1;
label(citiespic, "$\,\times\,1 = (N-1)!$", labelpos, E);
show();
