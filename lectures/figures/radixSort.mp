verbatimtex
\documentclass{article}
\begin{document}
etex

input boxes;

numeric a[];
n = 9;
for i=0 upto n:
  a[i]:=floor(uniformdeviate 90+10);
endfor;
a[n-1]:=a[3];

u=5mm;
cnt=0;

def drawmidarrow(expr p)=
  drawarrow subpath (0, 0.5*length(p)) of p;
  draw p;
enddef;

ax = -4*u;
def drawarray=
  begingroup
    draw (ax,0)--(ax+u,0)--(ax+u,(n+1)*u)--(ax,(n+1)*u)--cycle;
    for i:=0 upto n:
      label(decimal(a[i]), (ax+0.5u, (n+0.5-i)*u));
      draw (ax,(n-i)*u)--(ax+u,(n-i)*u);
    endfor;
  endgroup;
enddef;

def table =  
  for i=0 upto 9:
    label(decimal(i), (0.5u, (9.5-i)*u));
    draw (u, i*u)--(3u, i*u)--(3u, (i+1)*u)--(u, (i+1)*u)--cycle;
    label("null", (2u, (9.5-i)*u));
  endfor;
enddef;

def vanish(expr xl, yl, xh, yh)=
  fill (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle withcolor white;
enddef;

picture emptynode;
fill (1.1*u,0.15*u)--(2.9*u,0.15*u)--(2.9*u,0.85*u)--(1.1*u,0.85*u)--cycle
withcolor white;
draw (2u,0.5u) withpen pencircle scaled 4;
drawarrow (2u,0.5u)--(4u,0.5u);
draw (4u,0.1u)--(8u,0.1u)--(8u,0.9u)--(4u,0.9u)--cycle;
draw (6u,0.1u)--(6u,0.9u);
label("null",(7u,0.5u));
emptynode := currentpicture;

nl = 5u;
def node(expr nn, hc, n) =
  draw emptynode shifted ((nn-1)*nl, (9-hc)*u);
  label(decimal(n),(5u,-0.5u)) shifted ((nn-1)*nl, (10-hc)*u);
enddef;

numeric nodenum[];
for i=0 upto 9:
  nodenum[i] := 0;
endfor;
numeric nodestore[][];


def showadd(expr i, d) =
  begingroup
    save dd, j;
    dd := 1;
    for j:=2 upto d:
      dd := 10*dd;
    endfor;
    j := (a[i] div dd) mod 10;
    drawmidarrow( (ax+u+3,(9.5-i)*u)--(3,(9.5-j)*u) );
  endgroup
enddef;

def add(expr i, d) =
  dd := 1;
  for j:=2 upto d:
    dd := 10*dd;
  endfor;
  j := (a[i] div dd) mod 10;
  vanish(ax+u+3, 0, 4, 10u);
  vanish(ax+2, (9.9-i)*u, ax+u-2, (9.1-i)*u);
  nodestore[j][nodenum[j]]=a[i];
  nodenum[j] := nodenum[j]+1;
  node(nodenum[j], j, a[i]);
enddef;

def iterate(expr k)=
  if iteri>=nodenum[iterj]:
    iteri:=0;
    forever:
      iterj := iterj+1;
      exitif nodenum[iterj]>0;
    endfor;
  fi;
  vanish((iteri)*nl+4u+2,(10-iterj)*u-2,(iteri)*nl+6u-2,(9-iterj)*u+2);
  label(decimal(nodestore[iterj][iteri]), (ax+0.5u,(9.5-k)*u));
  a[k]:=nodestore[iterj][iteri];
  iteri := iteri+1;
enddef;

  
def frame=
  draw (ax-3,-3)--(ax-3,10u+3)--(18.1u,10u+3)--(18.1u,-3)--cycle withcolor white;
enddef;

beginfig(0)
  frame;
  table;
  drawarray;
endfig;

k=1;
for i=0 upto n:
  beginfig(k)
    frame;
    showadd(i,1);
  endfig;
  k := k+1;
  beginfig(k)
    frame;
    add(i,1);
  endfig;
  k := k+1;  
endfor;
iteri = 0;
iterj = 0;
for i=0 upto n:
  beginfig(k)
    frame;
    iterate(i);
  endfig;
  k := k+1;  
endfor;

numeric nodenum[];
for i=0 upto 9:
  nodenum[i] := 0;
endfor;
numeric nodestore[][];
beginfig(k)
  frame;
  vanish(0,0,18u,10u);
  table;
endfig;
k := k+1;

show "here", a[0], a[1];
for i=0 upto n:
  beginfig(k)
    frame;
    showadd(i,2);
  endfig;
  k := k+1;
  beginfig(k)
    frame;
    add(i,2);
  endfig;
  k := k+1;  
endfor;

iteri := 0;
iterj := 0;
for i=0 upto n:
  beginfig(k)
    frame;
    iterate(i);
  endfig;
  k := k+1;  
endfor;
beginfig(k)
  frame;
  vanish(0,0,18u,10u);
  table;
endfig;

end
