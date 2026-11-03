verbatimtex
documentclass{article}
egin{document}
etex

u=1mm;
pair centre[];
numeric weight[];
pair edge[];
%%%%%%%%%%%%%
path frame;
frame:= (-10u,-10u)--(-10u,110u)--(210u,110u)--(210u,-10u)--cycle;
n:=10;
% Positions
centre[0]:=(189.822,73.8316)*u;
centre[1]:=(4.45207,11.8466)*u;
centre[2]:=(11.9753,56.1887)*u;
centre[3]:=(121.298,89.7917)*u;
centre[4]:=(101.131,45.5083)*u;
centre[5]:=(165.512,36.5268)*u;
centre[6]:=(32.7797,52.7991)*u;
centre[7]:=(165.464,73.9053)*u;
centre[8]:=(145.551,5.7556)*u;
centre[9]:=(104.401,1.0191)*u;
% Edges
edge[0]:=(0,5);
weight[0]:=45;
edge[1]:=(0,7);
weight[1]:=24;
edge[2]:=(1,2);
weight[2]:=45;
edge[3]:=(1,4);
weight[3]:=102;
edge[4]:=(1,9);
weight[4]:=101;
edge[5]:=(2,6);
weight[5]:=21;
edge[6]:=(3,4);
weight[6]:=49;
edge[7]:=(3,5);
weight[7]:=69;
edge[8]:=(3,6);
weight[8]:=96;
edge[9]:=(3,7);
weight[9]:=47;
edge[10]:=(3,8);
weight[10]:=87;
edge[11]:=(4,5);
weight[11]:=65;
edge[12]:=(4,6);
weight[12]:=69;
edge[13]:=(4,7);
weight[13]:=70;
edge[14]:=(4,8);
weight[14]:=60;
edge[15]:=(4,9);
weight[15]:=45;
edge[16]:=(5,7);
weight[16]:=37;
edge[17]:=(5,8);
weight[17]:=37;
edge[18]:=(6,9);
weight[18]:=88;
edge[19]:=(7,9);
weight[19]:=95;
edge[20]:=(8,9);
weight[20]:=41;
no_edges:=21;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
path node[];
for i:=0 upto n-1:
  node[i]:= fullcircle scaled 6u shifted centre[i];
endfor

  
def writeweight(suffix edge, weight)(expr k)=
  begingroup
    save i,j;
    i := xpart edge[k];
    j := ypart edge[k];
    label(decimal(weight[k]) infont defaultfont scaled 2, 1/2[centre[i],centre[j]]) withcolor blue;
  endgroup
enddef;

def drawnode(expr i)=
  draw node[i];
  label(decimal(i),centre[i]);
enddef;

def edgepath(expr edge)=
  begingroup
    save i,j;
    i := xpart edge;
    j := ypart edge;
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;
beginfig(0)
  for i:=0 upto n-1:
    drawnode(i);
  endfor;
  for k:=0 upto no_edges-1:
    draw edgepath(edge[k]);
    writeweight(edge,weight,k);
  endfor;
draw frame withcolor white;
endfig;
beginfig(1)
draw node[0] withcolor red withpen pencircle scaled 3;label("0" infont defaultfont scaled 2, centre[0]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(2)
draw edgepath((0,7)) withpen pencircle scaled 3 withcolor red;
draw node[7] withcolor red withpen pencircle scaled 3;label("24" infont defaultfont scaled 2, centre[7]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(3)
draw edgepath((0,5)) withpen pencircle scaled 3 withcolor red;
draw node[5] withcolor red withpen pencircle scaled 3;label("45" infont defaultfont scaled 2, centre[5]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(4)
draw edgepath((7,3)) withpen pencircle scaled 3 withcolor red;
draw node[3] withcolor red withpen pencircle scaled 3;label("71" infont defaultfont scaled 2, centre[3]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(5)
draw edgepath((5,8)) withpen pencircle scaled 3 withcolor red;
draw node[8] withcolor red withpen pencircle scaled 3;label("82" infont defaultfont scaled 2, centre[8]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(6)
draw edgepath((7,4)) withpen pencircle scaled 3 withcolor red;
draw node[4] withcolor red withpen pencircle scaled 3;label("94" infont defaultfont scaled 2, centre[4]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(7)
draw edgepath((7,9)) withpen pencircle scaled 3 withcolor red;
draw node[9] withcolor red withpen pencircle scaled 3;label("119" infont defaultfont scaled 2, centre[9]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(8)
draw edgepath((4,6)) withpen pencircle scaled 3 withcolor red;
draw node[6] withcolor red withpen pencircle scaled 3;label("163" infont defaultfont scaled 2, centre[6]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(9)
draw edgepath((6,2)) withpen pencircle scaled 3 withcolor red;
draw node[2] withcolor red withpen pencircle scaled 3;label("184" infont defaultfont scaled 2, centre[2]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
beginfig(10)
draw edgepath((4,1)) withpen pencircle scaled 3 withcolor red;
draw node[1] withcolor red withpen pencircle scaled 3;label("196" infont defaultfont scaled 2, centre[1]+(7u,0)) withcolor (0, 0.5, 0);
draw frame withcolor white;
endfig;
end
