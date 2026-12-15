// Breaking a paragraph into lines, greedily and by dynamic programming.
// The cost is the sum over lines (all but the last) of the square of the
// spaces left at the end of the line, as in the lecture.
// Usage: ./line_break [WIDTH] [FILE]   (default: width 27, the lecture's text)
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;

const long INF = 1L << 60;

// the opening of Pride and Prejudice (Jane Austen, 1813)
const string austen =
  "It is a truth universally acknowledged, that a single man in possession "
  "of a good fortune, must be in want of a wife. However little known the "
  "feelings or views of such a man may be on his first entering a "
  "neighbourhood,";

// spaces left on a line holding words[j..i-1]; negative if they don't fit
long gap(const vector<string>& words, int j, int i, int width) {
  long used = i - j - 1;                     // the spaces between words
  for (int k = j; k < i; ++k)
    used += words[k].size();
  return width - used;
}

// breaks[k] is the index of the first word of line k+1
long cost(const vector<string>& words, const vector<int>& breaks, int width) {
  long total = 0;
  int start = 0;
  for (int b: breaks) {
    long g = gap(words, start, b, width);
    total += g * g;
    start = b;
  }
  return total;
}

vector<int> greedy(const vector<string>& words, int width) {
  vector<int> breaks;
  int start = 0;
  for (int i = 1; i <= int(words.size()); ++i)
    if (gap(words, start, i, width) < 0) {   // word i-1 doesn't fit
      breaks.push_back(i - 1);
      start = i - 1;
    }
  return breaks;
}

vector<int> dynamicProgramming(const vector<string>& words, int width) {
  int n = words.size();
  // best[i]: least cost of setting words[0..i-1] with a line break after
  // word i-1; from[i]: where that last line starts
  vector<long> best(n + 1, INF);
  vector<int> from(n + 1, -1);
  best[0] = 0;
  for (int i = 1; i <= n; ++i)
    for (int j = i - 1; j >= 0; --j) {
      long g = gap(words, j, i, width);
      if (g < 0) break;                      // longer lines don't fit either
      if (best[j] + g * g < best[i]) {
        best[i] = best[j] + g * g;
        from[i] = j;
      }
    }
  // the last line is free: choose where it starts
  int last = n - 1;
  for (int j = n - 1; j >= 0 && gap(words, j, n, width) >= 0; --j)
    if (best[j] <= best[last])
      last = j;
  // backward pass: follow from[] back to the start
  vector<int> breaks;
  for (int i = last; i > 0; i = from[i])
    breaks.insert(breaks.begin(), i);
  return breaks;
}

void show(const vector<string>& words, const vector<int>& breaks, int width) {
  vector<int> starts = {0};
  starts.insert(starts.end(), breaks.begin(), breaks.end());
  starts.push_back(words.size());
  for (int k = 0; k + 1 < int(starts.size()); ++k) {
    string line;
    for (int w = starts[k]; w < starts[k + 1]; ++w)
      line += (w > starts[k] ? " " : "") + words[w];
    cout << "  |" << line << string(width - line.size(), ' ') << "|\n";
  }
  cout << "  cost " << cost(words, breaks, width) << "\n\n";
}

int main(int argc, char** argv) {
  int width = (argc > 1) ? stoi(argv[1]) : 27;
  string text = austen;
  if (argc > 2) {
    ifstream in(argv[2]);
    stringstream ss;
    ss << in.rdbuf();
    text = ss.str();
  }
  vector<string> words;
  istringstream in(text);
  for (string w; in >> w; )
    if (int(w.size()) > width) {
      cerr << "\"" << w << "\" is longer than the line\n";
      return 1;
    } else
      words.push_back(w);

  cout << "greedy:\n";
  show(words, greedy(words, width), width);
  cout << "dynamic programming:\n";
  show(words, dynamicProgramming(words, width), width);
}
