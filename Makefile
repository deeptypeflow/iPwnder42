# Modified by deeptypeflow, December 2026
# Updated to build statically against libusb while keeping libc/libdl dynamic,
# and fixed headers for Android/Termux (strings.h) with Clang.

CC = clang

# Include strings.h to fix implicit declaration of bzero on Android/Termux
CFLAGS = -DDEBUG -I. -include strings.h
CFLAGS += $(shell pkg-config --cflags libusb-1.0 2>/dev/null || echo "-I$(PREFIX)/include/libusb-1.0")

# Link libusb statically, but let libc and libdl link dynamically
LDFLAGS = $(shell pkg-config --libs-only-L libusb-1.0 2>/dev/null || echo "-L$(PREFIX)/lib")
LDFLAGS += -Wl,-Bstatic -lusb-1.0 -Wl,-Bdynamic -ldl

TARGET = ipwnder42
OBJS = exploit.o usb.o payload_gen.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) $(LDFLAGS) -o $(TARGET)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.o $(TARGET)