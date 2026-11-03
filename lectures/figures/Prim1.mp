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
frame:=(50,50);
n:=10;
% Positions
centre[0]:=(92.9153,41.3038)*u;
centre[1]:=(30.4621,36.2943)*u;
centre[2]:=(116.138,3.29602)*u;
centre[3]:=(19.2513,12.9906)*u;
centre[4]:=(77.7001,65.751)*u;
centre[5]:=(77.7906,22.0895)*u;
centre[6]:=(100.003,74.981)*u;
centre[7]:=(61.6787,46.6768)*u;
centre[8]:=(36.5051,76.865)*u;
centre[9]:=(6.20082,67.1385)*u;
% Edges
edge[0]:=(0,2);
weight[0]:=45;
edge[1]:=(0,4);
weight[1]:=29;
edge[2]:=(0,5);
weight[2]:=24;
edge[3]:=(0,7);
weight[3]:=32;
edge[4]:=(1,3);
weight[4]:=26;
edge[5]:=(1,7);
weight[5]:=33;
edge[6]:=(1,8);
weight[6]:=41;
edge[7]:=(1,9);
weight[7]:=39;
edge[8]:=(2,5);
weight[8]:=43;
edge[9]:=(3,5);
weight[9]:=59;
edge[10]:=(4,6);
weight[10]:=24;
edge[11]:=(4,7);
weight[11]:=25;
edge[12]:=(4,8);
weight[12]:=43;
edge[13]:=(5,7);
weight[13]:=29;
edge[14]:=(7,8);
weight[14]:=39;
edge[15]:=(8,9);
weight[15]:=32;
no_edges:=16;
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
beginfig(-1)
  for i:=0 upto n-1:
    drawnode(i);
  endfor;
  for k:=0 upto no_edges-1:
    draw edgepath(edge[k]);
    writeweight(edge,weight,k);
  endfor;
draw node[0] withcolor red withpen pencircle scaled 3;draw edgepath((0,5)) withpen pencircle scaled 3 withcolor red;
draw node[5] withcolor red withpen pencircle scaled 3;draw edgepath((0,4)) withpen pencircle scaled 3 withcolor red;
draw node[4] withcolor red withpen pencircle scaled 3;draw edgepath((4,6)) withpen pencircle scaled 3 withcolor red;
draw node[6] withcolor red withpen pencircle scaled 3;draw edgepath((4,7)) withpen pencircle scaled 3 withcolor red;
draw node[7] withcolor red withpen pencircle scaled 3;draw edgepath((7,1)) withpen pencircle scaled 3 withcolor green;
draw node[1] withcolor blue withpen pencircle scaled 3;draw edgepath((1,3)) withpen pencircle scaled 3 withcolor blue;
draw node[3] withcolor blue withpen pencircle scaled 3;draw edgepath((7,8)) withpen pencircle scaled 3 withcolor blue;
draw node[8] withcolor blue withpen pencircle scaled 3;draw edgepath((8,9)) withpen pencircle scaled 3 withcolor blue;
draw node[9] withcolor blue withpen pencircle scaled 3;draw edgepath((5,2)) withpen pencircle scaled 3 withcolor blue;
draw node[2] withcolor blue withpen pencircle scaled 3;draw frame withcolor white;
endfig;
end
