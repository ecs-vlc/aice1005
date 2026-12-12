// Rebalancing an AVL tree after an insertion (balanced_trees.tex,
// "Balancing AVL Trees").  Balance factor = height of left subtree minus
// height of right subtree.  Left: A leans right by one.  Middle: a new node
// in B's right subtree makes A lean right by two.  Right: rotateLeft(A)
// balances both.
import bintree;
unitsize(1cm);
pen bf = red + fontsize(9pt);

void tree(pair o, bool grown, bool rotated, string bfA, string bfB) {
  if (!rotated) {
    pair A = o, B = o + (1.2, -1.2);
    stem(A); join(A, B);
    draw(edge(A, A + (-1.2, -1.2), nodeR, 0), edgePen);
    subtree(A + (-1.2, -1.2), 1.0, magentaT, "$h$");
    draw(edge(B, B + (-0.9, -1.1), nodeR, 0), edgePen);
    subtree(B + (-0.9, -1.1), 1.0, greenT, "$h$");
    draw(edge(B, B + (0.9, -1.1), nodeR, 0), edgePen);
    subtree(B + (0.9, -1.1), grown ? 1.6 : 1.0, brownT, grown ? "$h+1$" : "$h$");
    letter(A, "A"); letter(B, "B");
    label("$" + bfA + "$", A + (nodeR, 0.15), E, bf);
    label("$" + bfB + "$", B + (nodeR, 0.15), E, bf);
  } else {
    pair B = o, A = o + (-1.2, -1.2);
    stem(B); join(B, A);
    draw(edge(A, A + (-0.9, -1.1), nodeR, 0), edgePen);
    subtree(A + (-0.9, -1.1), 1.0, magentaT, "$h$");
    draw(edge(A, A + (0.9, -1.1), nodeR, 0), edgePen);
    subtree(A + (0.9, -1.1), 1.0, greenT, "$h$");
    draw(edge(B, B + (1.2, -1.2), nodeR, 0), edgePen);
    subtree(B + (1.2, -1.2), 1.6, brownT, "$h+1$");
    letter(A, "A"); letter(B, "B");
    label("$" + bfA + "$", A + (nodeR, 0.15), E, bf);
    label("$" + bfB + "$", B + (nodeR, 0.15), E, bf);
  }
}
tree((0, 0), false, false, "-1", "0");
action((2.7, -0.6), (4.6, -0.6), "insert");
tree((5.6, 0), true, false, "-2", "-1");
action((8.3, -0.6), (10.5, -0.6), "rotateLeft(A)");
tree((13.0, 0), true, true, "0", "0");
