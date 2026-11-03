verbatimtex
\documentclass{article}
\begin{document}
etex

input boxes;

vardef testit@#(text tt) =
  beginbox_("testpath_","sizetest_",@#,tt);
  generic_declare(pair) _n.sw, _n.s, _n.se, _n.e, _n.ne, _n.n, _n.nw, _n.w;
  0 = xpart (@#nw-@#sw) = ypart(@#se-@#sw);
  0 = xpart(@#ne-@#se) = ypart(@#ne-@#nw);
  @#w = .5[@#nw,@#sw];
  @#s = .5[@#sw,@#se];
  @#e = .5[@#ne,@#se];
  @#n = .5[@#ne,@#nw];
  @#ne-@#c = @#c-@#sw = (@#dx,@#dy) + .5*(urcorner pic_@# - llcorner pic_@#);
  endbox_(clearb_,@#);
enddef;

def testpath_(suffix $) =
  $.n -- $.e -- $.s -- $.w -- cycle
enddef;

def sizetest_(suffix $) =
  if unknown $.dx: $.dx=3*defaultdx; fi
  if unknown $.dy: $.dy=3*defaultdy; fi
enddef;

def drawmidarrow(expr p)=
  drawarrow subpath (0, 0.4*length(p)) of p;
  draw p;
enddef;

def connect(expr a, b)=
  drawmidarrow(a--(xpart b, ypart a)--b);
enddef;

u = 7mm;

beginfig(-1)
  % start
  circleit.start("start");
  start.dx=start.dy;
  % s
  testit.s(btex $a\leq b$ etex);
  start.s=s.n+(0,1u);
  drawboxed(start,s);
  drawmidarrow(start.s -- s.n);
  label.urt("abc",s.n) withcolor red;
  % y
  testit.y(btex $b\leq c$ etex);
  y.n=s.w-(3u,1u);
  drawboxed(y)
  connect(s.w, y.n);
  label.ulft("yes",s.w);
  label.urt("abc",y.n) withcolor red;
  % n
  testit.n(btex $a\leq c$ etex);
  n.n=s.e+(3u,-1u);
  drawboxed(n)
  connect(s.e, n.n);
  label.urt("no",s.e);
  label.urt("bac",n.n) withcolor red;
  % yy
  boxit.yy(btex $a\leq b\leq c$ etex);
  yy.n=y.w-(1u,1u);
  drawboxed(yy)
  connect(y.w,yy.n);
  label.ulft("yes",y.w);
  label.urt("abc",yy.n) withcolor red;
  % ny
  boxit.ny(btex $b\leq a\leq c$ etex);
  ny.n=n.w-(1u,1u);
  drawboxed(ny)
  connect(n.w,ny.n);
  label.ulft("yes",n.w);
  label.urt("bac",ny.n) withcolor red;
  % yn
  testit.yn(btex $a\leq c$ etex);
  yn.n=y.e+(1u,-1u);
  drawboxed(yn);
  connect(y.e,yn.n);
  label.urt("no",y.e);
  label.urt("acb",yn.n) withcolor red;
  % yny
  boxit.yny(btex $a\leq c\leq b$ etex);
  yny.n=yn.w-(1u,1u);
  drawboxed(yny)
  connect(yn.w,yny.n);
  label.ulft("yes",yn.w);
  label.urt("acb",yny.n) withcolor red;
  % yyn
  boxit.yyn(btex $c\leq a\leq b$ etex);
  yyn.n=yn.e+(1u,-1u);
  drawboxed(yyn)
  connect(yn.e,yyn.n);
  label.urt("no",yn.e);
  label.urt("cab",yyn.n) withcolor red;
  % nn
  testit.nn(btex $b\leq c$ etex);
  nn.n=n.e+(1u,-1u);
  drawboxed(nn)
  connect(n.e, nn.n);
  label.urt("no",n.e);
  label.urt("bca",nn.n) withcolor red;
  % nny
  boxit.nny(btex $b\leq c\leq a$ etex);
  nny.n=nn.w-(1u,1u);
  drawboxed(nny)
  connect(nn.w,nny.n);
  label.ulft("yes",nn.w);
  label.urt("bca",nny.n) withcolor red;
  % nnn
  boxit.nnn(btex $c\leq b\leq a$ etex);
  nnn.n=nn.e+(1u,-1u);
  drawboxed(nnn)
  connect(nn.e,nnn.n);
  label.urt("no",nn.e);
  label.urt("cba",nnn.n) withcolor red;
endfig;

end;
