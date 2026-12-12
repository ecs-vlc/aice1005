// Adding an element at the head of a singly linked list (links.tex, "Adding
// elements").  Frame k is shown with code line k+2 of add() highlighted:
//   0 the list            3 newNode->next = head
//   1 add(A) called       4 head = newNode
//   2 new Node(A,nullptr) 5 noElements++
// Ships linked-list-add-0.pdf ... -5.pdf for \multipdf; every frame is
// complete, on an opaque white background, and the same size.
import listnode;
unitsize(1cm);

Pointer head = Pointer((0, 0), "head");
string[] names = {"B", "C", "D", "E"};
ListNode[] list;
for (int i = 0; i < names.length; ++i)
  list.push(ListNode((2.2 + 2.4*i, 0), names[i]));
ListNode A = ListNode((list[0].pos.x, -1.7), "A");
pair count = (list[3].pos.x, -1.7);
pen call = rgb(0.6, 0, 0.6);

void drawFrame(int k) {
  fill(box((-0.6, -2.5), (10.4, 0.9)), white);
  draw(head);
  for (int i = 0; i < list.length; ++i) {
    draw(list[i], isNull = (i == list.length - 1));
    if (i < list.length - 1)
      link(list[i].next() -- (list[i+1].W(), 0));
  }
  if (k >= 1)
    label(tt("add(A)"), (5.6, A.pos.y), call);
  if (k >= 2) {
    draw(A, k == 2 ? changed : black, isNull = (k == 2));
    label(tt("*newNode"), (A.pos.x, A.S()), S);
  }
  if (k >= 3)
    link(A.next() -- (A.next().x, list[0].S()), k == 3 ? changed : black);
  if (k >= 4)
    link(head.dot() -- (1.0, 0) -- (1.0, A.pos.y) -- (A.W(), A.pos.y),
         k == 4 ? changed : black);
  else
    link(head.dot() -- (list[0].W(), 0));
  counter(count, "noElements", k >= 5 ? "5" : "4", k == 5 ? changed : black);
}

for (int k = 0; k < 6; ++k) {
  drawFrame(k);
  shipout("linked-list-add-" + string(k));
  erase();
}
