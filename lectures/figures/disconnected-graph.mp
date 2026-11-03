verbatimtex
\documentclass{article}
\begin{document}
etex

u=1mm;

def dist(expr a, b)=
  begingroup
    save c;
    pair c;
    c := a-b;
    (xpart c)++(ypart c)
  endgroup
enddef;

n:=8;
pair centre[];
path node[];
path bignode[];

boolean ok;

xsize = 60u;
ysize = xsize;

for i:=0 upto n:
  forever:
    centre[i] := (uniformdeviate xsize, uniformdeviate ysize);
    ok:=true;
    for j:=0 upto i-1:
      if (dist(centre[i],centre[j])<20u):
	ok := false;
      fi;
      exitunless ok;
    endfor;
    exitif ok;
  endfor
  node[i]:= fullcircle scaled 6u shifted centre[i];
  bignode[i]:= fullcircle scaled 15u shifted centre[i];
endfor

no_edges=40;
pair edgea[];
for k:=0 upto no_edges:
  forever:
    v:=floor(uniformdeviate (4+1));
    x:=floor(uniformdeviate (4-1));
    w:= (x+v+1) mod 4;
    ok:=true;
    for i:=0 upto n:
      if not ((v=i) or (w=i)):
	if not ((bignode[i] intersectiontimes (centre[v]--centre[w]))=(-1,-1)):
	  ok := false;
	fi;
      fi;
      exitunless ok;
    endfor;
    exitif ok;
  endfor;
  edgea[k]:=(v,w);
endfor;

pair edgeb[];
for k:=0 upto no_edges:
  forever:
    v:=floor(uniformdeviate (3+1));
    x:=floor(uniformdeviate (3-1));
    w:= (x+v+1) mod 3;
    v:=v+5;
    w:=w+5;
    ok:=true;
    for i:=0 upto n:
      if not ((v=i) or (w=i)):
	if not ((bignode[i] intersectiontimes (centre[v]--centre[w]))=(-1,-1)):
	  ok := false;
	fi;
      fi;
      exitunless ok;
    endfor;
    exitif ok;
  endfor;
  edgeb[k]:=(v,w);
endfor;

def edgepatha(expr k)=
  begingroup
    save i,j;
    i := xpart edgea[k];
    j := ypart edgea[k];
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;

def edgepathb(expr k)=
  begingroup
    save i,j;
    i := xpart edgeb[k];
    j := ypart edgeb[k];
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;

def frame=
  xa := -5u;
  xb := xsize+5u;
  ya := -5u;
  yb := ysize+5u;
  draw (xa,ya)--(xa,yb)--(xb,yb)--(xb,ya)--cycle withcolor white;
enddef;
  
beginfig(0)
  for i:=0 upto 4:
    draw node[i];
    label(decimal(i+1),centre[i]);
  endfor;
  for k:=0 upto no_edges:
    draw edgepatha(k);
  endfor;
  frame;
endfig;

beginfig(1)
  for i:=5 upto n:
    draw node[i];
    label(decimal(i+1),centre[i]);
  endfor;
  for k:=0 upto no_edges:
    draw edgepathb(k);
  endfor;
  frame;
endfig;


end
