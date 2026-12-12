/* Event-driven simulation of a synfire chain.
 *
 * The network is a ring of groups of neurons.  Every neuron in a group
 * is connected to a random half (say) of the neurons in the next group,
 * and the last group is connected back to the first.  Every connection
 * has its own delay, of about one time unit.
 *
 * We make most of group 0 fire at almost the same time.  Does the pulse
 * travel round the ring, or do the different delays smear it out until
 * it dies?
 *
 * Nothing happens between spikes, so rather than advance a clock in
 * small steps we keep the spikes still in flight on a priority queue,
 * ordered by the time they arrive, and jump straight to the next one.
 *
 * Usage:  ./synfire [data file]
 *   prints a summary, and writes the firings for the Asymptote animation
 *   to the data file (default synfire_data.asy).
 */

#include <algorithm>
#include <cmath>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <random>
#include <string>
#include <vector>
#include "neuron.h"
using namespace std;

// The network
const int numGroups = 6;          // N: groups in the ring
const int groupSize = 100;        // n: neurons in each group
const double connectProb = 0.5;   // p: chance of connecting to each neuron in the next group
const double threshold = 25.0;    // a neuron fires when its charge exceeds this
const double refractory = 0.5;    // after firing a neuron ignores spikes for this long
const double meanDelay = 1.0;     // delays are uniform in meanDelay +/- delaySpread
const double delaySpread = 0.1;

// Starting the pulse: this many neurons of group 0 fire at random times in [0, startWindow)
const int numStart = 70;          // 0.7 n
const double startWindow = 0.1;

// The simulation and its record
const double endTime = 8.0;     // once round the ring, and into the second lap
const double dt = 0.5;            // width of a time bucket (one frame of the animation)
const double pulseGap = 2.0;      // a gap this long in a group's firing separates two pulses

/* Records which neurons fire, and when. */
class FiringRecord {
private:
  vector<vector<int> > bucket;           // bucket[b] = neurons that fired in [b dt, (b+1) dt)
  vector<vector<double> > groupTimes;    // groupTimes[g] = firing times of group g, in order

public:
  FiringRecord(): bucket(int(ceil(endTime/dt))), groupTimes(numGroups) {}

  void add(int neuron, double t) {
    bucket[int(t/dt)].push_back(neuron);
    groupTimes[neuron/groupSize].push_back(t);
  }

  /* How many neurons in each group fired in each time bucket. */
  void printCounts() {
    cout << "Neurons firing in each time bucket" << endl;
    cout << "    time     group:";
    for (int g = 0; g < numGroups; ++g)
      cout << setw(5) << g;
    cout << endl;
    for (unsigned b = 0; b < bucket.size(); ++b) {
      vector<int> count(numGroups, 0);
      for (unsigned i = 0; i < bucket[b].size(); ++i)
        ++count[bucket[b][i]/groupSize];
      cout << fixed << setprecision(1)
           << "  [" << setw(4) << b*dt << "," << setw(5) << (b+1)*dt << ")      ";
      for (int g = 0; g < numGroups; ++g)
        cout << setw(5) << count[g];
      cout << endl;
    }
  }

  /* For each pulse: the group it is in, how many neurons fired, and the
     mean and standard deviation of their firing times.  If the pulse stays
     synchronised the standard deviation stays small. */
  void printPulses() {
    cout << endl << "Pulses (group, neurons firing, mean time, std dev of times)" << endl;
    vector<vector<double> > count(numGroups), mean(numGroups), sd(numGroups);
    for (int g = 0; g < numGroups; ++g) {
      const vector<double>& times = groupTimes[g];
      unsigned start = 0;
      for (unsigned i = 1; i <= times.size(); ++i) {
        if (i == times.size() || times[i] - times[i-1] > pulseGap) {
          // times[start..i-1] is one pulse
          double sum = 0.0, sumSq = 0.0;
          for (unsigned j = start; j < i; ++j) {
            sum += times[j];
            sumSq += times[j]*times[j];
          }
          int m = i - start;
          count[g].push_back(m);
          mean[g].push_back(sum/m);
          sd[g].push_back(sqrt(max(0.0, sumSq/m - (sum/m)*(sum/m))));
          start = i;
        }
      }
    }
    // The pulse visits the groups in turn, so print them in that order
    for (unsigned round = 0; ; ++round) {
      bool any = false;
      for (int g = 0; g < numGroups; ++g) {
        if (round < count[g].size()) {
          any = true;
          cout << setw(5) << g << setw(8) << int(count[g][round])
               << setprecision(3) << setw(9) << mean[g][round]
               << setw(9) << sd[g][round] << endl;
        }
      }
      if (!any)
        break;
    }
  }

  /* Write the firings as Asymptote arrays for the animation. */
  void writeAsy(string filename) {
    ofstream out(filename.c_str());
    out << "// Written by synfire.cc: neurons firing in each time bucket" << endl;
    out << "int numGroups = " << numGroups << ";" << endl;
    out << "int groupSize = " << groupSize << ";" << endl;
    out << "real dt = " << dt << ";" << endl;
    out << "int[][] fired = {" << endl;
    for (unsigned b = 0; b < bucket.size(); ++b) {
      out << "  {";
      for (unsigned i = 0; i < bucket[b].size(); ++i)
        out << (i > 0 ? "," : "") << bucket[b][i];
      out << "}" << (b+1 < bucket.size() ? "," : "") << endl;
    }
    out << "};" << endl;
  }
};


int main(int argc, char* argv[]) {
  string dataFile = (argc > 1) ? argv[1] : "synfire_data.asy";

  mt19937 rng(1);   // fixed seed: the same network and the same run every time
  uniform_real_distribution<double> uniform(0.0, 1.0);

  // Neuron j of group g is neurons[g*groupSize + j]
  vector<Neuron> neurons;
  for (int i = 0; i < numGroups*groupSize; ++i)
    neurons.push_back(Neuron(threshold, refractory));

  // Connect each neuron to about connectProb of the next group (the
  // last group wraps round to group 0), each with its own delay
  for (int g = 0; g < numGroups; ++g) {
    int next = (g + 1) % numGroups;
    for (int j = 0; j < groupSize; ++j) {
      for (int k = 0; k < groupSize; ++k) {
        if (uniform(rng) < connectProb) {
          double delay = meanDelay + delaySpread*(2.0*uniform(rng) - 1.0);
          neurons[g*groupSize + j].connect(next*groupSize + k, delay);
        }
      }
    }
  }

  SpikeQueue spikes;
  FiringRecord record;

  // Start the pulse: numStart different neurons of group 0 fire
  vector<int> group0;
  for (int j = 0; j < groupSize; ++j)
    group0.push_back(j);
  shuffle(group0.begin(), group0.end(), rng);
  for (int i = 0; i < numStart; ++i) {
    double t = startWindow*uniform(rng);
    neurons[group0[i]].fire(t, spikes);
    record.add(group0[i], t);
  }

  // The simulation: deliver the spikes in the order they arrive
  int delivered = 0;
  while (!spikes.empty()) {
    Spike spike = spikes.top();
    spikes.pop();
    if (spike.time >= endTime)
      break;
    ++delivered;
    if (neurons[spike.neuron].update(spike.time, spikes))
      record.add(spike.neuron, spike.time);
  }

  cout << "Delivered " << delivered << " spikes" << endl << endl;
  record.printCounts();
  record.printPulses();
  record.writeAsy(dataFile);
  cout << endl << "Wrote " << dataFile << endl;
}
