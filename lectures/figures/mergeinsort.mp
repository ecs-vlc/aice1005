verbatimtex
\documentclass{article}
\begin{document}
etex

input boxes;

def drawmidarrow(expr p)=
  drawarrow subpath (0, 0.5*length(p)) of p;
  draw p;
enddef;

def insertionsort(suffix a)(expr s, e)=
  for i:=s+1 upto e:
    j := i; 
    forever:
      exitunless (a[j] < a[j-1]);
      swap := a[j];
      a[j] := a[j-1];
      a[j-1] := swap;
      j := j-1;
      exitif j<=s;
    endfor;
  endfor;
enddef;

numeric a[];
n := 15;
for i=0 upto n:
  a[i]:=floor(uniformdeviate 100);
endfor;

u := 5mm;
numeric yglobal;

def drawarray(expr s, e, pos)=
  begingroup
    save l, p, os;
    pair os;
    l := e-s+1;
    os := (-0.5*l*u,-0.5*u)+pos;
    path p;
    p := (0,0)--(0,u)--(l*u,u)--(l*u,0)--cycle;
    draw p shifted os;
    for i:=s upto e:
      label(decimal(a[i]), ((i-s+0.5)*u,0.5u)+os);
      draw (((i-s+1)*u,0)--((i-s+1)*u,u)) shifted os;
    endfor;
  endgroup;
enddef;

def merge(expr sa, ea, sb, eb, x, y)=
  begingroup
    numeric b[];
    ia := sa;
    ib := sb;
    nt := ea+eb-sa-sb;
    numeric j;
    i:=0;
    forever:
      if a[ia]<a[ib]:
	b[i] := a[ia];
	ia := ia+1;
	if ia>ea:
	  j:=ib;
	  exitif true;
	fi
      else:
	b[i] := a[ib];
	ib := ib+1;
	if ib>eb:
	  j:=ia;
	  exitif true;
	fi
      fi
      i:=i+1;
    endfor
    for k=i+1 upto nt+1:
      b[k] := a[j];
      j:=j+1;
    endfor
  endgroup;
  i:=0;
  for j=sa upto eb:
    a[j] := b[i];
    i:=i+1;
  endfor
  drawarray(sa,eb,(x,y));
enddef;
    
def split(expr s, e, x, y)=
  begingroup
    save m, yn, xl, xr;
    drawarray(s, e, (x, y));
    if (e-s)>3:
      m := (e+s) div 2;
      yn := y-2u;
      yglobal := yn-2u;
      xl := x-0.3*(e-s+1+m-s)*u;
      xr := x+0.3*(e-s+1+m-s)*u;
      drawmidarrow(((s-e)/3.0*u+x, y-0.5u)--(xl,yn+0.5u));
      drawmidarrow(((e-s)/3.0*u+x, y-0.5u)--(xr,yn+0.5u));
      split(s, m, xl, yn);
      split(m+1, e, xr, yn);
      drawmidarrow((xl, yglobal+1.5u)--((s-e)/3.0*u+x,yglobal+0.5u));
      drawmidarrow((xr, yglobal+1.5u)--((e-s)/3.0*u+x,yglobal+0.5u));
      merge(s,m,m+1,e,x,yglobal);
      yglobal := yglobal-2u;
    else:
      insertionsort(a,s,e);
      drawarray(s, e, (x, y-2u));
      yn := y-2u;
      drawmidarrow((x, y-0.5u)--(x,yn+0.5u));
      label.rt(btex \small insertion sort etex, (x,y-1u)) withcolor red;
      yglobal := yn-2u;
    fi;
  endgroup;
enddef;


beginfig(0)
  split(0,n,0,0);
endfig;

end
