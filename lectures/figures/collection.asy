settings.outformat="pdf";
size(600,0);

int v = 3;
draw(Label("\texttt{Collection<T>}", (0,0)), box, 2pt);

draw(Label("\texttt{Set<T>}", (-15,-v)), box, 2pt);
draw(Label("\texttt{List<T>}", (0,-v)), box, 2pt);
draw(Label("\texttt{Queue<T>}", (15,-v)), box, 2pt);

real x=0.5;
draw((-15,-v+x)--(-15,-0.5v)--(-2,-0.5v)--(-2,-x), Arrow(NoFill));
draw((0,-v+x)--(0,-x), Arrow(NoFill));
draw((15,-v+x)--(15,-0.5v)--(2,-0.5v)--(2,-x), Arrow(NoFill));

draw(Label("\texttt{SortedSet<T>}", (-18,-2v)), box, 2pt);
draw(Label("\texttt{HashSet<T>}", (-12,-2v)), box, 2pt);
draw((-18,-2v+x)--(-18,-1.5v)--(-16,-1.5v)--(-16,-v-x), Arrow(NoFill));
draw((-12,-2v+x)--(-12,-1.5v)--(-14,-1.5v)--(-14,-v-x), Arrow(NoFill));


draw(Label("\texttt{ArrayList<T>}", (-6,-2v)), box, 2pt);
draw(Label("\texttt{Vector<T>}", (0,-2v)), box, 2pt);
draw(Label("\texttt{LinkedList<T>}", (6,-2v)), box, 2pt);
draw((-6,-2v+x)--(-6,-1.5v)--(-1,-1.5v)--(-1,-v-x), dashed, Arrow(NoFill));
draw((0,-2v+x)--(0,-v-x), Arrow(NoFill));
draw((6,-2v+x)--(6,-1.5v)--(1,-1.5v)--(1,-v-x), dashed, Arrow(NoFill));

draw(Label("\texttt{BlockingQueue<T>}", (18,-2v)), box, 2pt);
draw(Label("\texttt{Deque<T>}", (12,-2v)), box, 2pt);
draw((18,-2v+x)--(18,-1.5v)--(16,-1.5v)--(16,-v-x), Arrow(NoFill));
draw((12,-2v+x)--(12,-1.5v)--(14,-1.5v)--(14,-v-x), Arrow(NoFill));
draw((9.2,-2v)--(10,-2v), dashed, Arrow(NoFill));


draw(Label("\texttt{TreeSet<T>}", (-19,-3v)), box, 2pt);
draw((-19,-3v+x)--(-19,-2v-x), dashed, Arrow(NoFill));

draw(Label("\texttt{LinkedHashSet<T>}", (-11,-3v)), box, 2pt);
draw((-11,-3v+x)--(-11,-2v-x), dashed, Arrow(NoFill));

draw(Label("\texttt{Stack<T>}", (0,-3v)), box, 2pt);
draw((0,-3v+x)--(0,-2v-x), dashed, Arrow(NoFill));

draw(Label("\texttt{BlockingDeque<T>}", (12,-3v)), box, 2pt);
draw((12,-3v+x)--(12,-2v-x), Arrow(NoFill));
draw((15.8,-3v)--(18,-3v)--(18,-2v-x), Arrow(NoFill));
