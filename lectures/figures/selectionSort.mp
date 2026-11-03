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
  draw (-0.7u,-2.5u)--((n+0.7)*u,-2.5u)--((n+0.7)*u,2.2u)--(-0.7u,2.2u)--cycle withcolor white;
enddef;

picture sq;
fill unitsquare shifted (-0.5,-0.5) scaled 0.9u withcolor white;
sq=currentpicture;

def sort_show(expr i)=
  fill (-0.5u,0.55u)--((n+0.5)*u,0.55u)--((n+0.5)*u,2.1u)--(-0.5u,2.1u)--cycle withcolor white;
  m := i;
  for j:=i upto n:
    if (a[j]<a[m]):
      m := j;
    fi
  endfor
  if m>i:
    drawdblarrow (i*u,0.6u){dir(45)}..(m*u,0.6u);
  else:
    drawmidarrow( (i*u,0.6u)..(i*u,1.6u){left}..(i*u,0.6u) );
  fi
enddef;

def sort_move(expr i)=
  fill (-0.6u,-1.5u)--((n+0.5)*u,-1.5u)--((n+0.5)*u,-0.55u)--(-0.6u,-0.55u)--cycle withcolor white;
  fill (-0.5u,0.55u)--((n+0.5)*u,0.55u)--((n+0.5)*u,2.1u)--(-0.5u,2.1u)--cycle withcolor white;
  if (i=n-1):
    draw (5u,-1.5u)--((n+0.5)*u,-0.6u);
  else:
    draw (5u,-1.5u)--((i+0.5)*u,-0.6u);
  fi
  m := i;
  for j:=i upto n:
    if (a[j]<a[m]):
      m := j;
    fi
  endfor
  if m>i:
    draw sq shifted (i*u,0);
    draw sq shifted (m*u,0);
    label(decimal(a[m]),(i*u,0));
    label(decimal(a[i]),(m*u,0));
    v := a[m];
    a[m] := a[i];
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
  draw (5u,-1.5u)--(-0.5u,-0.6u);
endfig;

for i:=1 upto 2*n:
  beginfig(i)
    frame;
    if ((i mod 2) =1):
      sort_show(i div 2);
    else:
      sort_move(i div 2-1);
    fi
  endfig;
endfor;


end
