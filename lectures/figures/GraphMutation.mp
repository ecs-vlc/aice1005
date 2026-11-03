verbatimtex
\documentclass{article}
\begin{document}
etex

u=1mm;
pair centre[];
numeric weight[];
pair edge[];
%%%%%%%%%%%%%
path frame;
frame:= (-7u,-17u)--(-7u,77u)--(137u,77u)--(137u,-17u)--cycle;
n:=20;
% Positions
centre[0]:=(123.385,51.6821)*u;
centre[1]:=(2.89384,8.29262)*u;
centre[2]:=(7.78394,39.3321)*u;
centre[3]:=(78.8436,62.8542)*u;
centre[4]:=(65.7349,31.8558)*u;
centre[5]:=(107.583,25.5688)*u;
centre[6]:=(107.551,51.7337)*u;
centre[7]:=(94.6078,4.02892)*u;
centre[8]:=(67.8605,0.713371)*u;
centre[9]:=(34.8975,6.29929)*u;
centre[10]:=(45.1002,17.1819)*u;
centre[11]:=(58.1939,63.3563)*u;
centre[12]:=(38.1253,47.7791)*u;
centre[13]:=(76.3758,17.8371)*u;
centre[14]:=(94.2139,46.0022)*u;
centre[15]:=(128.15,12.3692)*u;
centre[16]:=(111.539,6.36833)*u;
centre[17]:=(36.6189,29.093)*u;
centre[18]:=(122.36,35.5026)*u;
centre[19]:=(25.2921,60.4757)*u;
% Edges
edge[0]:=(0,6);
edge[1]:=(0,18);
edge[2]:=(1,2);
edge[3]:=(1,9);
edge[4]:=(1,12);
edge[5]:=(1,17);
edge[6]:=(2,12);
edge[7]:=(2,17);
edge[8]:=(2,19);
edge[9]:=(3,4);
edge[10]:=(3,11);
edge[11]:=(3,13);
edge[12]:=(3,14);
edge[13]:=(3,17);
edge[14]:=(4,5);
edge[15]:=(4,10);
edge[16]:=(4,12);
edge[17]:=(4,13);
edge[18]:=(4,14);
edge[19]:=(4,17);
edge[20]:=(5,6);
edge[21]:=(5,7);
edge[22]:=(5,13);
edge[23]:=(5,14);
edge[24]:=(5,15);
edge[25]:=(5,16);
edge[26]:=(5,18);
edge[27]:=(6,14);
edge[28]:=(7,13);
edge[29]:=(7,14);
edge[30]:=(7,16);
edge[31]:=(8,9);
edge[32]:=(8,10);
edge[33]:=(8,13);
edge[34]:=(9,10);
edge[35]:=(10,11);
edge[36]:=(10,13);
edge[37]:=(10,17);
edge[38]:=(11,12);
edge[39]:=(12,14);
edge[40]:=(12,17);
edge[41]:=(13,14);
edge[42]:=(15,16);
no_edges:=43;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
path node[];
for i:=0 upto n-1:
  node[i]:= fullcircle scaled 6u shifted centre[i];
endfor


def drawnode(expr i)=
  draw node[i];
enddef;

def edgepath(expr edge)=
  begingroup
    save i,j;
    i := xpart edge;
    j := ypart edge;
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;

color yellow;
yellow=(1,1,0);
blue:=(0.02,0.02,1);

beginfig(0)
  for i:=0 upto n-1:
     draw node[i] shifted (0,0);  endfor;
    for k:=0 upto no_edges-1:
      draw edgepath(edge[k]);
    endfor;
fill node[0] withcolor blue;
draw node[0];
fill node[1] withcolor yellow;
draw node[1];
fill node[2] withcolor red;
draw node[2];
fill node[3] withcolor green;
draw node[3];
fill node[4] withcolor blue;
draw node[4];
fill node[5] withcolor red;
draw node[5];
fill node[6] withcolor green;
draw node[6];
fill node[7] withcolor yellow;
draw node[7];
fill node[8] withcolor green;
draw node[8];
fill node[9] withcolor green;
draw node[9];
fill node[10] withcolor red;
draw node[10];
fill node[11] withcolor red;
draw node[11];
fill node[12] withcolor blue;
draw node[12];
fill node[13] withcolor blue;
draw node[13];
fill node[14] withcolor yellow;
draw node[14];
fill node[15] withcolor blue;
draw node[15];
fill node[16] withcolor blue;
draw node[16];
fill node[17] withcolor yellow;
draw node[17];
fill node[18] withcolor yellow;
draw node[18];
fill node[19] withcolor blue;
draw node[19];
draw edgepath((9,8)) withpen pencircle scaled 3 withcolor red;
draw edgepath((11,10)) withpen pencircle scaled 3 withcolor red;
draw edgepath((12,4)) withpen pencircle scaled 3 withcolor red;
draw edgepath((13,4)) withpen pencircle scaled 3 withcolor red;
draw edgepath((14,7)) withpen pencircle scaled 3 withcolor red;
draw edgepath((16,15)) withpen pencircle scaled 3 withcolor red;
draw edgepath((17,1)) withpen pencircle scaled 3 withcolor red;
label("cost=7" infont defaultfont scaled 2, (65u,-6u));
draw frame withcolor white;
endfig;
beginfig(1)
fill frame withcolor white;  for i:=0 upto n-1:
     draw node[i] shifted (0,0);  endfor;
    for k:=0 upto no_edges-1:
      draw edgepath(edge[k]);
    endfor;
