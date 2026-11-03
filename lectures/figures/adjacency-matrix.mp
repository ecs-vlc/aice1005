verbatimtex
\documentclass{article}
\begin{document}
etex


u=0.7mm;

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

for i:=0 upto n:
  forever:
    centre[i] := (uniformdeviate 80, uniformdeviate 80)*u;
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

numeric adjacency[][];
for i:=0 upto n:
  for j:=0 upto n:
    adjacency[i][j]:=0;
  endfor;
endfor;

numeric cnt[];
for i:=0 upto n:
  cnt[i]:=0;
endfor;

no_edges=15;
pair edge[];
for k:=0 upto no_edges:
  forever:
    v:=floor(uniformdeviate (n+1));
    x:=floor(uniformdeviate (n-1));
    w:= (x+v+1) mod n;
    ok:=true;
    if ((not (v=w)) and (adjacency[v][w]=0) and (cnt[w]<4) and (cnt[v]<4)):
      for i:=0 upto n:
	if not ((v=i) or (w=i)):
	  if not ((bignode[i] intersectiontimes (centre[v]--centre[w]))=(-1,-1)):
	    ok := false;
	  fi;
	fi;
	exitunless ok;
      endfor;
    else:
      ok := false;
    fi;
    exitif ok;
  endfor;
  edge[k]:=(v,w);
  adjacency[v][w]:=1;
  adjacency[w][v]:=1;
  cnt[v]:=cnt[v]+1;
  cnt[w]:=cnt[w]+1;
endfor;

def edgepath(expr k)=
  begingroup
    save i,j;
    i := xpart edge[k];
    j := ypart edge[k];
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;

def rectangle(expr xl,xh,yl,yh)=
  draw (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle;
enddef;

toff = 100u;
v:=7u;
def table=
  for i:=0 upto n:
    draw (toff,i*v)--(toff+n*v+v,i*v) withcolor 0.7 white;
    draw (toff+i*v,0)--(toff+i*v,(n+1)*v) withcolor 0.7 white;
    label(decimal(i+1),(toff-0.7v,(n-i+0.5)*v));
    label(decimal(i+1),(toff+(i+0.5)*v, (n+1.6)*v));
    for j:=0 upto n:
      pair pos, postr;
      pos = (toff+(i+0.5)*v,(n-j+0.5)*v);
      if adjacency[i][j]=0:
	label("0", pos);
      else:
	label("1", pos);
      fi
    endfor;
  endfor;
  rectangle (toff, toff+(n+1)*v, 0, (n+1)*v);
  label("to", (toff-2v, 0.5*(n+1)*v));
  label("from", (toff+0.5*(n+1)*v, (n+2.6)*v));
enddef;


loff = 180u;
def pt(expr i, nb, cnt):=
  drawarrow (loff+(3*cnt)*v, (n-i+0.5)*v)--(loff+(3*cnt+1.5)*v, (n-i+0.5)*v);
  draw (loff+(3*cnt+2.5)*v, (n-i+0.1)*v)--(loff+(3*cnt+2.5)*v, (n-i+0.9)*v);
  rectangle(loff+(3*cnt+1.5)*v, loff+(3*cnt+3.5)*v, (n-i+0.1)*v, (n-i+0.9)*v);
  draw (loff+(3*cnt+3)*v, (n-i+0.5)*v) withpen pencircle scaled 4;
  label(decimal(nb+1),(loff+(3*cnt+2)*v,(n-i+0.5)*v));
enddef;
  
def alist=
  for i:=0 upto n:
    rectangle(loff-0.5v,loff+0.5v,i*v,i*v+v);
    draw (loff, i*v+0.5*v) withpen pencircle scaled 4;
    label(decimal(i+1),(loff-0.9v,(n-i+0.5)*v));
    cnt:=0;
    for j:=0 upto n:
      if adjacency[i][j]=1:
	pt(i,j,cnt);
	cnt:=cnt+1;
      fi
    endfor;
  endfor;
enddef;

beginfig(-1)
  table;
  alist;
  for i:=0 upto n:
    draw node[i];
    label(decimal(i+1),centre[i]);
  endfor;
  for k:=0 upto no_edges:
    draw edgepath(k);
  endfor;
endfig;
end
