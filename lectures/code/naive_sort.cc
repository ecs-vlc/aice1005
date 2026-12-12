#include <iostream>
#include <fstream>

int main(int argc, char** argv) {
  std::ifstream myfile(argv[1]); 

  int array_size = 10;
  int* array = new int[array_size];
  int cnt = 0;
  int x;
  while(myfile >> x) {
    if (cnt==array_size) {
      int* new_array = new int[2*array_size];
      for(int i=0; i<array_size; ++i)
	new_array[i] = array[i];
      delete[] array;
      array = new_array;
      array_size *= 2;
    }
    array[cnt++] = x;
  }



  
  for(int i=0; i<cnt; ++i) {
    int index = 0;
    for(int j=1; j<cnt-i; ++j) {
      if (array[j]<array[index])
	index = j;
    }
    std::cout << array[index] << std::endl;
    array[index] = array[cnt-i-1];
  }
}
