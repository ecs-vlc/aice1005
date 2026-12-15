"""Monte Carlo tree search on a small made-up two-player game, for the MCTS
animation in search.tex.  Writes mcts_data.asy for mcts.asy.

The game: players A and B alternate; A moves first with 3 choices, then
every position has 2 choices, and the game ends after 3 moves.  Each end
position has a hidden probability that A wins; a "random game" (rollout)
from any position plays random moves to the end and then draws the
winner with that probability.

Each node stores w/n: n visits, w wins for the player who made the move
into it.  Selection picks the child with the largest upper confidence
bound  w/n + c sqrt(ln N / n)  (UCB1, c = sqrt 2), where N counts the
parent's visits.  After WARM silent iterations the next SHOW iterations
are recorded phase by phase.  Fixed seeds make it reproducible; these
seeds were chosen so that the shown iterations include one where the
exploration bonus picks a move with the lower mean.
"""
import math
import random

WARM, SHOW, C = 6, 3, math.sqrt(2)
rng = random.Random(1)
leafP = {}                       # hidden P(A wins) at each end position


def branching(depth):
    return 3 if depth == 0 else 2


def pA(path):                    # path = tuple of move indices, length 3
    if path not in leafP:
        leafP[path] = rng.choice([0.2, 0.35, 0.5, 0.65, 0.8])
    return leafP[path]


class Node:
    def __init__(self, path, parent):
        self.path, self.parent = path, parent
        self.children, self.w, self.n = [], 0, 0
        self.mover = None if not path else ("A" if len(path) % 2 == 1 else "B")

    def terminal(self):
        return len(self.path) == 3

    def fully_expanded(self):
        return len(self.children) == branching(len(self.path))

    def ucb(self):
        return self.w / self.n + C * math.sqrt(math.log(self.parent.n) / self.n)


root = Node((), None)
nodes = [root]
play = random.Random(3)          # randomness of the rollouts


def iteration(record=None):
    # select
    node, path = root, [root]
    while not node.terminal() and node.fully_expanded():
        node = max(node.children, key=lambda c: c.ucb())
        path.append(node)
    if record is not None:
        record.append(("select", [nodes.index(x) for x in path], None, None))
    # expand
    if not node.terminal():
        child = Node(node.path + (len(node.children),), node)
        node.children.append(child)
        nodes.append(child)
        node = child
        path.append(child)
        if record is not None:
            record.append(("expand", [nodes.index(x) for x in path], nodes.index(child), None))
    # simulate
    p = list(node.path)
    while len(p) < 3:
        p.append(play.randrange(branching(len(p))))
    winner = "A" if play.random() < pA(tuple(p)) else "B"
    if record is not None:
        record.append(("simulate", [nodes.index(x) for x in path], nodes.index(node), winner))
    # back-propagate
    for x in path:
        x.n += 1
        if x.mover == winner:
            x.w += 1
    if record is not None:
        record.append(("backprop", [nodes.index(x) for x in path], nodes.index(node), winner))


def snapshot():
    return [(x.w, x.n) for x in nodes]


for _ in range(WARM):
    iteration()
frames = [("start", [], None, None, snapshot(), len(nodes))]
for _ in range(SHOW):
    rec = []
    before = snapshot()
    iteration(rec)
    after = snapshot()
    for phase, path, new, win in rec:
        stats = after if phase == "backprop" else before + [(0, 0)] * (len(nodes) - len(before))
        count = len(nodes) if phase != "select" else len(before)
        frames.append((phase, path, new, win, stats, count))

# layout: leaves left to right in the final tree, parents centred
x = {}
nextx = [0.0]


def place(nd):
    if not nd.children:
        x[nd] = nextx[0]
        nextx[0] += 1.6
    else:
        for c in nd.children:
            place(c)
        x[nd] = (x[nd.children[0]] + x[nd.children[-1]]) / 2


place(root)
out = ["// written by mctsData.py -- do not edit"]
out.append("pair[] mPos = {" + ", ".join(
    f"({x[nd]:.2f}, {-len(nd.path)*1.9:.2f})" for nd in nodes) + "};")
out.append("int[] mParent = {" + ", ".join(
    str(nodes.index(nd.parent)) if nd.parent else "-1" for nd in nodes) + "};")
out.append("string[] mMover = {" + ", ".join(
    '"' + (nd.mover or "") + '"' for nd in nodes) + "};")
out.append("string[] fPhase = {" + ", ".join(f'"{f[0]}"' for f in frames) + "};")
out.append("int[][] fPath = {" + ", ".join(
    "{" + ", ".join(map(str, f[1])) + "}" for f in frames) + "};")
out.append("int[] fNew = {" + ", ".join(str(f[2] if f[2] is not None else -1) for f in frames) + "};")
out.append("string[] fWinner = {" + ", ".join(f'"{f[3] or ""}"' for f in frames) + "};")
out.append("int[][] fW = {" + ", ".join(
    "{" + ", ".join(str(s[0]) for s in f[4]) + "}" for f in frames) + "};")
out.append("int[][] fN = {" + ", ".join(
    "{" + ", ".join(str(s[1]) for s in f[4]) + "}" for f in frames) + "};")
out.append("int[] fCount = {" + ", ".join(str(f[5]) for f in frames) + "};")
with open("mcts_data.asy", "w") as fh:
    fh.write("\n".join(out) + "\n")
for f in frames:
    print(f[0], f[1], f[2], f[3], f[5], [s for s in f[4][:f[5]]])
