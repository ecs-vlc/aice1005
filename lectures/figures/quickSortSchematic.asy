settings.outformat="pdf";
size(400,0);
srand(2);




void drawArray(int[] a, int low, int high, int depth) {
  draw(box((low,-2*depth), (high+1,1-2*depth)));
  for (int i=low; i<=high; ++i) {
    label(string(a[i]), (i+0.5, -2*depth+0.5));
    draw((i,-2*depth)--(i,1-2*depth));
  }
}



int findPivot(int[] a, int low, int high, int depth) {
  int mid = floor((low+high)/2);
  int idx;
  if (a[low]<a[mid]) {
    if (a[high]<a[low]) {
      idx = low;
    } else {
      if (a[high]<a[mid])
	idx = high;
      else
	idx = mid;
    }
  } else {
    if (a[high]>a[low]) {
      idx = low;
    } else {
      if (a[high]>a[mid])
	idx = high;
      else
	idx = mid;
    }
  }
  label("\textbf{"+string(a[idx])+"}", (idx+0.5, 0.5-2*depth), blue);
  return a[idx];
}

int partition(int[] a, int low, int high, int pivot) {
  int i = low;
  int j = high;
  while (true) {
    while (a[i]<pivot && i<j)
      ++i;
    while (a[j]>=pivot && i<j)
      --j;
    if (i>=j)
      break;
    int swap = a[i];
    a[i] = a[j];
    a[j] = swap;
  }
  int i;
  for(i=j; i<=high; ++i) {
    if (a[i]==pivot)
      break;
  }
  if (i>j) {
    a[i] = a[j];
    a[j] = pivot;
  }
  return j;
}

void insertionSort(int[] a, int low, int high, int depth) {
  for (int i=low+1; i<=high; ++i) {
    int v = a[i];
    int j = i-1;
    while(j>=low && a[j]>v) {
      a[j+1] = a[j];
      --j;
    }
    a[j+1] = v;
  }
  drawArray(a, low, high, depth);
}

void qsort(int[] a, int low, int high, int depth) {
  drawArray(a, low, high, depth);
  if (high-low>3) {
    int pivot = findPivot(a, low, high, depth);
    int index = partition(a, low, high, pivot);
    label("\textbf{"+string(pivot)+"}", (index+0.5, 0.5-2*depth-2), green);
    draw((0.5*(low+index), -2*depth)--(0.5*(low+index), -2*depth-1), Arrow);
    label("QS", (0.5*(low+index), -2*depth-0.5), E);
    draw((0.5*(index+high+2), -2*depth)--(0.5*(index+high+2), -2*depth-1), Arrow);
    label("QS", (0.5*(high+index+2), -2*depth-0.5), E);
    qsort(a, low, index-1, depth+1);
    qsort(a, index+1, high, depth+1);
  } else {
    draw((0.5*(low+high+1), -2*depth)--(0.5*(low+high+1), -2*depth-1), Arrow);
    label("IS", (0.5*(high+low+1), -2*depth-0.5), E);
    insertionSort(a, low, high, depth+1);
  }
}

int a[] = new int[20];
for (int i=0; i<a.length; ++i) {
  a[i] = floor(100*(rand()/randMax));
}

qsort(a, 0, a.length-1, 0);
