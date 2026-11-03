size(100,0);
import myutil;
usepackage('skak');

int n = 6;

void board() {
  for(int i=0; i<=n; ++i) {
    draw((i,0)--(i,-n));
    draw((0,-i)--(n,-i));
  }
}

void queens(int row, int[] q) {
  erase();
  board();
  for (int i=0; i<row+1; ++i) {
    label("\symqueen", (q[i]+0.5, -i-0.5));
  }
  ship();
}

int[] sol = new int[n];

bool next(int row, int[] sol) {
  if (row==n)
    return true;;
  for (int col=0; col<n; ++col) {
    bool ok = true;
    for(int i=0; i<row; ++i) {
      if (sol[i] == col || sol[i]-row+i == col || sol[i]+row-i==col) {
	ok = false;
	break;
      }
    }
    if (ok) {
      sol[row] = col;
      queens(row, sol);
      if (next(row+1, sol))
	return true;
    }
  }
  return false;
}

next(0, sol);
  
