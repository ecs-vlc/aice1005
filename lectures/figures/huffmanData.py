"""Data for huffmanFigures.asy (file_compression.tex), replacing the xfig
figures huffman.fig and huffman-construct.fig:
  * huffmanDecode: a fixed prefix code for a..g and the decoding of "bagged"
  * huffmanBuild:  Huffman's algorithm on "aaaeedwqqadewwaaddreaad"
Writes huffman_data.asy.  Run with /opt/miniconda3/bin/python.
"""
import heapq
from collections import Counter

out = ["// written by huffmanData.py -- do not edit"]


class Node:
    def __init__(self, label="", weight=0, left=None, right=None):
        self.label, self.weight, self.left, self.right = label, weight, left, right


def codes(t, prefix="", table=None):
    table = {} if table is None else table
    if t.left is None:
        table[t.label] = prefix
    else:
        codes(t.left, prefix + "0", table)
        codes(t.right, prefix + "1", table)
    return table


def decode(t, bits):
    res, node = [], t
    for b in bits:
        node = node.left if b == "0" else node.right
        if node.left is None:
            res.append(node.label)
            node = t
    assert node is t
    return "".join(res)


def is_prefix_code(table):
    cs = list(table.values())
    return not any(a != b and b.startswith(a) for a in cs for b in cs)


def layout(t):
    """Leaves at x = 0, 1, 2, ... in order; a parent above the middle of
    its children.  Returns the nodes in a fixed order (pre-order) with
    parent index, the bit on the edge from the parent, x and depth."""
    nodes, nextx = [], [0]

    def walk(nd, parent, bit, depth):
        k = len(nodes)
        nodes.append([nd, parent, bit, 0.0, depth])
        if nd.left is None:
            nodes[k][3] = nextx[0]
            nextx[0] += 1
        else:
            a = walk(nd.left, k, 0, depth + 1)
            b = walk(nd.right, k, 1, depth + 1)
            nodes[k][3] = (nodes[a][3] + nodes[b][3]) / 2
        return k
    walk(t, -1, -1, 0)
    return nodes


def emit(prefix, nodes, extra=None):
    out.append(f"int[] {prefix}Parent = {{" + ", ".join(str(n[1]) for n in nodes) + "};")
    out.append(f"int[] {prefix}Bit = {{" + ", ".join(str(n[2]) for n in nodes) + "};")
    out.append(f"real[] {prefix}X = {{" + ", ".join(f"{n[3]:.2f}" for n in nodes) + "};")
    out.append(f"int[] {prefix}Depth = {{" + ", ".join(str(n[4]) for n in nodes) + "};")
    out.append(f"string[] {prefix}Label = {{" + ", ".join(
        f'"{n[0].label if n[0].left is None else ""}"' for n in nodes) + "};")


# ---- decoding: a fixed code for a..g ----------------------------------------
L = {s: Node(s) for s in "abcdefg"}
dec = Node(left=Node(left=L["a"], right=L["b"]),
           right=Node(left=L["c"],
                      right=Node(left=Node(left=L["d"], right=L["e"]),
                                 right=Node(left=L["f"], right=L["g"]))))
dcode = codes(dec)
assert is_prefix_code(dcode)
word = "bagged"
bits = "".join(dcode[ch] for ch in word)
assert decode(dec, bits) == word
nodes = layout(dec)
emit("dec", nodes)
out.append("string[] decSym = {" + ", ".join(f'"{s}"' for s in sorted(dcode)) + "};")
out.append("string[] decCode = {" + ", ".join(f'"{dcode[s]}"' for s in sorted(dcode)) + "};")
out.append(f'string decWord = "{word}";')
out.append("string[] decPieces = {" + ", ".join(f'"{dcode[ch]}"' for ch in word) + "};")
# the nodes on the path to each letter of the word, for highlighting
index = {id(n[0]): k for k, n in enumerate(nodes)}
leaf = {n[0].label: k for k, n in enumerate(nodes) if n[0].left is None}
paths = []
for ch in word:
    k, p = leaf[ch], []
    while k != -1:
        p.append(k)
        k = nodes[k][1]
    paths.append(p)
out.append("int[][] decPath = {" + ", ".join("{" + ", ".join(map(str, p)) + "}" for p in paths) + "};")
print("decode:", word, "->", bits, f"({len(bits)} bits)")

# ---- building: Huffman's algorithm ------------------------------------------
text = "aaaeedwqqadewwaaddreaad"
count = Counter(text)
heap, order = [], 0
for s, c in sorted(count.items()):
    heapq.heappush(heap, (c, order, Node(s, c)))
    order += 1
merges = []                       # (left, right) in the order they are joined
while len(heap) > 1:
    c1, _, a = heapq.heappop(heap)
    c2, _, b = heapq.heappop(heap)
    nd = Node("", c1 + c2, a, b)
    merges.append(nd)
    heapq.heappush(heap, (c1 + c2, order, nd))
    order += 1
root = heap[0][2]
bcode = codes(root)
assert is_prefix_code(bcode)
enc = "".join(bcode[ch] for ch in text)
assert decode(root, enc) == text
fixed = len(text) * 3                       # 6 symbols need 3 bits each
nodes = layout(root)
emit("bld", nodes)
step = {id(m): k + 1 for k, m in enumerate(merges)}
out.append("int[] bldStep = {" + ", ".join(str(step.get(id(n[0]), 0)) for n in nodes) + "};")
out.append("int[] bldWeight = {" + ", ".join(str(n[0].weight) for n in nodes) + "};")
out.append(f'string bldText = "{text}";')
out.append(f'string bldBits = "{enc}";')
out.append(f"int bldFixed = {fixed};")
syms = sorted(bcode, key=lambda s: (len(bcode[s]), bcode[s]))
out.append("string[] bldSym = {" + ", ".join(f'"{s}"' for s in syms) + "};")
out.append("string[] bldCode = {" + ", ".join(f'"{bcode[s]}"' for s in syms) + "};")
print("build:", dict(count), bcode, len(enc), "bits against", fixed)

with open("huffman_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
