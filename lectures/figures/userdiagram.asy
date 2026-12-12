// Helper for interface.asy and adt.asy: a user talks to a middle layer,
// which talks to the hidden part behind it.
settings.outformat = "pdf";
unitsize(1cm);
defaultpen(fontsize(14pt));

void person(pair p) {   // stick figure standing at p
  draw(circle(p + (0, 2.6), 0.3));
  draw(p + (0, 2.3) -- p + (0, 1.2));
  draw(p + (-0.5, 1.9) -- p + (0, 2.1) -- p + (0.5, 1.9));
  draw(p + (-0.4, 0) -- p + (0, 1.2) -- p + (0.4, 0));
}

void diagram(string middle, string middleText, string hidden, string hiddenText) {
  person((0, 0));
  draw((0.9, 1.8) -- (2.4, 1.8), linewidth(1.2), Arrow(10));
  filldraw(box((2.6, 0), (5.6, 3.6)), paleyellow, linewidth(1.2));
  label("\textbf{" + middle + "}", (4.1, 2.8));
  label(middleText, (4.1, 1.2));
  draw((5.8, 1.8) -- (7.3, 1.8), linewidth(1.2), Arrow(10));
  filldraw(box((7.5, 0), (11.1, 3.6)), lightgray, gray + linewidth(1.2));
  label("\textbf{" + hidden + "}", (9.3, 2.8));
  label(hiddenText, (9.3, 1.2), gray);
}
