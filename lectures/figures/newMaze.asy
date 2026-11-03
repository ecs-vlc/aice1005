settings.outformat="pdf";
size(300,0);

struct DisjointSet {
  int[] s;
  static DisjointSet DisjointSet(int n) {
    DisjointSet ds = new DisjointSet;
    ds.s = array(n, -1);
    return ds;
  }
  int find(int x) {
    if (s[x]<0)
      return x;
    else
      return s[x] = find(s[x]);
  }
  void union(int i, int j) {
    int root1 = find(i);
    int root2 = find(j);
    if (s[root2] < s[root1])
      s[root1] = root2;
    else {
      if (s[root1] == s[root2])
	  --s[root1];
      s[root2] = root1;
    }
  }
};

from DisjointSet unravel DisjointSet;


void drawMaze(int rows, int cols) {
  bool[][] rightWall = new bool[rows][cols];
  bool[][] roof = new bool[rows][cols];
  for(int i=0; i<rows; ++i) {
    for(int j=0; j<cols; ++j) {
      rightWall[i][j] = true;
      roof[i][j] = true;
    }
  }
  roof[0][cols-1] = false;
  DisjointSet ds = DisjointSet(rows*cols);

  int cnt = rows*cols;

  real d = 0.05;

  while (cnt>1) {
    int r = floor((rows*cols-1)*(rand()/randMax));
    int i = floor(r/cols);
    int j = r - i*cols;
    //    write(i,j);
    bool wall = (rand()/randMax > 0.5);
    // write(cnt);
    if (i!=rows-1 && (j==cols-1 || rand()>0.5*randMax)) {
      if (ds.find(j+i*cols) != ds.find(j+(i+1)*cols)) {
	--cnt;
	ds.union(j+i*cols, j+(i+1)*cols);
	rightWall[i][j] = false;
      }
    } else {
      if (ds.find(j+i*cols) != ds.find(j+1+i*cols)) {
	--cnt;
	ds.union(j+i*cols, j+1+i*cols);
	roof[i][j] = false;
      }
    }
  }
  for(int i=0; i<rows; ++i) {
    for(int j=0; j<cols; ++j) {
      if (rightWall[i][j])
	draw((j,i+1)--(j+1,i+1));
      if (roof[i][j])
	draw((j+1,i)--(j+1,i+1));
    }
  }
  draw((0,rows-1)--(0,0)--(cols,0));
}

drawMaze(30,50);

shipout("newMaze");
erase();

size(300,0);
drawMaze(50,30);
shipout("newMaze1");

