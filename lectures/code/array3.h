#ifndef ARRAY_H
#define ARRAY_H

template <typename T>
class Array {
private:
  T *data;
  unsigned length;
  unsigned capacity;
public:
  Array(unsigned n=0) {
    length = n;
    if (n==0) {
      n = 8;
    }
    data = new T[n];
    capacity = n;
  }
  Array(const Array& other);                 // copy constructor
  Array& operator=(const Array& other);      // copy assignment
  ~Array() {delete[] data;}
  T& operator[](unsigned index) {return data[index];}
  const T& operator[](unsigned index) const {return data[index];}
  unsigned size() const {return length;}
  T push_back(T value);
  T* begin() {return data;}
  T* end() {return data+length;}
};

template <typename T>
T Array<T>::push_back(T value) {
  if (length == capacity) {
    capacity *= 2;
    T* new_data = new T[capacity];
    for (unsigned i=0; i<length; ++i) {
      new_data[i] = data[i];
    }
    delete [] data;
    data = new_data;
  }
  data[length] = value;
  ++length;
  return value;
}

// make an independent copy with the same capacity
template <typename T>
Array<T>::Array(const Array& other) {
  capacity = other.capacity;
  length = other.length;
  data = new T[capacity];
  for (unsigned i=0; i<length; ++i) {
    data[i] = other.data[i];
  }
}

// a = b: free our memory and copy b (doing nothing if a and b are the
// same object, which would otherwise delete the data we want to copy)
template <typename T>
Array<T>& Array<T>::operator=(const Array& other) {
  if (this != &other) {
    T* new_data = new T[other.capacity];
    for (unsigned i=0; i<other.length; ++i) {
      new_data[i] = other.data[i];
    }
    delete[] data;
    data = new_data;
    capacity = other.capacity;
    length = other.length;
  }
  return *this;
}


#endif
