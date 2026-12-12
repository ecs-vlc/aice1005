// Building a maze with union-find (set_algorithms.tex, Mazes slide).
//   maze-0: the full lattice of numbered cells
//   maze-1: the first wall removed
//   maze-2: walls removed until the entrance and exit cells are joined
//           (their region shaded)
//   maze-3: every wall tried: all cells joined
// Walls are tried in an order shuffled by a fixed linear congruential
// generator, so the figure does not change when asy's rand() does.
import myutil;

unitsize(0.8cm);

int cols = 5, rows = 10, n = cols*rows;
pen shade = rgb(0.85, 0.92, 1), hl = red;

int[] s = array(n, -1);
int find(int x) {
  if (s[x] < 0)
    return x;
  return s[x] = find(s[x]);
}
bool unite(int x, int y) {
  int root1 = find(x), root2 = find(y);
  if (root1 == root2)
    return false;
  if (s[root2] < s[root1])
    s[root1] = root2;
  else {
    if (s[root1] == s[root2])
      --s[root1];
    s[root2] = root1;
  }
  return true;
}

int seed = 29;          // chosen so the entrance and exit join early
int nextRandom(int m) {                      // 0..m-1
  seed = (1103515245*seed + 12345) % 2147483648;
  return (seed # 65536) % m;
}

// cell i is in row i # cols (row 0 at the top) and column i % cols
pair corner(int i) { return (i % cols, rows - 1 - i # cols); }   // bottom left

struct Wall { int a, b; bool down; }
Wall[] walls;
for (int i = 0; i < n; ++i) {
  if (i % cols + 1 < cols) { Wall w; w.a = i; w.b = i + 1; walls.push(w); }
  if (i # cols + 1 < rows) { Wall w; w.a = i; w.b = i + cols; walls.push(w); }
}
for (int k = walls.length - 1; k > 0; --k) {   // Fisher-Yates shuffle
  int j = nextRandom(k + 1);
  Wall t = walls[k]; walls[k] = walls[j]; walls[j] = t;
}

path wallPath(Wall w) {
  pair c = corner(w.a);
  if (w.b == w.a + 1)
    return (c + (1, 0)) -- (c + (1, 1));     // right of a
  return c -- (c + (1, 0));                  // below a
}

void drawMaze(bool shadeStart = false, Wall[] fresh = new Wall[]) {
  fill(box((-0.6, -0.4), (cols + 0.6, rows + 0.4)), white);
  if (shadeStart)
    for (int i = 0; i < n; ++i)
      if (find(i) == find(0))
        fill(shift(corner(i))*unitsquare, shade);
  for (int i = 0; i < n; ++i)
    label(scale(0.8)*Label(string(i)), corner(i) + (0.5, 0.5), gray(0.35));
  for (Wall w: walls)
    if (!w.down)
      draw(wallPath(w), linewidth(1.2));
  for (Wall w: fresh)
    draw(wallPath(w), hl + dashed + linewidth(1.2));
  // outer boundary with an entrance at the top left and an exit at the
  // bottom right
  draw((0, rows - 1) -- (0, 0) -- (cols, 0), linewidth(1.2));
  draw((cols, 1) -- (cols, rows) -- (0, rows), linewidth(1.2));
  draw((-0.5, rows - 0.5) -- (0.3, rows - 0.5), hl, Arrow(5));
  draw((cols - 0.3, 0.5) -- (cols + 0.5, 0.5), hl, Arrow(5));
  ship();
  erase();
}

drawMaze();

int k = 0;
for (; k < walls.length; ++k)
  if (walls[k].down = unite(walls[k].a, walls[k].b))
    break;
drawMaze(fresh = new Wall[] {walls[k]});

for (++k; k < walls.length && find(0) != find(n - 1); ++k)
  walls[k].down = unite(walls[k].a, walls[k].b);
drawMaze(true);

for (; k < walls.length; ++k)
  walls[k].down = unite(walls[k].a, walls[k].b);
drawMaze();
