"""The simplex method, step by step, on the chairs-and-tables problem of the
linear programming notes, for the animation in simplex.tex:
    maximise 30 x1 + 50 x2
    subject to 2 x1 + 4 x2 + x3 = 40   (wood; x3 = unused wood)
               3 x1 + 2 x2 + x4 = 36   (hours; x4 = unused hours)
Each step is a "dictionary": the basic variables and f written in terms of
the non-basic variables, which are zero at the current vertex.  Exact
fractions throughout.  Also the maximum flow of the haggis network (with a
minimum cut), for the maximum flow example.  Writes simplex_data.asy.
Run with /opt/miniconda3/bin/python.
"""
from fractions import Fraction as F
import networkx as nx

out = ["// written by simplexData.py -- do not edit"]


def tex(q):
    q = F(q)
    if q.denominator == 1:
        return str(abs(q.numerator))
    return r"\tfrac{%d}{%d}" % (abs(q.numerator), q.denominator)


def expr(const, coeffs, enter=None):
    """const + sum coeffs[v] v as LaTeX, the entering variable in blue."""
    s = tex(const) if const >= 0 else "-" + tex(const)
    for v, a in sorted(coeffs.items()):
        if a == 0:
            continue
        term = ("" if abs(a) == 1 else tex(a)) + "x_%d" % v
        if v == enter:
            term = r"{\color{blue}" + term + "}"
        s += (" + " if a > 0 else " - ") + term
    return s


# dictionary: basic variable -> (constant, {nonbasic: coefficient})
dic = {3: (F(40), {1: F(-2), 2: F(-4)}), 4: (F(36), {1: F(-3), 2: F(-2)})}
obj = (F(0), {1: F(30), 2: F(50)})
frames = []          # (dictionary lines, notes, x1, x2, arrow target or None, colour of notes)


def point():
    vals = {v: dic[v][0] for v in dic}
    return vals.get(1, F(0)), vals.get(2, F(0))


def lines(enter=None, leave=None):
    ls = [r"f = " + expr(obj[0], obj[1], enter)]
    for b in sorted(dic):
        name = "x_%d" % b
        if b == leave:
            name = r"{\color{red}" + name + "}"
        ls.append(name + " = " + expr(dic[b][0], dic[b][1], enter))
    return ls


def nonbasic():
    return sorted(obj[1])


path = [point()]
while True:
    x1, x2 = point()
    zero = ", ".join("x_%d" % v for v in nonbasic())
    frames.append((lines(), ["$%s = 0$:\\ vertex $(%s, %s)$, $f = %s$" %
                             (zero, tex(x1), tex(x2), tex(obj[0]))], x1, x2, None))
    pos = [v for v in nonbasic() if obj[1][v] > 0]
    if not pos:
        frames.append((lines(), ["no positive coefficient in $f$:",
                                 "increasing any $x_j$ from 0 lowers $f$,",
                                 r"so $f = %s$ is optimal" % tex(obj[0])], x1, x2, None))
        break
    e = max(pos, key=lambda v: (obj[1][v], -v))          # Dantzig's rule
    # ratio test: how far can x_e rise before a basic variable reaches 0?
    limits = {b: dic[b][0] / -dic[b][1][e] for b in dic if dic[b][1].get(e, 0) < 0}
    assert limits, "unbounded"
    leave = min(limits, key=lambda b: (limits[b], b))
    frames.append((lines(enter=e), ["$f$ rises by $%s$ for each unit of $x_%d$:" % (tex(obj[1][e]), e),
                                    "increase $x_%d$ from 0" % e], x1, x2, e))
    notes = ["$x_%d \\geq 0$ while $x_%d \\leq %s$" % (b, e, tex(limits[b])) for b in sorted(limits)]
    notes.append(r"{\color{red}$x_%d$ reaches 0 first}: it leaves" % leave)
    frames.append((lines(enter=e, leave=leave), notes, x1, x2, e))
    # pivot: solve the leaving row for x_e and substitute everywhere
    c0, co = dic.pop(leave)
    a = co[e]
    new = (-c0 / a, {v: -w / a for v, w in co.items() if v != e})
    new[1][leave] = F(1) / a
    for b in list(dic):
        k, cs = dic[b]
        t = cs.pop(e, F(0))
        dic[b] = (k + t * new[0], {v: cs.get(v, 0) + t * new[1].get(v, 0) for v in set(cs) | set(new[1])})
    t = obj[1].pop(e)
    obj = (obj[0] + t * new[0], {v: obj[1].get(v, 0) + t * new[1].get(v, 0) for v in set(obj[1]) | set(new[1])})
    dic[e] = new
    path.append(point())

print("path:", [(str(a), str(b)) for a, b in path], "optimum", obj[0])
assert path[-1] == (8, 6) and obj[0] == 540

def asyStr(s):
    # Asymptote's double-quoted strings take backslashes literally
    assert '"' not in s
    return '"' + s + '"'


out.append("pair[] spath = {" + ", ".join(f"({float(a)}, {float(b)})" for a, b in path) + "};")
out.append(f"int sFrames = {len(frames)};")
out.append("string[][] sLines = {" + ", ".join("{" + ", ".join(asyStr(l) for l in fr[0]) + "}" for fr in frames) + "};")
out.append("string[][] sNotes = {" + ", ".join("{" + ", ".join(asyStr(l) for l in fr[1]) + "}" for fr in frames) + "};")
out.append("pair[] sAt = {" + ", ".join(f"({float(fr[2])}, {float(fr[3])})" for fr in frames) + "};")
out.append("int[] sEnter = {" + ", ".join(str(fr[4] or 0) for fr in frames) + "};")
# which vertex of the path each frame is at
out.append("int[] sStep = {" + ", ".join(str(path.index((fr[2], fr[3]))) for fr in frames) + "};")

# ---- maximum flow from S (Edinburgh) to T (Southampton) -------------------------
cap = {("S", "A"): 6, ("S", "B"): 3, ("A", "D"): 4, ("A", "C"): 3,
       ("B", "C"): 2, ("B", "T"): 4, ("C", "T"): 2, ("D", "T"): 3}
G = nx.DiGraph()
for (u, v), c in cap.items():
    G.add_edge(u, v, capacity=c)
value, flow = nx.maximum_flow(G, "S", "T")
cut, (Sside, Tside) = nx.minimum_cut(G, "S", "T")
assert cut == value
print("max flow", value, "min cut", sorted(Sside), "|", sorted(Tside))
out.append(f"int mfValue = {value};")
out.append("string[] mfFrom = {" + ", ".join(f'"{u}"' for u, v in cap) + "};")
out.append("string[] mfTo = {" + ", ".join(f'"{v}"' for u, v in cap) + "};")
out.append("int[] mfCap = {" + ", ".join(str(c) for c in cap.values()) + "};")
out.append("int[] mfFlow = {" + ", ".join(str(flow[u][v]) for u, v in cap) + "};")
out.append("bool[] mfCut = {" + ", ".join("true" if u in Sside and v in Tside else "false" for u, v in cap) + "};")

with open("simplex_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
