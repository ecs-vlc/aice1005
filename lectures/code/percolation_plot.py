"""Plots the output of percolation.cc: probability of percolating against
the fraction of open sites, one curve per lattice size.

    ./percolation > percolation.dat
    python percolation_plot.py percolation.dat [out.pdf]
"""
import sys
import numpy as np
import matplotlib.pyplot as plt

data = np.loadtxt(sys.argv[1])
fig, ax = plt.subplots(figsize=(5, 3.2))
for L in np.unique(data[:, 0]):
    rows = data[data[:, 0] == L]
    ax.plot(rows[:, 1], rows[:, 2], label=f"L = {int(L)}")
ax.axvline(0.5927, color="grey", linestyle=":", label="$p_c = 0.5927$")
ax.set_xlabel("fraction of sites open")
ax.set_ylabel("probability of percolating")
ax.legend(fontsize=8)
fig.tight_layout()
if len(sys.argv) > 2:
    fig.savefig(sys.argv[2])
else:
    plt.show()
