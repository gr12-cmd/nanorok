CXX = g++
CXXFLAGS = -std=c++17 -O2 -Wall
TARGET = nanorok
SRC = src/nanorok.cpp
PREFIX = /data/data/com.termux/files/usr

all: $(TARGET)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SRC)

install: $(TARGET)
	cp $(TARGET) $(PREFIX)/bin/

clean:
	rm -f $(TARGET)

uninstall:
	rm -f $(PREFIX)/bin/$(TARGET)

.PHONY: all install clean uninstall
