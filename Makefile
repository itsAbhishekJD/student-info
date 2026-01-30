# 1. Variables - Makes it easy to change settings later
CC=gcc
CFLAGS=-Wall
TARGET=student_app

# 2. The Default Target
all: $(TARGET)

# 3. Linking the final executable
# We use variables like $(CC) to refer to 'gcc'
$(TARGET): main.o student.o
	$(CC) $(CFLAGS) main.o student.o -o $(TARGET)

# 4. Compiling individual source files into object files
main.o: main.c student.h
	$(CC) $(CFLAGS) -c main.c

student.o: student.c student.h
	$(CC) $(CFLAGS) -c student.c

# 5. Clean utility
.PHONY: clean
clean:
	rm -f *.o $(TARGET)
