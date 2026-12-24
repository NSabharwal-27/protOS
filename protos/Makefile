# Custom cross compilers that we built using the cross-compiler script
# The location of these is setup in that script so adjust as necessary.

PROJECT_ROOT    = $(pwd)
CROSS           ?= aarch64-none-elf
CROSS_SRC       ?= ~/opt/cross/bin
BUILD_DIR       = $(PROJECT_ROOT)/build
SRC_DIR         = $(PROJECT_ROOT)/src
INC_DIR         = $(PROJECT_ROOT)/include
ARCH_DIR        = $(SRC_DIR)/arm64
DEV_DIR         = $(SRC_DIR)/dev

CC = $(CROSS_SRC)/$(CROSS)-gcc
AS = $(CROSS_SRC)/$(CROSS)-as
LD = $(CROSS_SRC)/$(CROSS)-ld
RE = $(CROSS_SRC)/$(CROSS)-readelf

TARGET := protos

CCFLAGS ?= -ffreestanding -nostdlib -Iinclude
LDFLAGS ?= -T$(ARCHDIR)

all:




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
