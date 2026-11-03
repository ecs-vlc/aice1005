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

no_edges=7;
pair edge[];
edge0 := (1,2);
edge1 := (2,3);
edge2 := (3,4);
edge3 := (4,5);
edge4 := (4,6);
edge5 := (6,7);
edge6 := (6,8);
edge7 := (6,0);


def edgepath(expr k)=
  begingroup
    save i,j;
    i := xpart edge[k];
    j := ypart edge[k];
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;

  
beginfig(0)
  for i:=0 upto n:
    draw node[i];
    label(decimal(i+1),centre[i]);
  endfor;
  for k:=0 upto no_edges:
    draw edgepath(k);
  endfor;
endfig;
end
