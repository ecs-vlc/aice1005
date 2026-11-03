input boxes;
input trees

verbatimtex
\documentclass{article}
\begin{document}

etex

beginfig(0)
  draw (0,0)--(264,0)--(264,127)--(0,127)--cycle withcolor white;
  tree.t(btex \textbf{\Large 80} etex)
  (tree(btex \textbf{\Large 20} etex)
  (tree(btex \textbf{\Large 15} etex)
  (tree(btex \textbf{\Large 8} etex)
  (leaf(btex {\small null} etex),leaf(btex {\small null} etex)),tree(btex \textbf{\Large 17} etex)
  (leaf(btex {\small null} etex),leaf(btex {\small null} etex))),tree(btex \textbf{\Large 50} etex)
  (leaf(btex {\small null} etex),leaf(btex {\small null} etex))),tree(btex \textbf{\Large 110} etex)
  (tree(btex \textbf{\Large 90} etex)
  (leaf(btex {\small null} etex),tree(btex \textbf{\Large 105} etex)
  (leaf(btex {\small null} etex),leaf(btex {\small null} etex))),leaf(btex {\small null} etex)));
   t.c = (160,130);
   drawtrees(t)
endfig
end
