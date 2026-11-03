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

for i:=0 upto n:
  forever:
    centre[i] := (uniformdeviate 60, uniformdeviate 60)*u;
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

no_edges=15;
numeric multiplicity[];
pair edge[];
for k:=0 upto no_edges:
  forever:
    v:=floor(uniformdeviate (n+1));
    x:=floor(uniformdeviate (n-1));
    w:= (x+v+1) mod n;
    ok:=true;
    for l:=0 upto k-1:
      if (edge[l]=(v,w)) or (edge[l]=(w,v)):
	ok:=false;
      fi;
      exitunless ok;
    endfor;
    exitunless ok;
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
  edge[k]:=(v,w);
  multiplicity[k] = floor(1+uniformdeviate 2);
endfor;

def drawedgepath(expr k)=
  begingroup
    save i,j;
    i := xpart edge[k];
    j := ypart edge[k];
    if multiplicity[k]=1:
      draw centre[i]--centre[j] cutbefore node[i] cutafter node[j];
    else:
      pair mid, orth, u, v;
      u:=centre[i];
      v:=centre[j];
      mid:=1/2[u,v];
%      mid:=1/2[(center[i]),(centre[j])];
      orth:=centre[i]-centre[j];
      orth:= 5*(ypart orth, -xpart orth)/((xpart orth)++(ypart orth));
      draw centre[i]..(mid+orth)..centre[j] cutbefore node[i] cutafter node[j];
      draw centre[i]..(mid-orth)..centre[j] cutbefore node[i] cutafter node[j];
    fi;
  endgroup
enddef;

  
beginfig(-1)
  for i:=0 upto n:
    draw node[i];
    label(decimal(i+1),centre[i]);
  endfor;
  for k:=0 upto no_edges:
    drawedgepath(k);
  endfor;
endfig;
end
