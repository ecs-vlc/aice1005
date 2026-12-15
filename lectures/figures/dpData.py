"""Data for dpFigures.asy (dynamic_programming.tex), computed here:
  * line breaking of the lecture's paragraph (paragraph.dat: the opening of
    Pride and Prejudice, Austen 1813, public domain) at width 27,
    greedily and by dynamic programming, with cost = sum over lines (all
    but the last) of the square of the spaces left at the end
  * one step of the Held-Karp dynamic programme for the TSP: from the best
    paths 0 -> {1..5} -> j for each j, the best path 0 -> {1..6} -> 6
    (checked by brute force)
Writes dp_data.asy.  Run with /opt/miniconda3/bin/python.
"""
import itertools
import math
import random

out = ["// written by dpData.py -- do not edit"]

# ---- line breaking ----------------------------------------------------------
text = open("paragraph.dat").read().split("\n")
words = []
for line in text:                     # the same words as lineBreak.asy
    words += line.split()
n = len(words)
L = 27
pos, p = [], 0
for w in words:
    p += len(w) + 1
    pos.append(p)


def spaces(j, i):        # spaces left on a line holding words j+1..i
    return L + 1 - (pos[i] - (pos[j] if j >= 0 else 0))


C, back = [math.inf] * n, [-2] * n
for i in range(n):
    for j in range(i - 1, -2, -1):
        s = spaces(j, i)
        if s < 0:
            break
        c = (C[j] if j >= 0 else 0) + s * s
        if c < C[i]:
            C[i], back[i] = c, j
best = min((C[j] if j >= 0 else 0, j) for j in range(n - 2, -2, -1)
           if spaces(j, n - 1) >= 0)
j, dp = best[1], []
while j >= 0:
    dp.append(j)
    j = back[j]
dp.reverse()
greedy, start = [], -1
for i in range(n):
    if spaces(start, i) < 0:
        greedy.append(i - 1)
        start = i - 1


def layout(br):
    lines, gaps, prev = [], [], -1
    for b in br + [n - 1]:
        lines.append(" ".join(words[prev + 1:b + 1]))
        gaps.append(spaces(prev, b) if b != n - 1 else -1)
        prev = b
    return lines, gaps


for name, br in (("greedy", greedy), ("dp", dp)):
    lines, gaps = layout(br)
    esc = [s.replace("\\", "\\\\").replace('"', '\\"') for s in lines]
    out.append(f"string[] {name}Lines = {{" + ", ".join(f'"{s}"' for s in esc) + "};")
    out.append(f"int[] {name}Gaps = {{" + ", ".join(map(str, gaps)) + "};")
    print(name, sum(g * g for g in gaps if g >= 0))
out.append(f"int lineWidth = {L};")

# ---- TSP: one Held-Karp step -------------------------------------------------
rng = random.Random(7)
cities = [(rng.uniform(0, 6), rng.uniform(0, 4)) for _ in range(7)]


def d(a, b):
    return math.dist(cities[a], cities[b])


S = range(1, 6)
bestPath = {}
for j in S:
    # the best path from 0 through all of 1..5, ending at j (brute force
    # here; the dynamic programme would build these from smaller sets)
    best_len, best_p = math.inf, None
    for perm in itertools.permutations([k for k in S if k != j]):
        path = (0,) + perm + (j,)
        length = sum(d(a, b) for a, b in zip(path, path[1:]))
        if length < best_len:
            best_len, best_p = length, path
    bestPath[j] = (best_len, best_p)
cand = {j: bestPath[j][0] + d(j, 6) for j in S}
jbest = min(cand, key=cand.get)
# check against brute force over all paths 0 -> {1..5} -> 6
brute = min(sum(d(a, b) for a, b in zip((0,) + perm + (6,), ((0,) + perm + (6,))[1:]))
            for perm in itertools.permutations(S))
assert abs(brute - cand[jbest]) < 1e-9
out.append("pair[] city = {" + ", ".join(f"({x:.3f}, {y:.3f})" for x, y in cities) + "};")
out.append("int[][] hkPath = {" + ", ".join(
    "{" + ", ".join(map(str, bestPath[j][1])) + "}" for j in S) + "};")
out.append("real[] hkLen = {" + ", ".join(f"{bestPath[j][0]:.2f}" for j in S) + "};")
out.append("real[] hkStep = {" + ", ".join(f"{d(j, 6):.2f}" for j in S) + "};")
out.append(f"int hkBest = {jbest - 1};")
print("best last step from", jbest, "total", round(cand[jbest], 2))

with open("dp_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
