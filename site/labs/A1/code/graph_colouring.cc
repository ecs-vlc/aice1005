#include <iostream>
#include <fstream>
#include <vector>
#include <cmath>
#include <cstdlib>
#include <string>
using namespace std;


class Graph {
public:
  Graph(int n_, double p_): n(n_), p(p_), neighbours(n_) {
    long r = long(p*RAND_MAX);
    for(int i=1; i<n; ++i) {
      for(int j=0; j<i; ++j) {
	if (rand()<r) {
	  neighbours[i].push_back(j);
	}
      }
    }
  }

  pair<int, vector<int>> best_colouring(int num_colours) {
    vector<int> partial_cost(n,0);
    vector<int> colouring(n, -1);
    colouring[0] = 0;
    vector<int> best_so_far(n);
    int best_cost = n+1;
    int current = 1;
    while (current>0) {
      if (colouring[current]<num_colours-1) {
	++colouring[current];
	partial_cost[current] = partial_cost[current-1];
	for(int neigh: neighbours[current]) {
	  if (colouring[neigh] == colouring[current])
	    ++partial_cost[current];
	}
	if (current==n-1 && partial_cost[current]<best_cost) {
	  best_cost = partial_cost[current];
	  best_so_far = colouring;
	}
	if (current<n-1)
	  ++current;
      } else {
	colouring[current] = -1;
	--current;
      }
    }
    return pair<int, vector<int>>(best_cost, best_so_far);
  }

  /* Write the graph and its colouring to a text file.  The Python script
     plot_colouring.py draws it.  The file holds
       n cost                  on the first line
       x y colour              one line for each vertex
       i j                     one line for each edge                  */
  void save(const vector<int>& colouring, int cost, const string& file_name) {
    const double pi = 3.14159265358979323846;   // M_PI is not standard C++
    ofstream out(file_name);
    out << n << " " << cost << "\n";
    for(int i=0; i<n; ++i) {
      out << cos(2*pi*i/n) << " " << sin(2*pi*i/n) << " " << colouring[i] << "\n";
    }
    for(int i=1; i<n; ++i) {
      for(int neigh: neighbours[i]) {
        out << i << " " << neigh << "\n";
      }
    }
  }

  
private:
  int n;
  double p;
  vector<vector<int> > neighbours;
};



using namespace std;

int main(int argc, char* argv[]) {
    if (argc != 3) {
        cout << "Usage: " << argv[0] << " <number_of_vertices> <number_of_colours>" << endl;
        return 1;
    }

    int vertices = atoi(argv[1]);
    int colours = atoi(argv[2]);
    
    // Validate input
    if (vertices < 2 || vertices > 30) {
        cout << "Invalid input! Number of vertices must be between 2 and 30." << endl;
        return 1;
    }
    
    if (colours < 2 || colours > 8) {      // plot_colouring.py names 8 colours
        cout << "Invalid input! Number of colours must be between 2 and 8." << endl;
        return 1;
    }
    
    // Set this to false when you time the program: plotting is slow
    const bool show_plot = true;

    Graph graph(vertices, 0.5);

    pair<int, vector<int> > colouring(graph.best_colouring(colours));
    cout << "Least number of colour conflicts: " << colouring.first << endl;

    graph.save(colouring.second, colouring.first, "colouring.txt");
    if (show_plot) {
      // the Python command is python3 on most Macs and Linux, python on Windows
      if (system("python3 plot_colouring.py colouring.txt") != 0 &&
          system("python plot_colouring.py colouring.txt") != 0) {
        cerr << "Could not run Python: try  python3 plot_colouring.py colouring.txt\n";
      }
    }
    return 0;
}
