// A trie for {a, abba, ba, baa, baba, cab} (multiway_trees.tex, "Trie"):
// trie-0 the full trie, trie-1 and trie-2 with chains of single children
// merged into one edge.  Complete frames for \multipdf.
settings.outformat="pdf";
size(500,0);

defaultpen(Courier());

fill(box((-3.3,-2.8),(3,0.2)),white);   // opaque: the frames replace each other
label("$\mathtt{\{a,\, abba,\, ba,\, baa,\, baba,\, cab\}}$", (-3, 0.2), E);

picture nodepic;
picture edgepic;

void node(string str, pair pos) {
  draw(nodepic, str,ellipse, pos, FillDraw(white));
}

void leaf(string str, pair pos) {
  draw(nodepic, str,ellipse, pos, blue+linewidth(2), FillDraw(white));
}

void edge(pair pos1, pair pos2, string str="") {
  draw(edgepic, pos1--pos2);
  if (str!="")
    draw(edgepic, str, ellipse, (pos1+pos2)/2, white, FillDraw(white));
}

pair p0 = (0,0);
node("*", p0);
pair pa = p0+(-2.5,-0.5);
pair pb = p0+(0,-0.5);
pair pc = p0+(2.5,-0.5);
edge(p0, pa, "a");
edge(p0, pb, "b");
edge(p0, pc, "c");
node("a*", pa);
node("b*", pb);
node("c*", pc);

pair pae = pa+(-0.5,-0.5);
pair pab = pa+(0.5,-0.5);
pair pba = pb+(0,-0.5);
pair pca = pc+(0,-0.5);

edge(pa, pae, "\$");
edge(pa, pab, "b");
edge(pb, pba, "a");
edge(pc, pca, "a");
leaf("a\$", pae);
node("ab*", pab);
node("ba*", pba);
node("ca*", pca);

pair pabb = pab+(0,-0.5);
pair pbae = pba+(-1,-0.5);
pair pbaa = pba+(0,-0.5);
pair pbab = pba+(1,-0.5);
pair pcab = pca+(0,-0.5);
node("abb*", pabb);
leaf("ba\$", pbae);
node("baa*", pbaa);
node("bab*", pbab);
node("cab*", pcab);
edge(pab, pabb, "b");
edge(pba, pbae, "\$");
edge(pba, pbaa, "a");
edge(pba, pbab, "b");
edge(pca, pcab, "b");

pair pabba = pabb+(0,-0.5);
pair pbaae = pbaa+(0,-0.5);
pair pbaba = pbab+(0,-0.5);
pair pcabe = pcab+(0,-0.5);
node("abba*", pabba);
leaf("baa\$", pbaae);
node("baba*", pbaba);
leaf("cab\$", pcabe);
edge(pabb, pabba, "a");
edge(pbaa, pbaae, "\$");
edge(pbab, pbaba, "a");
edge(pcab, pcabe, "\$");

pair pabbae = pabba+(0,-0.5);
pair pbabae = pbaba+(0,-0.5);
leaf("abba\$", pabbae);
leaf("baba\$", pbabae);
edge(pabba, pabbae, "\$");
edge(pbaba, pbabae, "\$");



add(edgepic);
add(nodepic);

shipout("trie-0");

erase(edgepic);
erase(nodepic);
erase(currentpicture);

fill(box((-3.3,-2.8),(3,0.2)),white);   // opaque: the frames replace each other
label("$\mathtt{\{a,\, abba,\, ba,\, baa,\, baba,\, cab\}}$", (-3, 0.2), E);

node("*", p0);
edge(p0, pa, "a");
edge(p0, pb, "b");
edge(p0, pc, "cab\$");
node("a*", pa);
node("b*", pb);
leaf("cab\$", pc);

edge(pa, pae, "\$");
edge(pa, pab, "b");
edge(pb, pba, "a");
leaf("a\$", pae);
leaf("abba\$", pab);
node("ba*", pba);

leaf("ba\$", pbae);
leaf("baa\$", pbaa);
leaf("baba\$", pbab);
edge(pba, pbae, "\$");
edge(pba, pbaa, "a\$");
edge(pba, pbab, "ba\$");

add(edgepic);
add(nodepic);

shipout("trie-1");

erase(edgepic);
erase(nodepic);
erase(currentpicture);

fill(box((-3.3,-2.8),(3,0.2)),white);   // opaque: the frames replace each other
label("$\mathtt{\{a,\, abba,\, ba,\, baa,\, baba,\, cab\}}$", (-3, 0.2), E);

node("*", p0);
edge(p0, pa, "a");
edge(p0, pb, "ba");
edge(p0, pc, "cab\$");
node("a*", pa);
node("ba*", pb);
leaf("cab\$", pc);

edge(pa, pae, "\$");
edge(pa, pab, "b");
leaf("a\$", pae);
leaf("abba\$", pab);

pair pba = pb;
pair pbae = pb+(-1,-0.5);
pair pbaa = pb+(0,-0.5);
pair pbab = pb+(1,-0.5);

leaf("ba\$", pbae);
leaf("baa\$", pbaa);
leaf("baba\$", pbab);
edge(pba, pbae, "\$");
edge(pba, pbaa, "a\$");
edge(pba, pbab, "ba\$");

add(edgepic);
add(nodepic);

shipout("trie-2");
erase();
