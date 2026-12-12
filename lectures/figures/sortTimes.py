#!/usr/bin/env python
"""Compile and run sortTimes.cc and write sortTimes_data.asy for sortTimes.asy.

    python sortTimes.py && asy sortTimes.asy

Times depend on the machine; MACHINE below is printed on the figure.
"""

import os
import subprocess
import tempfile

MACHINE = "Apple M4 laptop, 2026"

with tempfile.TemporaryDirectory() as tmp:   # keep the binary out of figures/
    exe = os.path.join(tmp, "sortTimes")
    subprocess.run(["g++", "-std=c++17", "-O2", "sortTimes.cc", "-o", exe], check=True)
    out = subprocess.run([exe], capture_output=True, text=True, check=True).stdout

rows = [line.split() for line in out.strip().splitlines()]
n = [int(r[0]) for r in rows]
cols = {"insertion": 1, "shell": 2, "quick": 3}

with open("sortTimes_data.asy", "w") as f:
    f.write("// written by sortTimes.py -- do not edit\n")
    f.write(f'string machine = "{MACHINE}";\n')
    for name, c in cols.items():
        pts = [(n[i], float(r[c])) for i, r in enumerate(rows) if float(r[c]) > 0]
        f.write(f"real[] {name}N = {{{', '.join(str(x) for x, _ in pts)}}};\n")
        f.write(f"real[] {name}T = {{{', '.join(f'{t:.6g}' for _, t in pts)}}};\n")
print(out)
