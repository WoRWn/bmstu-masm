CXX = g++
ASM = nasm
CXXFLAGS32 = -m32 -Wall -Wextra -masm=intel
CXXFLAGS64 = -m64 -Wall -Wextra -masm=intel

.PHONY: all clean

all: lab64

lab32: main.cpp string_copy.asm
	$(ASM) -f elf32 string_copy.asm -o string_copy32.o
	$(CXX) $(CXXFLAGS32) -c main.cpp -o main32.o
	$(CXX) $(CXXFLAGS32) main32.o string_copy32.o -o lab32
	rm -f main32.o string_copy32.o

lab64: main.cpp string_copy.asm
	$(ASM) -f elf64 string_copy.asm -o string_copy64.o
	$(CXX) $(CXXFLAGS64) -c main.cpp -o main64.o
	$(CXX) $(CXXFLAGS64) main64.o string_copy64.o -o lab64
	rm -f main64.o string_copy64.o

clean:
	rm -f lab32 lab64 *.o