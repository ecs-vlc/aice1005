import myutil;
size(500,0);


for(int i=0; i<=30; ++i) {
  draw((i,0)--(i,1));
}
draw(box((0,0),(30,1)));
label("\texttt{s[]}", (0,0.5), W);
label(rotate(90)*Label("\texttt{root1}"), (10.5,0), S);
label("-A", (10.5,0.5));
label(rotate(90)*Label("\texttt{root2}"), (20.5,0), S);
label("-B", (20.5,0.5));

shipout("disjointDiag");
