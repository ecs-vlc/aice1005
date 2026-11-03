settings.outformat="pdf";
size(400,0);

int N = 20;
int[] a = new int[20];
for(int i=0; i<N; ++i) {
  a[i] = floor(100.0*rand()/randMax);
}
a=sort(a);
void drawarray(int[] a)
{
  draw(box((-0.5,-0.5),(a.length-0.5,0.5)));
  for(int i=0; i<a.length; ++i) {
    label(string(a[i]), (i,0));
    draw((i+0.5,-0.5)--(i+0.5,0.5));
  }
}

int picno = 0;
void out() {
  draw(box((-1.6,-2.2),(a.length+0.6,2.5)), white);
  string fn = "binary-search"+string(picno);
  ++picno;
  shipout(fn);
}

drawarray(a);
out();

void binarysearch(int[] a, int x) {
  int low = 0;
  int high = a.length-1;
  erase();
  drawarray(a);
  label("\textsc{BinarySearch}($\mathbf{a}$, "+string(x)+")", (0,2), E);
  label(string(a[low]), (low,0), red);
  label(rotate(-90)*"low", (low,-0.6), S, red);
  label(string(a[high]), (high, 0), blue);
  label(rotate(-90)*"high", (high,-0.6), S, blue);
  out();
  while (low <= high) {
    int mid = floor((low+high)/2);
    erase();
    drawarray(a);
    label("\textsc{BinarySearch}($\mathbf{a}$, "+string(x)+")", (0,2), E);
    if (low!=high) {
      if (low==mid) {	
	label(string(a[low]), (low,0), olive);
	label(rotate(-90)*"low", (low-0.2,-0.6), S, red);
	label(string(a[high]), (high, 0), blue);
	label(rotate(-90)*"high", (high,-0.6), S, blue);
	label(rotate(-90)*"mid", (mid+0.2,-0.6), S, green);
      } else if (high==mid) {	
	label(string(a[low]), (low,0), red);
	label(rotate(-90)*"low", (low,-0.6), S, red);
	label(string(a[high]), (high, 0), cyan);
	label(rotate(-90)*"high", (high+0.2,-0.6), S, blue);
	label(rotate(-90)*"mid", (mid,-0.6), S, green);
      } else  {	
	label(string(a[low]), (low,0), red);
	label(rotate(-90)*"low", (low,-0.6), S, red);
	label(string(a[high]), (high, 0), blue);
	label(rotate(-90)*"high", (high,-0.6), S, blue);
	label(string(a[mid]), (mid,0), green);
	label(rotate(-90)*"mid", (mid,-0.6), S, green);
      }
    } else {
      label(string(a[low]), (low,0), brown);
      label(rotate(-90)*"low", (low-0.3,-0.6), S, red);
      label(rotate(-90)*"high", (high+0.3,-0.6), S, blue);
      label(rotate(-90)*"mid", (mid,-0.6), S, green);
    }
    out();
    if (a[mid]<x)
      low = mid + 1;
    else if (a[mid]>x)
      high = mid -1;
    else {
      label("found", (0.5*a.length, 2));
      out();
      return;
    }
    erase();
    label("\textsc{BinarySearch}($\mathbf{a}$, "+string(x)+")", (0,2), E);
    drawarray(a);
    if (low!=high) {
      if (low<a.length)
	label(string(a[low]), (low,0), red);
      label(rotate(-90)*"low", (low,-0.6), S, red);
      if (high>=0)
	label(string(a[high]), (high, 0), blue);
      label(rotate(-90)*"high", (high,-0.6), S, blue);
    } else {
      label(string(a[low]), (low,0), purple);
      label(rotate(-90)*"low", (low-0.2,-0.6), S, red);
      label(rotate(-90)*"high", (high+0.2,-0.6), S, blue);
    }
    out();
  }
  label("not found", (0.5*a.length, 2));
  out();
}

binarysearch(a, 27);
binarysearch(a, 20);
binarysearch(a, 84);
binarysearch(a, 99);
