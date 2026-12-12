// Removing the head of a singly linked list (links.tex, "Remove Head of
// List").  Frame k is shown with code line k+2 of remove_head() highlighted:
//   0 the list               3 head = head->next
//   1 remove_head() called   4 noElements--
//   2 Node* dead = head      5 delete dead
// In the last frame dead still holds the address of the freed node: a
// dangling pointer, harmless only because dead goes out of scope.
// Ships linked-list-remove-0.pdf ... -5.pdf for \multipdf; every frame is
// complete, on an opaque white background, and the same size.
import listnode;
unitsize(1cm);

Pointer head = Pointer((0, 0), "head");
Pointer dead = Pointer((0, -1.7), "dead");
string[] names = {"A", "B", "C", "D"};
ListNode[] list;
for (int i = 0; i < names.length; ++i)
  list.push(ListNode((2.2 + 2.4*i, 0), names[i]));
ListNode A = list[0], B = list[1];
pair count = (list[3].pos.x, -1.7);
pen call = rgb(0.6, 0, 0.6);
pen freed = gray(0.6) + dashed;

void drawFrame(int k) {
  fill(box((-0.6, -2.5), (10.4, 1.4)), white);
  draw(head);
  for (int i = 0; i < list.length; ++i) {
    if (i == 0 && k == 5) {
      draw(A, freed);
      draw((A.W(), A.S()) -- (A.E(), A.N()) ^^ (A.W(), A.N()) -- (A.E(), A.S()),
           changed + linewidth(1.5));
      label("deleted", (A.pos.x, A.N()), N, changed);
    } else {
      draw(list[i], isNull = (i == list.length - 1));
      if (i < list.length - 1)
        link(list[i].next() -- (list[i+1].W(), 0));
    }
  }
  if (k >= 1)
    label(tt("remove\_head()"), (5.6, dead.pos.y), call);
  if (k >= 2) {
    draw(dead, k == 2 ? changed : black);
    link(dead.dot() -- (A.value().x, dead.pos.y) -- (A.value().x, A.S()),
         k == 2 ? changed : k == 5 ? freed : black);
  }
  if (k >= 3)
    link(head.dot() -- (1.0, 0) -- (1.0, 1.0) -- (B.value().x, 1.0)
         -- (B.value().x, B.N()), k == 3 ? changed : black);
  else
    link(head.dot() -- (A.W(), 0));
  counter(count, "noElements", k >= 4 ? "3" : "4", k == 4 ? changed : black);
}

for (int k = 0; k < 6; ++k) {
  drawFrame(k);
  shipout("linked-list-remove-" + string(k));
  erase();
}
