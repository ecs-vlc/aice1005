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
n:=15;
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
centre[10]:=(53.6885,8.99899)*u;
centre[11]:=(69.3849,24.5456)*u;
centre[12]:=(89.5291,90.5091)*u;
centre[13]:=(58.6544,68.2558)*u;
centre[14]:=(117.501,25.4816)*u;
% Edges
edge[0]:=(0,7);
weight[0]:=14;
edge[1]:=(0,5);
weight[1]:=21;
edge[2]:=(1,2);
weight[2]:=11;
edge[3]:=(1,10);
weight[3]:=16;
edge[4]:=(2,6);
weight[4]:=18;
edge[5]:=(3,8);
weight[5]:=6;
edge[6]:=(3,12);
weight[6]:=13;
edge[7]:=(3,4);
weight[7]:=17;
edge[8]:=(3,5);
weight[8]:=22;
edge[9]:=(4,11);
weight[9]:=0;
edge[10]:=(4,13);
weight[10]:=3;
edge[11]:=(4,14);
weight[11]:=23;
edge[12]:=(4,7);
weight[12]:=27;
edge[13]:=(4,12);
weight[13]:=28;
edge[14]:=(5,7);
weight[14]:=1;
edge[15]:=(5,14);
weight[15]:=15;
edge[16]:=(5,8);
weight[16]:=25;
edge[17]:=(6,11);
weight[17]:=10;
edge[18]:=(6,10);
weight[18]:=19;
edge[19]:=(6,13);
weight[19]:=29;
edge[20]:=(7,14);
weight[20]:=4;
edge[21]:=(8,14);
weight[21]:=9;
edge[22]:=(8,9);
weight[22]:=24;
edge[23]:=(9,14);
weight[23]:=7;
edge[24]:=(9,11);
weight[24]:=26;
edge[25]:=(10,11);
weight[25]:=8;
edge[26]:=(11,13);
weight[26]:=2;
edge[27]:=(11,14);
weight[27]:=12;
edge[28]:=(11,12);
weight[28]:=20;
edge[29]:=(12,13);
weight[29]:=5;
no_edges:=30;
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
%    writeweight(edge,weight,k);
  endfor;
draw frame withcolor white;
endfig;
beginfig(1)
fill node[1] withcolor red;label("1", centre[1]);
fill node[4] withcolor red;label("4", centre[4]);
fill node[5] withcolor red;label("5", centre[5]);
fill node[6] withcolor red;label("6", centre[6]);
fill node[7] withcolor red;label("7", centre[7]);
fill node[8] withcolor red;label("8", centre[8]);
fill node[9] withcolor red;label("9", centre[9]);
fill node[11] withcolor red;label("11", centre[11]);
fill node[12] withcolor red;label("12", centre[12]);
draw frame withcolor white;
endfig;
end
