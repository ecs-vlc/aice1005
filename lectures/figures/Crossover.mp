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
frame:= (-7u,-17u)--(-7u,167u)--(227u,167u)--(227u,-17u)--cycle;
n:=20;
% Positions
centre[0]:=(94.9112,51.6821)*u;
centre[1]:=(2.22603,8.29262)*u;
centre[2]:=(5.98764,39.3321)*u;
centre[3]:=(60.6489,62.8542)*u;
centre[4]:=(50.5653,31.8558)*u;
centre[5]:=(82.756,25.5688)*u;
centre[6]:=(72.7753,4.02892)*u;
centre[7]:=(52.2004,0.713371)*u;
centre[8]:=(26.8443,6.29929)*u;
centre[9]:=(44.7646,63.3563)*u;
centre[10]:=(78.2855,55.2367)*u;
centre[11]:=(29.3272,47.7791)*u;
centre[12]:=(58.7506,17.8371)*u;
centre[13]:=(29.3961,26.0643)*u;
centre[14]:=(98.5771,12.3692)*u;
centre[15]:=(66.1604,35.9743)*u;
centre[16]:=(94.1234,35.5026)*u;
centre[17]:=(19.4554,60.4757)*u;
centre[18]:=(93.6527,69.9614)*u;
centre[19]:=(11.56,21.6382)*u;
% Edges
edge[0]:=(0,10);
edge[1]:=(0,15);
edge[2]:=(0,18);
edge[3]:=(1,8);
edge[4]:=(1,19);
edge[5]:=(2,11);
edge[6]:=(2,13);
edge[7]:=(2,17);
edge[8]:=(2,19);
edge[9]:=(3,4);
edge[10]:=(3,9);
edge[11]:=(3,10);
edge[12]:=(3,13);
edge[13]:=(3,15);
edge[14]:=(3,18);
edge[15]:=(4,8);
edge[16]:=(4,9);
edge[17]:=(4,12);
edge[18]:=(4,15);
edge[19]:=(5,6);
edge[20]:=(5,10);
edge[21]:=(5,12);
edge[22]:=(5,14);
edge[23]:=(5,15);
edge[24]:=(6,7);
edge[25]:=(6,12);
edge[26]:=(6,14);
edge[27]:=(6,15);
edge[28]:=(7,8);
edge[29]:=(7,12);
edge[30]:=(7,13);
edge[31]:=(8,12);
edge[32]:=(8,13);
edge[33]:=(8,19);
edge[34]:=(9,11);
edge[35]:=(9,15);
edge[36]:=(9,17);
edge[37]:=(10,15);
edge[38]:=(10,16);
edge[39]:=(10,18);
edge[40]:=(11,13);
edge[41]:=(11,17);
edge[42]:=(12,13);
edge[43]:=(12,14);
edge[44]:=(12,15);
edge[45]:=(13,19);
edge[46]:=(14,16);
no_edges:=47;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
path node[];
for i:=0 upto n-1:
  node[i]:= fullcircle scaled 6u shifted centre[i];
endfor


def drawnode(expr i)=
  draw node[i];
enddef;

def rectangle(expr xl, xu, yl, yu)=
  (xl,yl)--(xl,yu)--(xu,yu)--(xu,yl)--cycle
enddef;

def hideunder(expr p)=
  fill p withcolor white;
enddef;

def edgepath(expr edge)=
  begingroup
    save i,j;
    i := xpart edge;
    j := ypart edge;
    centre[i]--centre[j] cutbefore node[i] cutafter node[j]
  endgroup
enddef;

def cross(expr i, x, y)=
  path p;%
  p := (-8,-8)--(8,8);
  draw p shifted (centre[i]+(x,y)*u) withpen pencircle scaled 2;
  p := (-8,8)--(8,-8);
  draw p shifted (centre[i]+(x,y)*u) withpen pencircle scaled 2;
enddef;

color yellow;
yellow=(1,1,0);
blue:=(0.02,0.02,1);

beginfig(0)
  for i:=0 upto n-1:
     draw node[i] shifted (0u,90u);
  endfor;
    for k:=0 upto no_edges-1:
      draw edgepath(edge[k]) shifted (0u,90u);
    endfor;
  for i:=0 upto n-1:
     draw node[i] shifted (120u,90u);
  endfor;
    for k:=0 upto no_edges-1:
      draw edgepath(edge[k]) shifted (120u,90u);
    endfor;
  for i:=0 upto n-1:
     draw node[i] shifted (0u,0u);
  endfor;
    for k:=0 upto no_edges-1:
      draw edgepath(edge[k]) shifted (0u,0u);
    endfor;
  for i:=0 upto n-1:
     draw node[i] shifted (120u,0u);
  endfor;
    for k:=0 upto no_edges-1:
      draw edgepath(edge[k]) shifted (120u,0u);
    endfor;
