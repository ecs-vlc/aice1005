#ifndef MYLIST_H
#define MYLIST_H

// The singly linked list of the "links" lecture, with the iterator of the
// "iterators" lecture.

template <typename T>
class MyList {
private:
  struct Node{
    Node(T value, Node *node): value(value), next(node) {}
    T value;
    Node *next;
  };

  Node *head;
  unsigned noElements;

public:
  // public, so users can write MyList<T>::iterator
  struct iterator {
    Node* entry;
    iterator(Node* pt): entry(pt) {}
    T& operator*() {return entry->value;}
    iterator& operator++() {
      entry = entry->next;
      return *this;
    }
    bool operator!=(const iterator& other) const {
      return entry != other.entry;
    }
  };

  MyList(): head(nullptr), noElements(0) {}

  // copying would copy only head, so two lists would delete the same nodes
  MyList(const MyList&) = delete;
  MyList& operator=(const MyList&) = delete;

  ~MyList() {while (!empty()) remove_head();}

  unsigned size() const {return noElements;}

  bool empty() const {
    return head == nullptr;
  }

  void add(T element) {
    Node *newNode = new Node(element, nullptr);
    newNode->next = head;
    head = newNode;
    noElements++;
  }

  T get_head() const {return head->value;}   // the list must not be empty

  void remove_head() {
    Node* dead = head;
    head = head->next;
    noElements--;
    delete dead;
  }

  iterator begin() {return iterator(head);}
  iterator end() {return iterator(nullptr);}
};

#endif
