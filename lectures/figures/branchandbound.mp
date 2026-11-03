verbatimtex
\documentclass{article}
\begin{document}
etex

u=5mm;

n=4;



def rectangle(expr xl,xh,yl,yh)=
  (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle
enddef;

def frame=
  rectangle(-1.5u,(n+0.5)*u,(-n/2-1.5)*u,(n/2+0.5)*u)
enddef;

numeric a[], b[];
for i:=1 upto n:
  a[i]:=i;
endfor
b[0]:=0;
bn=1;
an=n;

def printarray(suffix b)(expr bn, x, y)=
  string str;
  str := "(";
  for i:=0 upto bn-2:
    str := str & decimal(b[i]) & ",";
  endfor
  str := str & decimal(b[bn-1]) & ")";
  label.rt(str,(x,y));
enddef;

def perm(expr an, bn, xp, yp)=
  begingroup
    save xx, yy, xxp, c;
    if an=1:
      b[bn]:=a[1];
      printarray(b, bn+1, xp, yp);
    else:
      printarray(b, bn, xp, yp);
      xxp:= xp+8*(bn+1.3);
      numeric c[];
      for i:=1 upto an:
	c[i] = a[i];
      endfor
      for i:=1 upto an:
	b[bn]:=c[i];
	for j:=1 upto i-1:
	  a[j] := c[j];
	endfor
	for j:=i upto an-1:
	  a[j] := c[j+1];
	endfor
	yy:=yp+0.4*((an-1)*(an-2)*(an-2)+an+0.3)*u*(-i+(an+1)/2);
	xx:=xxp+u;
	draw (xxp,yp)--(xx,yy);
	perm(an-1,bn+1,xx,yy);
      endfor
    fi
  endgroup
enddef;

figno:=-1;
beginfig(figno)
  draw frame withcolor white;
  perm(an,bn,0,0);
endfig;
figno := figno + 1;


end
