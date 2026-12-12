// An expression tree (trees.tex, "Uses of Binary Trees").
import bintree;
unitsize(1cm);

GNode t = g("$\times$", g("$+$", g("4"), g("$y$")),
                         g("$\times$", g("2"), g("$+$", g("6"), g("$x$"))));
layout(t, 1.0, 1.0);
drawTree(t, labelled = true);
label("$(4+y)\times\bigl(2\times(6+x)\bigr)$", (6.5, -1.5), E);
