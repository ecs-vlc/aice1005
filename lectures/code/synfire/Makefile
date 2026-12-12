CXXFLAGS = -std=c++11 -O2 -Wall

synfire: synfire.cc neuron.h
	g++ $(CXXFLAGS) synfire.cc -o synfire

# Run the simulation and draw the animation (figures/synfire-0.pdf, ...)
figure: synfire
	./synfire ../../figures/synfire_data.asy
	cd ../../figures && asy synfire.asy

clean:
	rm -f synfire
