verbatimtex
\documentclass{article}
\begin{document}
etex

input boxes;

u=5mm;

def table =  
  for i=0 upto 9:
    label(decimal(i), (0.5u, (9.5-i)*u));
    draw (u, i*u)--(3u, i*u)--(3u, (i+1)*u)--(u, (i+1)*u)--cycle;
    label("null", (2u, (9.5-i)*u));
  endfor;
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

def entry(expr n) =
  h := n div 10+3*(n mod 10);
  i := h mod 10;  
  forever:
    exitunless (nodenum[i] <> 0);
    i := (i + 1) mod 10;
  endfor;
  nodenum[i] := n;
  node(i, n);
enddef;

beginfig(-1)
  table;
  entry(34);
  entry(12);
  entry(55);
  entry(17);
  entry(63);
  entry(73);
endfig;

end
