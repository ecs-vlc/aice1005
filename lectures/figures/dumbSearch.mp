verbatimtex
\documentclass{article}
\begin{document}
etex

def drawmidarrow(expr p)=
  drawarrow subpath (0, 0.5*length(p)) of p;
  draw p;
enddef;

numeric a[];
n = 9;
for i=0 upto n:
  a[i]:=floor(uniformdeviate 100);
endfor;
a[n-1]:=a[3];

u = 5mm;

def frame=
  draw (-0.7u,-0.6u)--((n+1.1)*u,-0.6u)--((n+1.1)*u,2.41u)--(-0.7u,2.41u)--cycle withcolor white;
enddef;


def find(expr j)=
  fill (-0.5u,0.55u)--((n+0.5)*u,0.55u)--((n+0.5)*u,2.4u)--(-0.5u,2.4u)--cycle withcolor white;
  label("find(" & decimal(j) & ")", (0.5u,2u));
  drawarrow (2u,2u)--(3u,2u);
  numeric i;
  i := 0;
  forever:
    exitunless not (a[i]=j);
    drawmidarrow((i*u,0.6u){up}..((i+1)*u,0.6u));
    i := i + 1;
    exitunless i<=n;
  endfor
  if (i>n):
    label.rt("false", (3.2u,2u));
  else:
    label.rt("true", (3.2u,2u));
  fi
enddef;

beginfig(0)
  frame;
  draw (-0.5u,-0.5u)--((n+0.5)*u,-0.5u)--((n+0.5)*u,0.5u)--(-0.5u,0.5u)--cycle;
  for i=0 upto n:
    draw ((i+0.5)*u,-0.5u)--((i+0.5)*u,0.5u);
    label(decimal(a[i]),(i*u,0));
  endfor;
endfig;

beginfig(1)
    frame;
    find(a[5]);
  endfig;
  
beginfig(2)
    frame;
    find(a[n-1]);
endfig;

beginfig(3)
    frame;
    find(12);
endfig;


end
