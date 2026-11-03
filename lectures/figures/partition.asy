settings.outformat="pdf";
size(150,0);

draw(box((0,0),(2,1)));

label("$\mathcal{X}$",(0,0.5), W);
draw((0.8,0)..(1.1,0.5)..(1.2,1));
draw((0,0.6)..(1,0.5)..(2,0.5));
label("$[a]$",(0,1), SE);
label("$x \sim a$", (0.5,0.8));
label("$[b]$",(0,0), NE);
label("$[c]$",(2,1), SW);
label("$[d]$",(2,0), NW);
