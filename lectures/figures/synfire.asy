// Synfire chain: one frame per time bucket, showing the neurons that
// fire in it.  The data come from code/synfire/synfire.cc
// (cd code/synfire && make figure).
// Every frame draws every neuron (on a white disc, so the edges of dots
// underneath don't show) and paints over the time label, so the printed
// handout, which overlays all the frames, shows the last one.
import myutil;
include "synfire_data.asy";

unitsize(1mm);
defaultpen(fontsize(9pt));

int side = ceil(sqrt(groupSize));     // neurons in a group are a side x side grid
real spacing = 1.6;                   // between neighbouring neurons
real halfWidth = (side - 1)*spacing/2;
real ringRadius = 30;

pen quiet = gray(0.75);
pen firing = red;

// Group g sits on a ring, clockwise from the top
pair groupCentre(int g) {
  return ringRadius*dir(90 - 360*g/numGroups);
}

pair neuronPosition(int neuron) {
  int g = neuron # groupSize;
  int j = neuron % groupSize;
  return groupCentre(g) + spacing*(j % side, -(j # side)) + (-halfWidth, halfWidth);
}

for (int b = 0; b < fired.length; ++b) {
  // The ring of connections, group g -> group g+1
  real gapAngle = 22;                 // keep the arrows clear of the groups
  for (int g = 0; g < numGroups; ++g) {
    real start = 90 - 360*g/numGroups - gapAngle;
    real finish = 90 - 360*(g + 1)/numGroups + gapAngle;
    draw(arc((0,0), ringRadius, start, finish, CW), gray(0.4), Arrow(5));
    // just outside the group's square, on the side away from the centre
    pair d = dir(90 - 360*g/numGroups);
    real toEdge = halfWidth/max(abs(d.x), abs(d.y)) + 1.5;
    label("group " + string(g), groupCentre(g) + toEdge*d, d);
  }

  bool[] firesNow = array(numGroups*groupSize, false);
  for (int neuron : fired[b])
    firesNow[neuron] = true;
  for (int neuron = 0; neuron < numGroups*groupSize; ++neuron) {
    fill(circle(neuronPosition(neuron), 0.75), white);
    fill(circle(neuronPosition(neuron), 0.6), firesNow[neuron] ? firing : quiet);
  }

  // Time label, on a white box that hides the label of earlier frames
  fill(box((-14, -4), (14, 4)), white);
  label(format("$t\in[%#.1f,", b*dt) + format("%#.1f)$", (b + 1)*dt), (0, 0));

  ship();
  erase();
}
