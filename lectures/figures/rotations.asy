// Rotations (balanced_trees.tex): left-rotation.pdf, right-rotation.pdf,
// left-rotation1.pdf (with the names e and r used in the code) and
// left-right-rotation.pdf (a double rotation).  Subtrees are triangles; the
// orange labels give the range of keys each holds.
import bintree;
unitsize(1cm);

// the tree with A at the top and B its right child, then the same keys with
// B at the top; `a`, `b` are the names printed on the two nodes
void before(pair o, string a, string b, bool ranges) {
  pair A = o, B = o + (1.2, -1.2);
  stem(A);
  join(A, B);
  draw(edge(A, A + (-1.2, -1.2), nodeR, 0), edgePen);
  subtree(A + (-1.2, -1.2), 1.0, magentaT, "", ranges ? "$<" + a + "$" : "");
  draw(edge(B, B + (-0.9, -1.1), nodeR, 0), edgePen);
  subtree(B + (-0.9, -1.1), 1.0, greenT, "", ranges ? "$" + a + "\ldots " + b + "$" : "");
  draw(edge(B, B + (0.9, -1.1), nodeR, 0), edgePen);
  subtree(B + (0.9, -1.1), 1.8, brownT, "", ranges ? "$>" + b + "$" : "");
  letter(A, a);
  letter(B, b);
}

void after(pair o, string a, string b, bool ranges) {
  pair B = o, A = o + (-1.2, -1.2);
  stem(B);
  join(B, A);
  draw(edge(A, A + (-0.9, -1.1), nodeR, 0), edgePen);
  subtree(A + (-0.9, -1.1), 1.0, magentaT, "", ranges ? "$<" + a + "$" : "");
  draw(edge(A, A + (0.9, -1.1), nodeR, 0), edgePen);
  subtree(A + (0.9, -1.1), 1.0, greenT, "", ranges ? "$" + a + "\ldots " + b + "$" : "");
  draw(edge(B, B + (1.2, -1.2), nodeR, 0), edgePen);
  subtree(B + (1.2, -1.2), 1.8, brownT, "", ranges ? "$>" + b + "$" : "");
  letter(A, a);
  letter(B, b);
}

before((0, 0), "A", "B", true);
action((2.6, -0.6), (5.0, -0.6), "rotateLeft(A)");
after((7.6, 0), "A", "B", true);
shipout("left-rotation");
erase();

after((1.2, 0), "A", "B", true);
action((2.8, -0.6), (5.2, -0.6), "rotateRight(B)");
before((6.4, 0), "A", "B", true);
shipout("right-rotation");
erase();

before((0, 0), "e", "r", false);
action((2.6, -0.6), (5.0, -0.6), "rotateLeft(e)");
after((7.6, 0), "e", "r", false);
shipout("left-rotation1");
erase();

// double rotation: C at the top, its left child A, and A's right child B
// (the inside grandchild) holding the extra height
void stage1(pair o) {
  pair C = o, A = o + (-1.3, -1.1), B = A + (1.0, -1.1);
  stem(C); join(C, A); join(A, B);
  draw(edge(A, A + (-0.9, -1.1), nodeR, 0), edgePen); subtree(A + (-0.9, -1.1), 1.0, magentaT);
  draw(edge(B, B + (-0.6, -1.0), nodeR, 0), edgePen); subtree(B + (-0.6, -1.0), 0.9, greenT);
  draw(edge(B, B + (0.6, -1.0), nodeR, 0), edgePen); subtree(B + (0.6, -1.0), 0.9, brownT);
  draw(edge(C, C + (1.0, -1.1), nodeR, 0), edgePen); subtree(C + (1.0, -1.1), 1.0, tealT);
  letter(C, "C"); letter(A, "A"); letter(B, "B");
}
void stage2(pair o) {   // after rotateLeft(A)
  pair C = o, B = o + (-1.3, -1.1), A = B + (-1.0, -1.1);
  stem(C); join(C, B); join(B, A);
  draw(edge(A, A + (-0.6, -1.0), nodeR, 0), edgePen); subtree(A + (-0.6, -1.0), 1.0, magentaT);
  draw(edge(A, A + (0.6, -1.0), nodeR, 0), edgePen); subtree(A + (0.6, -1.0), 0.9, greenT);
  draw(edge(B, B + (0.8, -1.1), nodeR, 0), edgePen); subtree(B + (0.8, -1.1), 0.9, brownT);
  draw(edge(C, C + (1.0, -1.1), nodeR, 0), edgePen); subtree(C + (1.0, -1.1), 1.0, tealT);
  letter(C, "C"); letter(B, "B"); letter(A, "A");
}
void stage3(pair o) {   // after rotateRight(C)
  pair B = o, A = o + (-1.6, -1.1), C = o + (1.6, -1.1);
  stem(B); join(B, A); join(B, C);
  draw(edge(A, A + (-0.6, -1.0), nodeR, 0), edgePen); subtree(A + (-0.6, -1.0), 1.0, magentaT);
  draw(edge(A, A + (0.6, -1.0), nodeR, 0), edgePen); subtree(A + (0.6, -1.0), 0.9, greenT);
  draw(edge(C, C + (-0.6, -1.0), nodeR, 0), edgePen); subtree(C + (-0.6, -1.0), 0.9, brownT);
  draw(edge(C, C + (0.6, -1.0), nodeR, 0), edgePen); subtree(C + (0.6, -1.0), 1.0, tealT);
  letter(B, "B"); letter(A, "A"); letter(C, "C");
}
stage1((1.8, 0));
action((3.3, -0.6), (5.5, -0.6), "rotateLeft(A)");
stage2((8.6, 0));
action((10.1, -0.6), (12.3, -0.6), "rotateRight(C)");
stage3((14.6, 0));
shipout("left-right-rotation");
erase();
