// The user of a class sees only its interface (declare_intentions.tex).
// Replaces the old xfig interface.fig.
include "userdiagram.asy";
diagram("Interface", "\begin{tabular}{c}public\\methods\end{tabular}",
        "Implementation", "\begin{tabular}{c}hidden\\details\end{tabular}");
