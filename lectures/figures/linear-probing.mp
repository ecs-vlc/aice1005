verbatimtex
\documentclass{article}
\begin{document}
etex

input boxes;

u=5mm;
cnt=0;

def drawmidarrow(expr p)=
  drawarrow subpath (0, 0.6*length(p)) of p;
  draw p;
enddef;

def hasher=
  circleit.a(btex $d_2d_1$ etex);
  boxit.b(btex $d_2+3d_1$ etex);
  circleit.c(btex $\,\,\,\,h\,\,\,\,$ etex);
  boxit.d(btex $h\%10$ etex);
  circleit.e(btex $\,\,\,\,i\,\,\,\,$ etex);
  a.c = (-15u,5u);
  b.c = (-12u,5u);
  c.c = (-8.7u,5u);
  d.c = (-6u,5u);
  e.c = (-3.2u,5u);
  drawboxed(a,b,c,d,e);
  drawarrow a.e -- b.w;
  drawarrow b.e -- c.w;
  drawarrow c.e -- d.w;
  drawarrow d.e -- e.w;
enddef;

def table =  
  for i=0 upto 9:
    label(decimal(i), (0.5u, (9.5-i)*u));
    draw (u, i*u)--(3u, i*u)--(3u, (i+1)*u)--(u, (i+1)*u)--cycle;
    label("null", (2u, (9.5-i)*u));
  endfor;
  label(btex loading factor, $\lambda=\frac{\displaystyle0}{\displaystyle 10}$ etex, (-10u, 2u));
enddef;

picture emptynode;
fill (1.1*u,0.15*u)--(2.9*u,0.15*u)--(2.9*u,0.85*u)--(1.1*u,0.85*u)--cycle
withcolor white;
draw (2u,0.5u) withpen pencircle scaled 4;
drawarrow (2u,0.5u)--(4u,0.5u);
draw (4u,0.1u)--(6u,0.1u)--(6u,0.9u)--(4u,0.9u)--cycle;
emptynode := currentpicture;

def node(expr hc, n) =
  draw emptynode shifted (0, (9-hc)*u);
  label(decimal(n),(5u,0.5u)) shifted (0, (9-hc)*u);
enddef;

numeric nodenum[];
for i=0 upto 9:
  nodenum[i] := 0;
endfor;

def add(expr n) =
  fill (-12u,6u)--(-12u,9u)--(-5u,9u)--(-5u,6u)--cycle withcolor white;
  label.("add("&decimal(n)&")", (-10u, 8u));
  path p;
  p = fullcircle scaled 20;
  fill p shifted a.c withcolor white;
  fill p shifted c.c withcolor white;
  fill p shifted e.c withcolor white;
  label(decimal(n),a.c);
  h := n div 10+3*(n mod 10);
  label(decimal(h),c.c);
  i := h mod 10;  
  label(decimal(i),e.c);
  xv := (xpart e.e) + 1;
  fill (xv,0)--(xv,10u)--(0,10u)--(0,0)--cycle withcolor white;
  drawarrow (e.e+(1,0))--(0,(9.5-i)*u);
  forever:
    exitunless (nodenum[i] <> 0);
    drawmidarrow((0,(9.5-i)*u){left}..(0,(8.5-i)*u));
    i := (i + 1) mod 10;
  endfor;
  nodenum[i] := n;
  node(i, n);
  cnt := cnt+1;
  fill fullcircle scaled 1u shifted (-7u, 2.5u) withcolor white;
  label(decimal(cnt), (-7u, 2.4u));
enddef;

def frame=
  draw (-16u,-1)--(-16u,10u+1)--(6.2u,10u+1)--(6.2u,-1)--cycle withcolor white;
enddef;

beginfig(0)
  frame;
  hasher;
  table;
endfig;

beginfig(1)
  frame;
  hasher;
  add(34);
endfig;

beginfig(2)
  frame;
  hasher;
  add(12);
endfig;

beginfig(3)
  frame;
  hasher;
  add(55);
endfig;

beginfig(4)
  frame;
  hasher;
  add(17);
endfig;

beginfig(5)
  frame;
  hasher;
  add(63);
endfig;

beginfig(6)
  frame;
  hasher;
  add(73);
endfig;

end
