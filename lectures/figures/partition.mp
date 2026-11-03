verbatimtex
\documentclass{article}
\begin{document}
etex

numeric a[];
n := 15;
for i=0 upto n:
  a[i]:=floor(uniformdeviate 100);
endfor;

u := 5mm;

def drawarray(suffix a)(expr s, e, pos)=
  begingroup
    save l, p, os;
    pair os;
    l := e-s+1;
    os := pos;
    path pb;
    pb := (0,0)--(0,u)--(l*u,u)--(l*u,0)--cycle;
    draw pb shifted os;
    for i:=s upto e:
      label(decimal(a[i]), ((i-s+0.5)*u,0.5u)+os);
      draw (((i-s+1)*u,0)--((i-s+1)*u,u)) shifted os;
    endfor;
  endgroup;
enddef;


def vanish(expr xl, yl, xh, yh)=
  fill (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle withcolor white;
enddef;

path tri, utri;
tri = (0,1.1u)--(-0.15u,1.4u)--(0.15u,1.4u)--cycle;
utri= (0,-0.1u)--(-0.15u,-0.4u)--(0.15u,-0.4u)--cycle;

def frame=
  pair bl, ur;
  bl = (-0.1, -1.4)*u;
  ur = (n+1.1, 3.4)*u;
  draw bl--(xpart bl, ypart ur)--ur--(xpart ur, ypart bl)--cycle withcolor white;
enddef;

def element(expr i, col)=
  path pp;
  pp := (i*u,0)--(i*u,u)--((i+1)*u,u)--((i+1)*u,0)--cycle;
  fill pp withcolor col;
  draw pp;
  label(decimal(a[i]),((i+0.5)*u,0.5u));
enddef;

p:=a[0];

beginfig(0)
  frame;
  drawarray(a,0,n,(0,0));
  fill utri shifted (0.5u,0);
  fill utri shifted ((n+0.5)*u,0);
  label(btex i etex, (0.5*u,-0.8u));
  label(btex j etex, ((n+0.5)*u,-0.8u));
  label.rt(btex pivot = etex, (0,3u)) withcolor 0.5green;
  label.rt(decimal(a[0]), (3u,3u)) withcolor 0.5green;
endfig;


k:=1;
i:=0;
j:=n;
forever:
  forever:
    exitif a[i] >= p;
    beginfig(k)
      frame;
      element(i,(1,0.6,0.6));
      vanish(i*u,-0.1*u,i*u+u,-1.3*u);
      i := i+1;
      fill utri shifted ((i+0.5)*u,0);
      label(btex i etex, ((i+0.5)*u,-0.8u));
    endfig;
    k:=k+1;
  endfor;
  forever:
    exitif a[j] < p;
    beginfig(k)
      frame;
      element(j,(0.6,0.6,1));
      vanish(j*u,-0.1u,j*u+u,-1.3*u);
      j := j-1;
      fill utri shifted ((j+0.5)*u,0);
      label(btex j etex, ((j+0.5)*u,-0.8u));
    endfig;
    k:=k+1;
  endfor;
  exitif i>=j;
  beginfig(k)
    frame;
    drawdblarrow ((i+0.5)*u, 1.2u)..(0.5*(i+j+1)*u, 2u)..((j+0.5)*u, 1.2u);
  endfig;
  k:=k+1;
  beginfig(k)
    frame;
    vanish((i)*u, 1.05u, (j+1)*u, 2.2*u);
    swap := a[i];
    a[i] := a[j];
    a[j] := swap;
    element(i,white);
    element(j,white);
  endfig;
  k:=k+1;
endfor;


end;
