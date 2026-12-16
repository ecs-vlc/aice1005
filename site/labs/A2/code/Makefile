CXX = g++
CXXFLAGS = -Wall -Wextra -g -std=c++17

# make          builds both tests
# make run      builds and runs both
all: test_queue test_ring

test_queue: test_queue.cc Queue.h doctest.h
	$(CXX) $(CXXFLAGS) -o $@ test_queue.cc

test_ring: test_ring.cc ring.h doctest.h
	$(CXX) $(CXXFLAGS) -o $@ test_ring.cc

run: test_queue test_ring
	./test_queue
	./test_ring

clean:
	rm -f test_queue test_ring

.PHONY: all run clean
