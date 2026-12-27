CC      := gcc
NASM    := nasm
CFLAGS  := -no-pie
LDFLAGS := $(shell pkg-config --libs gtk+-3.0)
TARGET  := main
SRC     := main.asm
OBJ     := main.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(OBJ) $(CFLAGS) $(LDFLAGS) -o $(TARGET)

$(OBJ): $(SRC)
	$(NASM) -f elf64 $< -o $@

clean:
	rm -f $(OBJ) $(TARGET)