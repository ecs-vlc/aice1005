verbatimtex
\documentclass{article}
\begin{document}
etex

u=20mm;

def rectangle(expr xl,xh,yl,yh)=
  (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle
enddef;

def frame=
  rectangle(-u-5,u+5,-u-5,u+5)
enddef;


figno:=0;
beginfig(figno)
  draw frame withcolor white;
  for i:=1 upto 10:
    draw (u*sind(36*i),u*cosd(36*i)) withpen pencircle scaled 4;
  endfor
endfig;
figno := figno + 1;

beginfig(figno)
  draw frame withcolor white;
  draw
  for i:=1 upto 10:
    (u*sind(36*i),u*cosd(36*i))--
  endfor
  cycle withcolor red;
endfig;
figno := figno + 1;

end
