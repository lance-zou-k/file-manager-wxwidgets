CXX ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall
WX_CXXFLAGS := $(shell wx-config --cxxflags)
WX_LIBS := $(shell wx-config --libs)

FileManager: FileManager.cpp FileManager.h
	$(CXX) $(CXXFLAGS) $(WX_CXXFLAGS) -o $@ FileManager.cpp $(WX_LIBS)

.PHONY: clean
clean:
	rm -f FileManager
