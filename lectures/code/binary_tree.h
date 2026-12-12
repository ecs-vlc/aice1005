#ifndef BINARY_TREE_H
#define BINARY_TREE_H

#include <iostream>
using namespace std;

template <typename T>
class binary_tree {
private:
  class Node {
  public:
    T element;
    Node* parent;
    Node* left = nullptr;
    Node* right = nullptr;

    Node(const T& value, Node* parent_node):
      element(value), parent(parent_node) {}
  };

  unsigned no_elements = 0;
  Node* root = nullptr;

  // delete both subtrees, then the node itself
  void destroy(Node* node) {
    if (node == nullptr) return;
    destroy(node->left);
    destroy(node->right);
    delete node;
  }

public:

  class iterator {
    Node* current;
  public:
    iterator(Node* node): current(node) {}
    // const: changing an element in place could break the ordering
    const T& operator*() const {return current->element;}
    iterator& operator++() {
      current = successor(current);
      return *this;
    }
    bool operator!=(const iterator& other) const {
      return current != other.current;
    }
  };

  binary_tree() {}
  ~binary_tree() {destroy(root);}
  // copying would copy only root, so two trees would delete the same nodes
  binary_tree(const binary_tree&) = delete;
  binary_tree& operator=(const binary_tree&) = delete;

  pair<iterator, bool> insert(const T& element) {
    Node* parent = nullptr;
    Node* current = root;
    while(current != nullptr) {
      if (current->element == element)        // already there
	return pair<iterator, bool>(iterator(current), false);
      parent = current;
      if (element < current->element)
	current = current->left;
      else
	current = current->right;
    }
    current = new Node(element, parent);
    if (parent == nullptr)                    // the tree was empty
      root = current;
    else if (element < parent->element)
      parent->left = current;
    else
      parent->right = current;
    ++no_elements;
    return pair<iterator, bool>(iterator(current), true);
  }

  inline
  unsigned size() {return no_elements;}

  inline
  void show_tree() {
    cout << show_subtree(root) << endl;
  }
  
  string show_subtree(Node* node) {
    if (node==nullptr) {
      return "*";
    } else {
      return "(" + to_string(node->element) + ";" + show_subtree(node->left)
	+ "," + show_subtree(node->right) + ")";
    }
  }

  iterator find(const T& element) {
    Node* current = root;
    while (current!=nullptr) {
      if (current->element == element) {
	return iterator(current);
      }
      if (element < current->element) {
	current = current->left;
      } else {
	current = current->right;
      }
    }
    return iterator(nullptr);
  }

  static Node* successor(Node* current) {
    Node* next;
    if (current->right != nullptr) {
      next = current->right;
      while (next->left != nullptr) {
	next = next->left;
      }
      return next;
    }
    next = current;
    while(next->parent != nullptr) {
      if (next->parent->right == next) {
	next = next->parent;
      } else {
	return next->parent;
      }
    }
    return nullptr;
  }

  iterator begin() {
    if (root==nullptr)
      return iterator(nullptr);
    Node* current = root;
    while (current->left != nullptr) {
      current = current->left;
    }
    return iterator(current);
  }
  
  iterator end() {return iterator(nullptr);}

  int _print_t(Node *tree, int is_left, int offset, int depth, char s[20][255]) {
    char b[20];
    int width = 5;

    // s has room for 10 levels (and print_tree shows only 5)
    if (!tree || depth >= 10) return 0;

    snprintf(b, sizeof b, "(%03d)", tree->element);

    int left  = _print_t(tree->left,  1, offset,                depth + 1, s);
    int right = _print_t(tree->right, 0, offset + left + width, depth + 1, s);
    for (int i = 0; i < width; i++)
        s[2 * depth][offset + left + i] = b[i];

    if (depth && is_left) {

        for (int i = 0; i < width + right; i++)
            s[2 * depth - 1][offset + left + width/2 + i] = '-';

        s[2 * depth - 1][offset + left + width/2] = '+';
        s[2 * depth - 1][offset + left + width + right + width/2] = '+';

    } else if (depth && !is_left) {

        for (int i = 0; i < left + width; i++)
            s[2 * depth - 1][offset - width/2 + i] = '-';

        s[2 * depth - 1][offset + left + width/2] = '+';
        s[2 * depth - 1][offset - width/2 - 1] = '+';
    }
    
    return left + width + right;
  }

  void print_tree(){
    char s[20][255];
    for (int i = 0; i < 20; i++)
        snprintf(s[i], sizeof s[i], "%80s", " ");

    _print_t(root, 0, 0, 0, s);

    for (int i = 0; i < 10; i++)
        printf("%s\n", s[i]);
  }
};

#endif
