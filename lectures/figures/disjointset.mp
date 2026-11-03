input latex;
initlatex("\usepackage[latin1]{inputenc}\usepackage{amsmath}");

n := 9;
u := 5mm;

numeric s[], depth[];
for i=0 upto n:
  s[i]:=-1;
  depth[i]:=0;
endfor;


def drawarray=
  draw (0,0)--(0,u)--(n*u+u,u)--(n*u+u,0)--cycle;
  for i:=0 upto n:
    label(decimal(s[i]), ((i+0.5)*u,0.5u));
    label(decimal(i), ((i+0.5)*u,-0.5u)) withcolor red;
    draw (((i+1)*u,0)--((i+1)*u,u));
  endfor;
enddef;

pair centre[];
path node[];

def rectangle(expr xl,xh,yl,yh)=
  (xl,yl)--(xl,yh)--(xh,yh)--(xh,yl)--cycle
enddef;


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

def drawmidarrow(expr p)=
  drawarrow subpath (0, 0.52*length(p)) of p;
  draw p;
enddef;

def frame=
  rectangle(-5,n*u+u+5,-u-3,6.3u)
enddef;

def drawall=
  drawarray;
  k:=0;
  for i:=0 upto n:
    if s[i]<0:
      depth[i]:=0;
      centre[i]:=((i+0.5)*u, (4-depth[i])*u);
      k:=k+1;
    else:
      depth[i]:=-1;
    fi
  endfor
  l:=1;
  forever:
    exitif k=n+1;
    for i:=0 upto n:
      if (depth[i]<0):
	if (depth[s[i]]=l-1):
	  depth[i]:=l;
	  centre[i]:=((i+0.5)*u, (4-depth[i])*u);
	  k:=k+1;
	fi
      fi
    endfor
    l:=l+1;
  endfor
  for i:=0 upto n:
    node[i]:= fullcircle scaled 0.6u shifted centre[i];
    if (depth[i]=0):
      drawarrow centre[i]+(0,0.3u)--centre[i]+(0,1.1u);
    else:
      drawmidarrow( centre[i]--centre[s[i]] );
    fi;
  endfor
  for i:=0 upto n:  
    fill node[i] withcolor white;
    draw node[i];
    label(decimal(i),centre[i]);
  endfor
enddef;

string str;

def showunion(expr i, j)=
  ii := find(i);
  jj := find(j);
  str:="\tt union(find(" & decimal(i) & "),find(" & decimal(j) & "))";
  beginfig(figno)
    draw frame withcolor white;
    fill rectangle(-2,10*u,5.4u,6.2u) withcolor white;
    label.rt(latex(str), (0,5.7u)) withcolor (0,0.5,0);
  endfig;
  figno := figno + 1;
  beginfig(figno)
    fill frame withcolor white;
    label.rt(latex(str), (0,5.7u)) withcolor (0,0.5,0);
    union(ii,jj);
    drawall;
  endfig;
  figno := figno + 1;
enddef;

def showfind(expr i)=
  str:="\tt find(" & decimal(i) & ")";
  beginfig(figno)
    draw frame withcolor white;
    fill rectangle(-2,10*u,5.4u,6.2u) withcolor white;
    label.rt(latex(str), (0,5.7u)) withcolor (0,0.5,0);
  endfig;
  figno := figno + 1;
  
  beginfig(figno)
    fill frame withcolor white;
    res := find(i);
    str := str & "=" & decimal(res);
    label.rt(latex(str), (0,5.7u)) withcolor (0,0.5,0);
    drawall;
  endfig;
  figno := figno + 1;
enddef;

figno:=0;
beginfig(figno)
  draw frame withcolor white;
  drawall;
endfig;
figno := figno + 1;

showunion(5,6);
showunion(7,8);
showfind(6);
showunion(3,6);
showunion(2,6);
showunion(9,8);
showunion(9,3);
showfind(3);
showunion(3,4);
showunion(0,1);
showunion(1,2);
showfind(6);

end
