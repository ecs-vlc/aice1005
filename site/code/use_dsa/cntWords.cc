#include <iostream>
#include <fstream>
#include <map>
#include <vector>
#include <string>
#include <algorithm>
#include <iterator>
using namespace std;

bool byCount(const pair<string,int>& a, const pair<string,int>& b) {
  return a.second > b.second;
}

int main(int argc, char** argv) {
  ifstream in(argv[1]);
  map<string, int> words;

  string s;
  while(in >> s) {
    ++words[s];
  }
  
  vector<pair<string,int> > pairs;
  copy(words.begin(), words.end(), back_inserter(pairs));
  sort(pairs.begin(), pairs.end(), byCount);

  for(auto& w: pairs) {
    cout << w.first << " occurs " << w.second << " times\n";
  }
}
