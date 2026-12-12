// A pointing hand (a printer's fist, or manicule) for the title and outline
// of links.tex: "Point to where you are going".  Replaces an icon taken
// from the web.
settings.outformat = "pdf";
unitsize(1cm);

pen outline = black + linewidth(1.4) + roundjoin;
pen skin = white;

// a capsule (rectangle with round ends) from a to b, of height h
path capsule(pair a, pair b, real h) {
  real r = h/2;
  pair d = unit(b - a), n = (-d.y, d.x);
  return (a + r*n) -- (b + r*n){d} .. (b + r*d) .. {-d}(b - r*n)
         -- (a - r*n){-d} .. (a - r*d) .. {d}cycle;
}

void part(path g) { filldraw(g, skin, outline); }

// back of the hand
part((6.0, 1.0) -- (4.0, 1.0){left} .. (3.3, 0.4) .. {down}(3.4, -0.6)
     .. {right}(4.3, -1.25) -- (6.0, -1.25) -- cycle);
// curled fingers, the lowest drawn first so each overlaps the one below
real[] fy = {-1.0, -0.58, -0.16};
real[] fx = {3.05, 2.8, 2.6};
for (int i = 0; i < 3; ++i)
  part(capsule((fx[i], fy[i]), (4.6, fy[i]), 0.44));
// thumb, lying across the curled fingers
part(capsule((2.75, 0.14), (4.9, 0.34), 0.46));
// index finger, with its nail and knuckle creases
part(capsule((0.25, 0.68), (4.2, 0.68), 0.48));
draw((0.42, 0.88) .. (0.62, 0.73) .. (0.58, 0.5), linewidth(0.9));
draw((1.9, 0.92) .. (1.95, 0.68) .. (1.9, 0.44), linewidth(0.7));
draw((1.75, 0.92) .. (1.8, 0.68) .. (1.75, 0.44), linewidth(0.7));
// cuff and sleeve
filldraw(box((5.9, -1.45), (6.45, 1.2)), white, outline);
filldraw(box((6.45, -1.6), (7.6, 1.35)), black, outline);
