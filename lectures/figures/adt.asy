// An abstract data type stands between the user and the data structure
// that implements it (declare_intentions.tex).  Replaces the old xfig adt.fig.
include "userdiagram.asy";
diagram("ADT", "\begin{tabular}{c}e.g. stack:\\push, top,\\pop, empty\end{tabular}",
        "\begin{tabular}{c}Data structure\\and algorithm\end{tabular}",
        "\begin{tabular}{c}e.g. array\\or linked list\end{tabular}");
