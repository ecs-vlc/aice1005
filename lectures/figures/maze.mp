verbatimtex
\documentclass{article}
\begin{document}
etex

u=5mm;

nx=5;
ny=10;
nt=nx*ny-1;

numeric s[];
for i=0 upto nt:
  s[i]:=-1;
endfor;

def find(expr x)=
  begingroup
    save value;
    if (s[x]<0):
      value := x;
    else:
    value:=find(s[x]);
    s[x]:=value;
    fi;
    value
  endgroup
enddef;

def union(expr roota, rootb)=
  if (s[rootb]<s[roota]):
    s[roota] := rootb;
  else:
    if (s[roota] = s[rootb]):
      s[roota]:=s[roota]-1;
    fi;
    s[rootb] := roota;
  fi
enddef;

def rectangle(expr xl,xh,yl,yh)=
  (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle
enddef;

def frame=
  rectangle(-3,nx*u+3,-3,ny*u+3)
enddef;

def vanishh(expr i,j)=
  draw (i*u+1.25,j*u)--(i*u+u-1.25,j*u) withpen pencircle scaled 2 withcolor white;
enddef;

def vanishv(expr i,j)=
  draw (i*u,j*u+1.25)--(i*u,j*u+u-1.25) withpen pencircle scaled 2 withcolor white;
enddef;

figno:=0;
beginfig(figno)
  draw frame withcolor white;
  for i:=0 upto nx:
    draw (i*u,0)--(i*u,ny*u);
  endfor
  for j:=0 upto ny:
    draw (0,j*u)--(nx*u,j*u);
  endfor
  k := 0;
  for j:=0 upto ny-1:
    for i:=0 upto nx-1:
      label(decimal(k), ((i+0.5)*u,(ny-j-0.5)*u));
      k := k+1;
    endfor
  endfor
  vanishv(0,ny-1);
  vanishv(nx,0);
endfig;
figno := figno + 1;

beginfig(figno)
  draw frame withcolor white;
  i:=floor(uniformdeviate (nx-2))+1;
  j:=floor(uniformdeviate (ny-2))+1;
  if (uniformdeviate 2) < 1:
    vanishh(i,j);
    union(find((ny-j-1)*nx+i),find((ny-j)*nx+i));
  else:
    vanishv(i,j);
    union(find((ny-j-1)*nx+i-1),find((ny-j-1)*nx+i));
  fi
endfig;
figno := figno + 1;

nounions=1;
beginfig(figno)
  draw frame withcolor white;
  forever:
    i:=floor(uniformdeviate nx);
    j:=floor(uniformdeviate ny);
    boolean changed;
    changed := false;
    if (uniformdeviate 2) < 1:
      if (j>0):
	show((i,j));
	show(((ny-j-1)*nx+i,(ny-j)*nx+i));
	a:=find((ny-j-1)*nx+i);
	b:=find((ny-j)*nx+i);
	if not (a=b):
	  vanishh(i,j);
	  nounions := nounions+1;
	  union(a,b);
	  changed:=true;
	fi
      fi
    else:
      if (i>0):
	show(((ny-j-1)*nx+i-1,(ny-j-1)*nx+i));
	a:=find((ny-j-1)*nx+i-1);
	b:=find((ny-j-1)*nx+i);
	if not (a=b):     
	  union(a,b);
	  nounions := nounions+1;
	  vanishv(i,j);
	  changed:=true;
	fi
      fi
    fi
    if changed:
      show((find(0),find(nt)));
      exitif find(0)=find(nt);
    fi
  endfor
endfig;
figno := figno + 1;

beginfig(figno)
  draw frame withcolor white;
  forever:
    i:=floor(uniformdeviate nx);
    j:=floor(uniformdeviate ny);
    boolean changed;
    changed := false;
    if (uniformdeviate 2) < 1:
      if (j>0):
	show((i,j));
	show(((ny-j-1)*nx+i,(ny-j)*nx+i));
	a:=find((ny-j-1)*nx+i);
	b:=find((ny-j)*nx+i);
	if not (a=b):
	  vanishh(i,j);
	  nounions := nounions+1;
	  union(a,b);
	  changed:=true;
	fi
      fi
    else:
      if (i>0):
	show(((ny-j-1)*nx+i-1,(ny-j-1)*nx+i));
	a:=find((ny-j-1)*nx+i-1);
	b:=find((ny-j-1)*nx+i);
	if not (a=b):     
	  union(a,b);
	  nounions := nounions+1;
	  vanishv(i,j);
	  changed:=true;
	fi
      fi
    fi
    exitif nounions=nt;
  endfor
endfig;

end
