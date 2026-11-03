settings.outformat="pdf";
size(500,0);

defaultpen(Courier());

label("\{\$,\, a\$,\, na\$,\, ana\$,\, nana\$,\, anana\$,\, banana\$\}", (0, 0.3));

picture nodepic;
picture edgepic;

void node(string str, pair pos) {
  draw(nodepic, str,ellipse, pos, FillDraw(white));
}

void leaf(string str, pair pos) {
  draw(nodepic, str+"\$",ellipse, pos, blue+linewidth(2), FillDraw(white));
}

void edge(pair pos1, pair pos2, string str="") {
  draw(edgepic, pos1--pos2);
  if (str!="")
    draw(edgepic, str, ellipse, (pos1+pos2)/2, white, FillDraw(white));
}

pair p0 = (0,0);
node("*", p0);
pair pe = p0+(-2.5,-0.5);
pair pa = p0+(-1,-0.5);
pair pb = p0+(0.5,-0.5);
pair pna = p0+(2,-0.5);
edge(p0, pe, "\$");
edge(p0, pa, "a");
edge(p0, pb, "banana\$");
edge(p0, pna, "na");
leaf("", pe);
node("a*", pa);
leaf("banana", pb);
node("na", pna);

pair pae = pa+(-0.5,-0.5);
pair pana = pa+(0.5,-0.5);
edge(pa, pae, "\$");
edge(pa, pana, "na");
leaf("a", pae);
node("ana", pana);
pair pnae = pna +(-0.5,-0.5);
pair pnanae = pna +(0.5,-0.5);
edge(pna, pnae, "\$");
edge(pna, pnanae, "na\$");
leaf("na", pnae);
leaf("nana", pnanae);
pair panae = pana+(-0.5,-0.5);
pair pananae = pana+(0.5,-0.5);
edge(pana, panae, "\$");
edge(pana, pananae, "na\$");
leaf("ana", panae);
leaf("anana", pananae);

add(edgepic);
add(nodepic);

shipout("suffixBanana");
