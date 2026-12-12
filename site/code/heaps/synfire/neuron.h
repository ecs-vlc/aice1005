#ifndef NEURON_H
#define NEURON_H

#include <cmath>
#include <functional>
#include <queue>
#include <utility>
#include <vector>
using namespace std;

/* A spike on its way to a neuron: which neuron it reaches, and when. */
struct Spike {
  int neuron;
  double time;
};

/* The STL priority_queue puts the *largest* element on top.  We want the
   spike that arrives *first*, so we order spikes with greater<Spike>,
   which uses this operator. */
inline bool operator>(const Spike& a, const Spike& b) {
  return a.time > b.time;
}

/* Spikes in flight, the earliest arrival on top. */
typedef priority_queue<Spike, vector<Spike>, greater<Spike> > SpikeQueue;

/* A "leaky integrate-and-fire" neuron.
 *
 * Every spike that arrives adds one to the neuron's charge.  Between
 * spikes the charge leaks away: after a time s it has fallen by a
 * factor exp(-s).  When the charge exceeds the threshold the neuron
 * fires: its charge goes back to zero and it sends a spike down every
 * one of its connections.  Each connection has its own delay, so the
 * spikes reach their targets at different times.
 *
 * For a short "refractory period" after firing, a real neuron cannot
 * fire again, and spikes that arrive have no effect.
 */
class Neuron {
private:
  double charge;
  double lastUpdate;          // time the charge was last brought up to date
  double lastFired;           // time the neuron last fired
  const double threshold;
  const double refractoryPeriod;
  vector<pair<int, double> > connections;   // (target neuron, delay)

public:
  Neuron(double threshold, double refractoryPeriod):
    charge(0.0), lastUpdate(0.0), lastFired(-1.0e9),
    threshold(threshold), refractoryPeriod(refractoryPeriod) {}

  void connect(int target, double delay) {
    connections.push_back(make_pair(target, delay));
  }

  /* A spike arrives at time t.  Returns true if this makes the neuron fire. */
  bool update(double t, SpikeQueue& spikes) {
    if (t - lastFired < refractoryPeriod)  // still recovering from firing
      return false;
    charge *= exp(-(t - lastUpdate));      // leak since the last update
    lastUpdate = t;
    charge += 1.0;                         // the new spike
    if (charge > threshold) {
      fire(t, spikes);
      return true;
    }
    return false;
  }

  /* Fire at time t: put a spike for every connection on the queue,
     ordered by the time it will arrive. */
  void fire(double t, SpikeQueue& spikes) {
    charge = 0.0;
    lastUpdate = t;
    lastFired = t;
    for (unsigned i = 0; i < connections.size(); ++i) {
      Spike spike;
      spike.neuron = connections[i].first;
      spike.time = t + connections[i].second;
      spikes.push(spike);
    }
  }
};

#endif
