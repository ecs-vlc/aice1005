// The 2-D wavelet slide of file_compression.tex: the photo, its 2-level
// Daub4 transform and the photo rebuilt from a fraction of the values.
// The images and numbers come from wavelet2d.py.
settings.tex = "pdflatex";
settings.outformat = "pdf";
include "castle_data.asy";

unitsize(1cm);
real w = 7, gap = 0.4;
string[] file = {"castle_grey.png", "castle_daub4.png", "castle_rebuilt.png"};
string[] caption = {"photo ($1024\times1024$)",
                    "two levels of Daub4",
                    "rebuilt from " + string(keepPercent) + "\% of the values"};
for (int k = 0; k < 3; ++k) {
  pair o = ((w + gap)*k, 0);
  label(graphic(file[k], "width=" + string(w) + "cm"), o, NE);
  label(caption[k], o + (w/2, 0), S);
}
