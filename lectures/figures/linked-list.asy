// Static singly linked lists for links.tex: linked-list.pdf (the list on
// "Singly Linked List") and linked-list2.pdf (with a tail pointer, "Point to
// the Back").
import listnode;
unitsize(1cm);

string[] names = {"A", "B", "C", "D"};

// the nodes, starting at x0, linked together; the last next pointer is null
ListNode[] chain(real x0) {
  ListNode[] list;
  for (int i = 0; i < names.length; ++i)
    list.push(ListNode((x0 + 2.4*i, 0), names[i]));
  for (int i = 0; i < list.length; ++i) {
    draw(list[i], isNull = (i == list.length - 1));
    if (i < list.length - 1)
      link(list[i].next() -- (list[i+1].W(), 0));
  }
  return list;
}

Pointer head = Pointer((0, 0), "head");
ListNode[] list = chain(2.2);
draw(head);
link(head.dot() -- (list[0].W(), 0));
shipout("linked-list");
erase();

// the list object holds head, tail and the count
pen object = blue;
draw(box((-1.2, -3.1), (1.2, 0.9)), object + thin);
label(tt("MyList<T>"), (1.2, 0.9), NE, object);
Pointer tail = Pointer((0, -1.2), "tail");
list = chain(2.8);
draw(head);
draw(tail);
link(head.dot() -- (list[0].W(), 0));
ListNode last = list[list.length - 1];
link(tail.dot() -- (last.value().x, tail.pos.y) -- (last.value().x, last.S()));
counter((0, -2.3), "noElements", "4");
shipout("linked-list2");
erase();
