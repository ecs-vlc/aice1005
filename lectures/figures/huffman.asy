settings.outformat="pdf";
size(550,0);


struct Freq {
  string letter;
  real frequency;
  static Freq Freq(string l, real f) {
    Freq fr=new Freq;
    fr.letter = l;
    fr.frequency = f;
    return fr;
  }
}

from Freq unravel Freq;

Freq[] frequencies;


frequencies.push(Freq('a', 8.167));
frequencies.push(Freq('b', 1.492));
frequencies.push(Freq('c', 2.782));
frequencies.push(Freq('d', 4.253));
frequencies.push(Freq('e', 12.702));
frequencies.push(Freq('f', 2.228));
frequencies.push(Freq('g', 2.015));
frequencies.push(Freq('h', 6.094));
frequencies.push(Freq('i', 6.966));
frequencies.push(Freq('j', 0.153));
frequencies.push(Freq('k', 0.772));
frequencies.push(Freq('l', 4.025));
frequencies.push(Freq('m', 2.406));
frequencies.push(Freq('n', 6.749));
frequencies.push(Freq('o', 7.507));
frequencies.push(Freq('p', 1.929));
frequencies.push(Freq('q', 0.095));
frequencies.push(Freq('r', 5.987));
frequencies.push(Freq('s', 6.327));
frequencies.push(Freq('t', 9.056));
frequencies.push(Freq('u', 2.758));
frequencies.push(Freq('v', 0.978));
frequencies.push(Freq('w', 2.360));
frequencies.push(Freq('x', 0.150));
frequencies.push(Freq('y', 1.974));
frequencies.push(Freq('z', 0.074));
frequencies.push(Freq(' ', 22.22));


real[] sep = {90,40,20,10,13,4,12,12,14,4};
struct Node {
  real freq;
  string letter;
  Node leftNode;
  Node rightNode;
  static Node leaf(Freq f) {
    Node l = new Node;
    l.freq = f.frequency;
    l.letter = f.letter;
    l.leftNode = null;
    l.rightNode = null;
    return l;
  }
  static Node combine(Node l, Node r) {
    Node n = new Node;
    n.freq = l.freq+r.freq;
    n.leftNode = l;
    n.rightNode = r;
    n.letter = l.letter+r.letter;
    return n;
  }
  void showRecurse(int level, pair pos, align a) {
    if (leftNode==null) {
      if (letter==' ')
	label("\textbf{` '}", pos-(0,8), a);
      else
	label("\textbf{"+letter+"}", pos-(0,8), a);
    } else {
      real dist = sep[level];
      draw((pos+(-dist,-16))--pos--(pos+(dist,-16)));
      fill(circle(pos+(-0.5*dist,-8),3), white);
      fill(circle(pos+(+0.5*dist,-8),3), white);
      label("0", pos+(-0.5*dist,-8));
      label("1", pos+(0.5*dist,-8));
      leftNode.showRecurse(level+1,pos+(-dist,-16), NW);
      rightNode.showRecurse(level+1,pos+(dist,-16), NE);
    }
  }
  void show() {
    showRecurse(0, (0,0), N);
  }
}

bool operator <=(Node lhs, Node rhs)
{
  return lhs.freq <= rhs.freq;
}

bool operator <(Node lhs, Node rhs)
{
  return lhs.freq < rhs.freq;
}

bool operator >=(Node lhs, Node rhs)
{
  return lhs.freq >= rhs.freq;
}


struct Heap
{
  Node[] list;

  int size() {return list.length;}

  bool empty() {return list.length==0;}

  void add(Node v) {
    list.push(v);
    int child = list.length-1;
    int parent;
    while(child>0) {
      parent = quotient(child-1,2);
      if (list[parent]<=list[child])
	break;
      Node tmp = list[child];
      list[child] = list[parent];
      list[parent] = tmp;
      child = parent;
    }
  }

  Node getMin() {return list[0];}

  Node removeMin() {
    Node minElem = list[0];
    list[0] = list[list.length-1];
    list.pop();
    int parent = 0;
    int child = 1;
    while (child<list.length) {
      if (child<list.length-1 && list[child+1]<list[child])
	child += 1;
      if (list[child]>=list[parent])
	break;
      Node tmp = list[child];
      list[child] = list[parent];
      list[parent] = tmp;
      parent = child;
      child = 2*parent+1;
    }
    return minElem;
  }

}

Heap operator init() {return new Heap;}


Heap heap;

for(int i=0; i<frequencies.length; ++i) {
  heap.add(Node.leaf(frequencies[i]));
}

while (heap.size()>1) {
  Node node1 = heap.removeMin();
  Node node2 = heap.removeMin();
  heap.add(Node.combine(node1,node2));
}

Node tree = heap.removeMin();

tree.show();

string[][] codes = new string[frequencies.length][2];
int cnt = 0;
void getcode(Node n, string c) {
  if (n.leftNode==null) {
    codes[cnt][0] = n.letter;
    codes[cnt][1] = c;
    ++cnt;
  }  else {
    getcode(n.leftNode, c+'0');
    getcode(n.rightNode, c+'1');
  }
}

getcode(tree,'');

codes = sort(codes);
write(codes);
string str = "the quick brown fox jumps over the lazy dog";
string encode = "";
int n = length(str);
for (int i=0; i<n; ++i) {
  string c = substr(str,i,1);
  int j=0;
  for (; j<frequencies.length; ++j) {
    if (c==codes[j][0]) {
      encode += codes[j][1];
      break;
    }
  }
  if (j==frequencies.length) {
    write("error: shouldn't get here");
    write(c);
  }
}

label(str,(-150,-180),E);
label(string(8*length(str))+" bits", (100,-180), E);
n = length(encode);
int k = 0;
int l = 0;
for(; k+80<n; k+=80, l+=10) {
  label(substr(encode,k,80),(-150,-190-l),E);
}
label(substr(encode,k,-1),(-150,-190-l),E);
label(string(length(encode))+" bits", (100,-210), E);
