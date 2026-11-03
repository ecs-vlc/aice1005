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
  draw (-0.7u,-2.5u)--((n+0.7)*u,-2.5u)--((n+0.7)*u,2u)--(-0.7u,2u)--cycle withcolor white;
enddef;

picture sq;
fill unitsquare shifted (-0.5,-0.5) scaled 0.9u withcolor white;
sq=currentpicture;

def sort_show(expr j)=
  numeric i;
  i := j;
  fill (-0.5u,0.55u)--((n+0.5)*u,0.55u)--((n+0.5)*u,1.8u)--(-0.5u,1.8u)--cycle withcolor white;
  v := a[j];
  forever:
    exitunless (a[i-1]>v);
    drawmidarrow(((i-1)*u,0.6u){dir(45)}..(i*u,0.6u));
    i := i - 1;
    exitunless i>0;
  endfor
  if i<j:
    drawmidarrow((j*u,0.6u){up}..(0.5*(i+j)*u, 1.7u)..(i*u,0.6u){down});
  else:
    drawmidarrow((j*u,0.6u)..(j*u,1.7u){left}..(j*u,0.6u));
  fi
enddef;

def sort_move(expr j)=
  numeric i;
  i := j;
  fill (0,-1.5u)--((n+0.5)*u,-1.5u)--((n+0.5)*u,-0.55u)--(0,-0.55u)--cycle withcolor white;
  fill (-0.5u,0.55u)--((n+0.5)*u,0.55u)--((n+0.5)*u,1.8u)--(-0.5u,1.8u)--cycle withcolor white;
  draw (5u,-1.5u)--((i+0.5)*u,-0.6u);
  v := a[j];
  forever:
    exitunless (a[i-1]>v);
    a[i] := a[i-1];
    draw sq shifted (i*u,0);
    label(decimal(a[i-1]),(i*u,0));
    i := i - 1;
    exitunless i>0;
  endfor
  if i<j:
    draw sq shifted (i*u,0);
    label(decimal(v),(i*u,0));
    a[i] := v;
  fi
enddef;

beginfig(0)
  frame;
  draw (-0.5u,-0.5u)--((n+0.5)*u,-0.5u)--((n+0.5)*u,0.5u)--(-0.5u,0.5u)--cycle;
  for i=0 upto n:
    draw ((i+0.5)*u,-0.5u)--((i+0.5)*u,0.5u);
    label(decimal(a[i]),(i*u,0));
  endfor;
  label("sorted", (3u,-2u));
  label("unsorted", (7u,-2u));
  draw (5u,-1.5u)--(0.5u,-0.6u);
endfig;

for i:=1 upto 2*n:
  beginfig(i)
    frame;
    if ((i mod 2) =1):
      sort_show(i div 2+1);
    else:
      sort_move(i div 2);
    fi
  endfig;
endfor;

end
