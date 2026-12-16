// The simplex method walking along the edges of a polytope, from
// simplexWalkData.py (simplexWalk_data.asy).  Replaces Simplex_description.png.
import myutil;
include "simplexWalk_data.asy";

unitsize(1.5cm);
for (int k = 0; k < edge.length; ++k)
  draw(V[edge[k][0]]--V[edge[k][1]],
       seen[k] ? black + linewidth(0.9) : gray(0.55) + dashed + linewidth(0.6));
for (int k = 0; k + 1 < walk.length; ++k)
  draw(V[walk[k]]--V[walk[k + 1]], red + linewidth(2.2), Arrow(9), Margins);
dot(V[walk[0]], blue + linewidth(7));
dot(V[walk[walk.length - 1]], heavygreen + linewidth(7));
label("start", V[walk[0]], S, blue, Fill(white));
label("optimum", V[walk[walk.length - 1]] + (0.12, 0.12), NE, heavygreen, Fill(white));
pair o = (min(currentpicture).x/1.5cm + 0.2, max(currentpicture).y/1.5cm - 0.2);
draw(o--o + 0.8*unit(cdir), linewidth(1.2), Arrow(8));
label("$\bm{c}$", o + 0.8*unit(cdir), E);
shipout("simplexWalk");