fill node[0] shifted (0u,90u) withcolor blue;
draw node[0] shifted (0u,90u);
fill node[1] shifted (0u,90u) withcolor green;
draw node[1] shifted (0u,90u);
fill node[2] shifted (0u,90u) withcolor yellow;
draw node[2] shifted (0u,90u);
fill node[3] shifted (0u,90u) withcolor yellow;
draw node[3] shifted (0u,90u);
fill node[4] shifted (0u,90u) withcolor green;
draw node[4] shifted (0u,90u);
fill node[5] shifted (0u,90u) withcolor red;
draw node[5] shifted (0u,90u);
fill node[6] shifted (0u,90u) withcolor green;
draw node[6] shifted (0u,90u);
fill node[7] shifted (0u,90u) withcolor blue;
draw node[7] shifted (0u,90u);
fill node[8] shifted (0u,90u) withcolor red;
draw node[8] shifted (0u,90u);
fill node[9] shifted (0u,90u) withcolor blue;
draw node[9] shifted (0u,90u);
fill node[10] shifted (0u,90u) withcolor green;
draw node[10] shifted (0u,90u);
fill node[11] shifted (0u,90u) withcolor red;
draw node[11] shifted (0u,90u);
fill node[12] shifted (0u,90u) withcolor yellow;
draw node[12] shifted (0u,90u);
fill node[13] shifted (0u,90u) withcolor green;
draw node[13] shifted (0u,90u);
fill node[14] shifted (0u,90u) withcolor blue;
draw node[14] shifted (0u,90u);
fill node[15] shifted (0u,90u) withcolor red;
draw node[15] shifted (0u,90u);
fill node[16] shifted (0u,90u) withcolor red;
draw node[16] shifted (0u,90u);
fill node[17] shifted (0u,90u) withcolor green;
draw node[17] shifted (0u,90u);
fill node[18] shifted (0u,90u) withcolor red;
draw node[18] shifted (0u,90u);
fill node[19] shifted (0u,90u) withcolor blue;
draw node[19] shifted (0u,90u);
fill node[0] shifted (120u,90u) withcolor red;
draw node[0] shifted (120u,90u);
fill node[1] shifted (120u,90u) withcolor blue;
draw node[1] shifted (120u,90u);
fill node[2] shifted (120u,90u) withcolor green;
draw node[2] shifted (120u,90u);
fill node[3] shifted (120u,90u) withcolor red;
draw node[3] shifted (120u,90u);
fill node[4] shifted (120u,90u) withcolor yellow;
draw node[4] shifted (120u,90u);
fill node[5] shifted (120u,90u) withcolor red;
draw node[5] shifted (120u,90u);
fill node[6] shifted (120u,90u) withcolor green;
draw node[6] shifted (120u,90u);
fill node[7] shifted (120u,90u) withcolor blue;
draw node[7] shifted (120u,90u);
fill node[8] shifted (120u,90u) withcolor green;
draw node[8] shifted (120u,90u);
fill node[9] shifted (120u,90u) withcolor green;
draw node[9] shifted (120u,90u);
fill node[10] shifted (120u,90u) withcolor yellow;
draw node[10] shifted (120u,90u);
fill node[11] shifted (120u,90u) withcolor red;
draw node[11] shifted (120u,90u);
fill node[12] shifted (120u,90u) withcolor red;
draw node[12] shifted (120u,90u);
fill node[13] shifted (120u,90u) withcolor yellow;
draw node[13] shifted (120u,90u);
fill node[14] shifted (120u,90u) withcolor blue;
draw node[14] shifted (120u,90u);
fill node[15] shifted (120u,90u) withcolor blue;
draw node[15] shifted (120u,90u);
fill node[16] shifted (120u,90u) withcolor red;
draw node[16] shifted (120u,90u);
fill node[17] shifted (120u,90u) withcolor blue;
draw node[17] shifted (120u,90u);
fill node[18] shifted (120u,90u) withcolor green;
draw node[18] shifted (120u,90u);
fill node[19] shifted (120u,90u) withcolor red;
draw node[19] shifted (120u,90u);
draw frame withcolor white;
endfig;
beginfig(1)
draw edgepath((15,5)) shifted (0u,90u)  withpen pencircle scaled 3 withcolor red;
label("cost=1" infont defaultfont scaled 3, (50u,84u));
draw edgepath((12,5)) shifted (120u,90u)  withpen pencircle scaled 3 withcolor red;
label("cost=1" infont defaultfont scaled 3, (170u,84u));
draw frame withcolor white;
endfig;
beginfig(2)
fill node[0] shifted (0u,0u) withcolor blue;
draw node[0] shifted (0u,0u);
fill node[1] shifted (0u,0u) withcolor white;
draw node[1] shifted (0u,0u);
fill node[2] shifted (0u,0u) withcolor yellow;
draw node[2] shifted (0u,0u);
fill node[3] shifted (0u,0u) withcolor yellow;
draw node[3] shifted (0u,0u);
fill node[4] shifted (0u,0u) withcolor white;
draw node[4] shifted (0u,0u);
fill node[5] shifted (0u,0u) withcolor red;
draw node[5] shifted (0u,0u);
fill node[6] shifted (0u,0u) withcolor green;
draw node[6] shifted (0u,0u);
fill node[7] shifted (0u,0u) withcolor blue;
draw node[7] shifted (0u,0u);
fill node[8] shifted (0u,0u) withcolor red;
draw node[8] shifted (0u,0u);
fill node[9] shifted (0u,0u) withcolor blue;
draw node[9] shifted (0u,0u);
fill node[10] shifted (0u,0u) withcolor green;
draw node[10] shifted (0u,0u);
fill node[11] shifted (0u,0u) withcolor red;
draw node[11] shifted (0u,0u);
fill node[12] shifted (0u,0u) withcolor yellow;
draw node[12] shifted (0u,0u);
fill node[13] shifted (0u,0u) withcolor green;
draw node[13] shifted (0u,0u);
fill node[14] shifted (0u,0u) withcolor blue;
draw node[14] shifted (0u,0u);
fill node[15] shifted (0u,0u) withcolor white;
draw node[15] shifted (0u,0u);
fill node[16] shifted (0u,0u) withcolor white;
draw node[16] shifted (0u,0u);
fill node[17] shifted (0u,0u) withcolor white;
draw node[17] shifted (0u,0u);
fill node[18] shifted (0u,0u) withcolor red;
draw node[18] shifted (0u,0u);
fill node[19] shifted (0u,0u) withcolor white;
draw node[19] shifted (0u,0u);
fill node[0] shifted (120u,0u) withcolor white;
draw node[0] shifted (120u,0u);
fill node[1] shifted (120u,0u) withcolor green;
draw node[1] shifted (120u,0u);
fill node[2] shifted (120u,0u) withcolor white;
draw node[2] shifted (120u,0u);
fill node[3] shifted (120u,0u) withcolor white;
draw node[3] shifted (120u,0u);
fill node[4] shifted (120u,0u) withcolor green;
draw node[4] shifted (120u,0u);
fill node[5] shifted (120u,0u) withcolor white;
draw node[5] shifted (120u,0u);
fill node[6] shifted (120u,0u) withcolor white;
draw node[6] shifted (120u,0u);
fill node[7] shifted (120u,0u) withcolor white;
draw node[7] shifted (120u,0u);
fill node[8] shifted (120u,0u) withcolor white;
draw node[8] shifted (120u,0u);
fill node[9] shifted (120u,0u) withcolor white;
draw node[9] shifted (120u,0u);
fill node[10] shifted (120u,0u) withcolor white;
draw node[10] shifted (120u,0u);
fill node[11] shifted (120u,0u) withcolor white;
draw node[11] shifted (120u,0u);
fill node[12] shifted (120u,0u) withcolor white;
draw node[12] shifted (120u,0u);
fill node[13] shifted (120u,0u) withcolor white;
draw node[13] shifted (120u,0u);
fill node[14] shifted (120u,0u) withcolor white;
draw node[14] shifted (120u,0u);
fill node[15] shifted (120u,0u) withcolor red;
draw node[15] shifted (120u,0u);
fill node[16] shifted (120u,0u) withcolor red;
draw node[16] shifted (120u,0u);
fill node[17] shifted (120u,0u) withcolor green;
draw node[17] shifted (120u,0u);
fill node[18] shifted (120u,0u) withcolor white;
draw node[18] shifted (120u,0u);
fill node[19] shifted (120u,0u) withcolor blue;
draw node[19] shifted (120u,0u);
draw frame withcolor white;
endfig;
beginfig(3)
fill node[0] shifted (0u,0u) withcolor blue;
draw node[0] shifted (0u,0u);
fill node[1] shifted (0u,0u) withcolor blue;
draw node[1] shifted (0u,0u);
fill node[2] shifted (0u,0u) withcolor yellow;
draw node[2] shifted (0u,0u);
fill node[3] shifted (0u,0u) withcolor yellow;
draw node[3] shifted (0u,0u);
fill node[4] shifted (0u,0u) withcolor yellow;
draw node[4] shifted (0u,0u);
fill node[5] shifted (0u,0u) withcolor red;
draw node[5] shifted (0u,0u);
fill node[6] shifted (0u,0u) withcolor green;
draw node[6] shifted (0u,0u);
fill node[7] shifted (0u,0u) withcolor blue;
draw node[7] shifted (0u,0u);
fill node[8] shifted (0u,0u) withcolor red;
draw node[8] shifted (0u,0u);
fill node[9] shifted (0u,0u) withcolor blue;
draw node[9] shifted (0u,0u);
fill node[10] shifted (0u,0u) withcolor green;
draw node[10] shifted (0u,0u);
fill node[11] shifted (0u,0u) withcolor red;
draw node[11] shifted (0u,0u);
fill node[12] shifted (0u,0u) withcolor yellow;
draw node[12] shifted (0u,0u);
fill node[13] shifted (0u,0u) withcolor green;
draw node[13] shifted (0u,0u);
fill node[14] shifted (0u,0u) withcolor blue;
draw node[14] shifted (0u,0u);
fill node[15] shifted (0u,0u) withcolor blue;
draw node[15] shifted (0u,0u);
fill node[16] shifted (0u,0u) withcolor red;
draw node[16] shifted (0u,0u);
fill node[17] shifted (0u,0u) withcolor blue;
draw node[17] shifted (0u,0u);
fill node[18] shifted (0u,0u) withcolor red;
draw node[18] shifted (0u,0u);
fill node[19] shifted (0u,0u) withcolor red;
draw node[19] shifted (0u,0u);
fill node[0] shifted (120u,0u) withcolor red;
draw node[0] shifted (120u,0u);
fill node[1] shifted (120u,0u) withcolor green;
draw node[1] shifted (120u,0u);
fill node[2] shifted (120u,0u) withcolor green;
draw node[2] shifted (120u,0u);
fill node[3] shifted (120u,0u) withcolor red;
draw node[3] shifted (120u,0u);
fill node[4] shifted (120u,0u) withcolor green;
draw node[4] shifted (120u,0u);
fill node[5] shifted (120u,0u) withcolor red;
draw node[5] shifted (120u,0u);
fill node[6] shifted (120u,0u) withcolor green;
draw node[6] shifted (120u,0u);
fill node[7] shifted (120u,0u) withcolor blue;
draw node[7] shifted (120u,0u);
fill node[8] shifted (120u,0u) withcolor green;
draw node[8] shifted (120u,0u);
fill node[9] shifted (120u,0u) withcolor green;
draw node[9] shifted (120u,0u);
fill node[10] shifted (120u,0u) withcolor yellow;
draw node[10] shifted (120u,0u);
fill node[11] shifted (120u,0u) withcolor red;
draw node[11] shifted (120u,0u);
fill node[12] shifted (120u,0u) withcolor red;
draw node[12] shifted (120u,0u);
fill node[13] shifted (120u,0u) withcolor yellow;
draw node[13] shifted (120u,0u);
fill node[14] shifted (120u,0u) withcolor blue;
draw node[14] shifted (120u,0u);
fill node[15] shifted (120u,0u) withcolor red;
draw node[15] shifted (120u,0u);
fill node[16] shifted (120u,0u) withcolor red;
draw node[16] shifted (120u,0u);
fill node[17] shifted (120u,0u) withcolor green;
draw node[17] shifted (120u,0u);
fill node[18] shifted (120u,0u) withcolor green;
draw node[18] shifted (120u,0u);
fill node[19] shifted (120u,0u) withcolor blue;
draw node[19] shifted (120u,0u);
draw frame withcolor white;
endfig;
beginfig(4)
draw edgepath((4,3)) shifted (0u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((12,4)) shifted (0u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((15,0)) shifted (0u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((15,9)) shifted (0u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((17,9)) shifted (0u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((19,8)) shifted (0u,0u)  withpen pencircle scaled 3 withcolor red;
label("cost=6" infont defaultfont scaled 3, (50u,-6u));
draw edgepath((8,1)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((8,4)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((9,4)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((12,5)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((15,0)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((15,3)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((15,5)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((15,12)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((17,2)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
draw edgepath((17,9)) shifted (120u,0u)  withpen pencircle scaled 3 withcolor red;
label("cost=10" infont defaultfont scaled 3, (170u,-6u));
draw frame withcolor white;
endfig;
end