fill node[0] withcolor blue;
draw node[0];
fill node[1] withcolor yellow;
draw node[1];
fill node[2] withcolor red;
draw node[2];
fill node[3] withcolor blue;
draw node[3];
fill node[4] withcolor blue;
draw node[4];
fill node[5] withcolor red;
draw node[5];
fill node[6] withcolor green;
draw node[6];
fill node[7] withcolor yellow;
draw node[7];
fill node[8] withcolor green;
draw node[8];
fill node[9] withcolor green;
draw node[9];
fill node[10] withcolor red;
draw node[10];
fill node[11] withcolor red;
draw node[11];
fill node[12] withcolor blue;
draw node[12];
fill node[13] withcolor blue;
draw node[13];
fill node[14] withcolor yellow;
draw node[14];
fill node[15] withcolor blue;
draw node[15];
fill node[16] withcolor blue;
draw node[16];
fill node[17] withcolor yellow;
draw node[17];
fill node[18] withcolor yellow;
draw node[18];
fill node[19] withcolor blue;
draw node[19];
draw edgepath((4,3)) withpen pencircle scaled 3 withcolor red;
draw edgepath((9,8)) withpen pencircle scaled 3 withcolor red;
draw edgepath((11,10)) withpen pencircle scaled 3 withcolor red;
draw edgepath((12,4)) withpen pencircle scaled 3 withcolor red;
draw edgepath((13,3)) withpen pencircle scaled 3 withcolor red;
draw edgepath((13,4)) withpen pencircle scaled 3 withcolor red;
draw edgepath((14,7)) withpen pencircle scaled 3 withcolor red;
draw edgepath((16,15)) withpen pencircle scaled 3 withcolor red;
draw edgepath((17,1)) withpen pencircle scaled 3 withcolor red;
label("cost=9" infont defaultfont scaled 2, (65u,-6u));
draw fullcircle scaled 12u shifted centre[3] withcolor red dashed evenly;
draw frame withcolor white;
endfig;
beginfig(2)
fill frame withcolor white;  for i:=0 upto n-1:
     draw node[i] shifted (0,0);  endfor;
    for k:=0 upto no_edges-1:
      draw edgepath(edge[k]);
    endfor;
fill node[0] withcolor blue;
draw node[0];
fill node[1] withcolor red;
draw node[1];
fill node[2] withcolor red;
draw node[2];
fill node[3] withcolor blue;
draw node[3];
fill node[4] withcolor blue;
draw node[4];
fill node[5] withcolor red;
draw node[5];
fill node[6] withcolor green;
draw node[6];
fill node[7] withcolor red;
draw node[7];
fill node[8] withcolor green;
draw node[8];
fill node[9] withcolor green;
draw node[9];
fill node[10] withcolor red;
draw node[10];
fill node[11] withcolor red;
draw node[11];
fill node[12] withcolor blue;
draw node[12];
fill node[13] withcolor blue;
draw node[13];
fill node[14] withcolor yellow;
draw node[14];
fill node[15] withcolor blue;
draw node[15];
fill node[16] withcolor blue;
draw node[16];
fill node[17] withcolor yellow;
draw node[17];
fill node[18] withcolor yellow;
draw node[18];
fill node[19] withcolor blue;
draw node[19];
draw edgepath((2,1)) withpen pencircle scaled 3 withcolor red;
draw edgepath((4,3)) withpen pencircle scaled 3 withcolor red;
draw edgepath((7,5)) withpen pencircle scaled 3 withcolor red;
draw edgepath((9,8)) withpen pencircle scaled 3 withcolor red;
draw edgepath((11,10)) withpen pencircle scaled 3 withcolor red;
draw edgepath((12,4)) withpen pencircle scaled 3 withcolor red;
draw edgepath((13,3)) withpen pencircle scaled 3 withcolor red;
draw edgepath((13,4)) withpen pencircle scaled 3 withcolor red;
draw edgepath((16,15)) withpen pencircle scaled 3 withcolor red;
label("cost=9" infont defaultfont scaled 2, (65u,-6u));
draw fullcircle scaled 12u shifted centre[1] withcolor red dashed evenly;
draw fullcircle scaled 12u shifted centre[7] withcolor red dashed evenly;
draw frame withcolor white;
endfig;
end
