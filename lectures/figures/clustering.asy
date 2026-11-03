settings.outformat="pdf";
size(400,0);

picture lattice;

int nx = 8;
int ny = 8;
for(int i=0; i<nx; i+=1) {
  draw(lattice, (i,-0.5)--(i,ny-0.5));
}
for(int j=0; j<nx; j+=1) {
  draw(lattice, (-0.5,j)--(nx-0.5,j));
}

srand(6);

pair[] stack;
pair[] set;

string tostring(pair p)
{
  return "("+ string(p.x) + ",\,"+ string(p.y) + ")";
}

void showstate()
{
  label("\texttt{uncheckedNodes} $=$", (nx,5.5), E);
  draw(shift(nx+2,3)*((0,2)--(0,0)--(1,0)--(1,2)));
  for(int i=0; i<stack.length; i+=1) {
    label(tostring(stack[i]),(nx+2.5,3.3+0.5*i), heavygreen);
  }
  label("clusterNodes =", (nx,2), E);
  label("$\bigl\{$", (nx+1.3,1.5), E);
  pair p = (nx+1.6,1.5);
  for(int i=0; i<set.length; i+=1) {
    if (p.x>nx+4.1) {
      p = (nx+1.6, p.y-0.5);
    }
    label(tostring(set[i]),p, E);
    p += (1.1,0);
    if (i<set.length-1) {
      label(",",p-(0,0.1));
      p += (0.03,0);
    }
  }
  label("$\bigr\}$", p-(0.1,0.0), E);
}

bool[][] class = new bool[nx][ny];

bool inclass(pair p)
{
  return class[floor(p.x)][floor(p.y)];
}

for(int i=0; i<nx; i+=1) {
  label(lattice, "\small "+string(i), (i,-0.5), S, blue);
  label(lattice, "\small "+string(i), (-0.5,i), W, blue);
  for(int j=0; j<nx; j+=1) {
    class[i][j] = rand()>0.7*randMax;
    if (i==1&&j==6)
      class[i][j] = true;
    if (class[i][j])
      filldraw(lattice, circle((i,j),0.3), black, black);
    else
      filldraw(lattice, circle((i,j),0.3), white, black);
  }
}

add(lattice);
shipout("clustering");

draw(lattice, box((-0.6,-0.6),(nx+5.3,ny-0.4)),white);

int picno=0;

picture annotation;

void out()
{
  erase();
  add(lattice);
  add(annotation);
  showstate();
  string fn = "clustering" + string(picno);
  picno += 1;
  shipout(fn);
  erase(annotation);
}

out();

bool contains(pair[] a, pair p)
{
  for (int i=0; i<a.length; i+=1) {
    if (a[i]==p)
      return true;
  }
  return false;
}

pair[] neighbour(pair p)
{
  pair[] neigh;
  if (p.x>0)
    neigh.push((p.x-1,p.y));
  if (p.x<nx-1)
    neigh.push((p.x+1,p.y));
  if (p.y>0)
    neigh.push((p.x,p.y-1));
  if (p.y<ny-1)
    neigh.push((p.x,p.y+1));
  return neigh;
}

pair p = (2,5);
stack.push(p);
set.push(p);
filldraw(lattice, circle(p,0.3),green,green);
label(annotation, "startNode = (2,5)", (nx,6.5), E);
out();
while (stack.length>0) {
  pair p = stack.pop();
  filldraw(lattice, circle(p,0.3),blue,blue);
  label(annotation, "next = " + tostring(p), (nx,6.5), E, blue);
  out();
  label(annotation, "next = " + tostring(p), (nx,6.5), E, blue);
  filldraw(lattice, circle(p,0.3),blue,blue);
  pair[] neigh = neighbour(p);
  for (int i=0; i<neigh.length; i+=1) {
    if (!contains(set,neigh[i])&&inclass(neigh[i])) {
      set.push(neigh[i]);
      filldraw(lattice, circle(neigh[i],0.3),green,green);
      stack.push(neigh[i]);
    }
  }
  out();
  filldraw(lattice, circle(p,0.3),red,red);
}
