"""Graph-colouring figures for optimisation.tex, from the MetaPost files
that an old C++ GA program wrote (ColourConflicts.mp, GraphMutation.mp,
Crossover.mp, GalinierHao.mp).  The program no longer builds, so this
reads its graphs and colourings back, recomputes every colour conflict and
cost (and checks them against the old drawings), and writes gc_data.asy:
calls to the drawing functions in gc.asy.  Run with /opt/miniconda3/bin/python.
"""
import re

STEMS = ["ColourConflicts", "GraphMutation", "Crossover", "GalinierHao"]
num = r"(-?[\d.]+)"
out = ["// written by gcData.py -- do not edit"]
problems = 0

for stem in STEMS:
    src = open(f"{stem}.mp").read()
    pos = {int(k): (float(x), float(y)) for k, x, y in
           re.findall(r"centre\[(\d+)\]:=\(" + num + "," + num + r"\)\*u;", src)}
    edges = [(int(a), int(b)) for a, b in re.findall(r"edge\[\d+\]:=\((\d+),(\d+)\);", src)]
    corners = [(float(x), float(y)) for x, y in re.findall(
        r"\(" + num + r"u," + num + r"u\)", re.search(r"frame:=(.*?)cycle", src).group(1))]
    lo = (min(c[0] for c in corners), min(c[1] for c in corners))
    hi = (max(c[0] for c in corners), max(c[1] for c in corners))
    out.append(f'beginGraph({len(pos)}, new pair[] {{' + ", ".join(
        f"({pos[k][0]:.3f}, {pos[k][1]:.3f})" for k in range(len(pos))) + "}, new int[][] {" +
        ", ".join(f"{{{a}, {b}}}" for a, b in edges) + "});")
    figs = re.findall(r"beginfig\((\d+)\)(.*?)endfig;", src, re.S)
    # the old frames are overlays: colours, conflicts and labels carry over
    state, shown, costShown, allShifts = {}, {}, {}, []
    for fno, body in figs:
        # graph copies drawn in this figure, by shift (in mm)
        shifts = re.findall(r"draw node\[i\] shifted \(" + num + "u?," + num + r"u?\)", body)
        shifts = [(float(a), float(b)) for a, b in shifts]
        if not shifts and not allShifts:
            shifts = [(0.0, 0.0)]
        for s in shifts:
            if s not in allShifts:
                allShifts.append(s)
        shifts = allShifts
        colour = state
        for k, a, b, c in re.findall(r"fill node\[(\d+)\](?: shifted \(" + num + "u," + num + r"u\))? withcolor (\w+);", body):
            s = (float(a), float(b)) if a else (0.0, 0.0)
            colour.setdefault(s, {})[int(k)] = c
        drawn = {}
        for a, b, x, y in re.findall(r"draw edgepath\(\((\d+),(\d+)\)\)(?: shifted \(" + num + "u," + num + r"u\))?\s+withpen", body):
            s = (float(x), float(y)) if x else (0.0, 0.0)
            drawn.setdefault(s, set()).add(frozenset((int(a), int(b))))
            shown[s] = True
        labels = [(int(c), float(x), float(y)) for c, x, y in
                  re.findall(r'label\("cost=(\d+)".*?\(' + num + "u," + num + r"u\)\);", body)]
        crosses = [(int(k), float(x), float(y)) for k, x, y in re.findall(r"cross\((\d+),(\d+),(\d+)\);", body)]
        circles = [int(k) for k in re.findall(r"draw fullcircle scaled \d+u shifted centre\[(\d+)\]", body)]

        out.append(f'beginFrame("{stem}", ({lo[0]}, {lo[1]}), ({hi[0]}, {hi[1]}));')
        for s in shifts:
            col = colour.get(s, {})
            code = "".join(col.get(k, "white")[0] if col.get(k) != "white" else "w"
                           for k in range(len(pos)))
            if not col:
                code = "-" * len(pos)          # an uncoloured graph
            bad = {frozenset(e) for e in edges
                   if col.get(e[0], "white") != "white" and col.get(e[0]) == col.get(e[1])}
            if s in drawn and bad != drawn[s]:
                problems += 1
                print(f"{stem} fig {fno} at {s}: drawn conflicts differ from the colouring")
            # the old cost label under this copy, if any
            old = [c for c, x, y in labels if s[1] - 20 <= y <= s[1] and
                   min(allShifts, key=lambda t: abs(t[0] + 55 - x) + abs(t[1] - y)) == s]
            if old and old[0] != len(bad):
                problems += 1
                print(f"{stem} fig {fno} at {s}: label says {old[0]}, colouring gives {len(bad)}")
            if old:
                costShown[s] = True
            out.append(f'graphCopy(({s[0]}, {s[1]}), "{code}", '
                       f'{"true" if shown.get(s) else "false"}, {"true" if costShown.get(s) else "false"});')
        for k, x, y in crosses:
            out.append(f"crossNode({k}, ({x}, {y}));")
        for k in circles:
            out.append(f"circleNode({k});")
        out.append("endFrame();")
    print(f"{stem}: {len(pos)} nodes, {len(edges)} edges, {len(figs)} frames")

print("problems:", problems)
with open("gc_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
