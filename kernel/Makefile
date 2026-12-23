# Custom cross compilers that we built using the cross-compiler script
# The location of these is setup in that script so adjust as necessary.

CROSS		?= aarch64-none-elf
CROSS_SRC	?= ~/opt/cross/bin

CC = $(CROSS_SRC)/$(CROSS)-gcc
AS = $(CROSS_SRC)/$(CROSS)-as
LD = $(CROSS_SRC)/$(CROSS)-ld
RE = $(CROSS_SRC)/$(CROSS)-readelf

ARCHDIR ?= ./arm64

TARGET := protos

CCFLAGS ?= -ffreestanding -nostdlib
LDFLAGS ?= -T$(ARCHDIR)

# TODO:
# Seperate each of the commands for seperate rules too, maybe?
# This needs to be cleaner, need to figure out how.
all:
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/boot/boot.S -o boot.o
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/mmu/mmu.c -o mmu.o
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/mmu/mmu_setup.S -o mmu_set.o
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/except/vector.S -o vector.o
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/except/handler.c -o handler.o
	$(CC) $(CCFLAGS) -c protos.c -o protos.o
	$(CC) $(CCFLAGS) -c ./dev/uart/uart.c -o uart.o
	$(LD) -nostdlib $(LDFLAGS)/boot/linker.ld boot.o vector.o handler.o mmu.o \
		mmu_set.o uart.o protos.o -o $(TARGET)

clean:
	rm -f *.o *.elf *.log protos

debug:
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/boot/boot.S -o boot.o
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/mmu/mmu.c -o mmu.o
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/mmu/mmu_setup.S -o mmu_set.o
	$(CC) $(CCFLAGS) -c $(ARCHDIR)/except/vector.S -o vector.o
	$(CC) $(CCFLAGS) -c ./dev/uart/uart.c -o uart.o
	$(CC) $(CCFLAGS) -c ./protos.c -o protos.o
	$(LD) -nostdlib $(LDFLAGS)/boot/linker.ld boot.o vector.o mmu.o \
		mmu_set.o uart.o protos.o -o $(TARGET)

run:$(TARGET)
	qemu-system-aarch64 \
	-machine virt \
	-cpu cortex-a57 \
	-nographic \
	-kernel $(TARGET) \
	-d int -D qemu.log -no-reboot

gdb:$(TARGET)
	qemu-system-aarch64 \
	-machine virt \
	-cpu cortex-a57 \
	-nographic \
	-s -S \
	-kernel $(TARGET)

sym:$(TARGET)
	$(RE) -s $(TARGET)

.PHONY: all clean run sym
