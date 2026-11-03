verbatimtex
\documentclass{article}
\begin{document}
etex

numeric b[];
n := 5;
for i=0 upto n:
  b[i]:=floor(uniformdeviate 100);
endfor;

numeric c[];
for i=0 upto n:
  c[i]:=floor(uniformdeviate 100);
endfor;
c[0]:=b[0];

def insertionsort(suffix a)=
  for i:=1 upto n:
    j := i; 
    forever:
      exitunless (a[j] < a[j-1]);
      swap := a[j];
      a[j] := a[j-1];
      a[j-1] := swap;
      j := j-1;
      exitunless j>0;
    endfor;
  endfor;
enddef;

insertionsort(b);
insertionsort(c);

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

i:=0;
j:=0;

def comparison=
  z0 = ((0.5+i)*u,-0.1u);
  z1 = ((0.5+j)*u,-0.9u);
  if i>n:
    drawarrow (z1+(0,0.5u))--z1;
  elseif j>n:
    drawarrow (z0+(0,-0.5u))--z0;
  else:
    drawdblarrow z0--z1;
  fi;
%  label(btex $<?$ etex, 1/2[z0,z1]);
enddef;

def vanish(expr xl, yl, xh, yh)=
  fill (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle withcolor white;
enddef;

path tri, utri;
tri = (0,1.1u)--(-0.15u,1.4u)--(0.15u,1.4u)--cycle;
utri= (0,-3.1u)--(-0.15u,-3.4u)--(0.15u,-3.4u)--cycle;

def updateb(expr k)=
  label(decimal(b[i]),((0.5+k)*u,-2.5u));
  path p;
  p := (i*u,0)--(i*u,u)--((i+1)*u,u)--((i+1)*u,0)--cycle;
  fill p withcolor 0.8white;
  draw p;
  label(decimal(b[i]),((0.5+i)*u,0.5u));
  drawarrow ((i+0.5)*u,-0.1u)--((k+0.5)*u,-1.9u);
  vanish(0, 1.05u, (n+1)*u, 2.1u);
  fill tri shifted ((i+1.5)*u,0);
  label(btex i etex, ((i+1.5)*u,1.8u));
enddef;

def updatec(expr k)=
  label(decimal(c[j]),((0.5+k)*u,-2.5u));
  path p;
  p := ((n+2+j)*u,0)--((n+2+j)*u,u)--((n+j+3)*u,u)--((n+j+3)*u,0)--cycle;
  fill p withcolor 0.8white;
  draw p;
  label(decimal(c[j]),((n+2.5+j)*u,0.5u));
  drawarrow ((n+j+2.5)*u,-0.1u)--((k+0.5)*u,-1.9u);
  vanish((n+1)*u, 1.05u, (2n+3)*u, 2.1u);
  fill tri shifted ((n+j+3.5)*u,0);
  label(btex j etex, ((n+j+3.5)*u,1.8u));
enddef;

def merge(expr k)=
  vanish (0,-0.05u,(2n+3)*u,-1.95u);
  if ((i<=n) and (j<=n)):
    if b[i]<=c[j]:
      updateb(k);
      i := i+1;
    else:
      updatec(k);
      j := j+1;
    fi
  elseif i>n:
    updatec(k);
    j := j+1;
  else:
    updateb(k);
    i := i+1;
  fi
  vanish(0,-3.05u,(2*n+2)*u, -4.1u);
  fill utri shifted((k+1.5)*u,0);
  label(btex k etex, ((k+1.5)*u,-3.8u));
enddef;


def frame=
  pair bl, ur;
  bl = (-0.1, -4.2)*u;
  ur = (2*n+4.1, 2.2)*u;
  draw bl--(xpart bl, ypart ur)--ur--(xpart ur, ypart bl)--cycle withcolor white;
enddef;


beginfig(0)
  frame;
  drawarray(b,0,n,(0,0));
  drawarray(c,0,n,((n+2)*u,0));
  draw (0,-3u)--(0,-2u)--((2*n+2)*u,-2u)--((2*n+2)*u,-3u)--cycle;
  for i:=0 upto 2n+1:
    draw ((i+1)*u,-2u)--((i+1)*u,-3u);
  endfor;
  fill tri shifted (0.5u,0);
  fill tri shifted ((n+2.5)*u,0);
  fill utri shifted((0.5)*u,0);
  label(btex i etex, (0.5*u,1.8u));
  label(btex j etex, ((n+2.5)*u,1.8u));
  label(btex k etex, (0.5*u,-3.8u));
endfig;

for k=0 upto 2n+1:
  beginfig(k+1)
    frame;
    merge(k);
  endfig;
endfor;

end;
