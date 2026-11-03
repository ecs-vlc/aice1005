HOME=/users/cs/grad/apb
INCLUDES =  -I/usr/local/include -I$(HOME)/c++/include  -I$(HOME)/c++/linalg
CC = g++
CFLAGS = -O3 -funroll-all-loops -fomit-frame-pointer -mpentium
CFLAGS = -O2
DEPEND = -MM

SRC = graph-colouring.cc mp.cc position.cc
SRC = crossover.cc mp.cc position.cc
#SRC = galinier-hao.cc mp.cc position.cc
#SRC = gc-ps.cc ps.cc position.cc
PROG1 =$(word 1,$(SRC))
PROG = $(PROG1:.cc=)
OBJ = $(SRC:.cc=.o)

LIB =  -lrfftw -lfftw -lm -lmyutil -lgrace_np
LIB =  -lmyutil   -lgrace_np -L$(HOME)/c++/lib/
LIB =  -lmyutil  -lrandfog -lgsl -lgslcblas -L$(HOME)/c++/lib/

ifdef GROUP
SOMEFLAGS = -lmkl_p4 -lf2c -lmkl_lapack
else
SOMEFLAGS = -lmkl_p3 -lf2c -lmkl_lapack 
endif
.cc.o:
	$(CC) -fno-rtti $(CFLAGS)  $(INCLUDES)  -c $<


$(PROG): $(SRC:.cc=.o)
	$(CC) -o $(PROG) $(SRC:.cc=.o) $(LIB)

test: $(PROG)
	$(PROG)

depend:
	$(CC) $(DEPEND) -I. $(SRC) > dependencies

clean:
	-rm -f $(OBJ)

