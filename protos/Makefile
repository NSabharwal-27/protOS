
# --------------------------------------------------
# Project configuration
# --------------------------------------------------

PROJECT_ROOT    := $(CURDIR)
CROSS           ?= aarch64-none-elf
CROSS_SRC       ?= $(HOME)/opt/cross/bin

BUILD_DIR       := $(PROJECT_ROOT)/build
SRC_DIR         := $(PROJECT_ROOT)/src
INC_DIR         := $(PROJECT_ROOT)/include
ARCH_DIR        := $(SRC_DIR)/arm64
DEV_DIR         := $(SRC_DIR)/dev

# --------------------------------------------------
# Toolchain
# --------------------------------------------------

CC              := $(CROSS_SRC)/$(CROSS)-gcc
AS              := $(CROSS_SRC)/$(CROSS)-as
LD              := $(CROSS_SRC)/$(CROSS)-ld
RE              := $(CROSS_SRC)/$(CROSS)-readelf

# --------------------------------------------------
# Build configuration
# --------------------------------------------------

TARGET          := $(BUILD_DIR)/protos.elf
LINKER_SCRIPT   := $(ARCH_DIR)/boot/linker.ld

CCFLAGS         ?= -ffreestanding -nostdlib
ASFLAGS         ?=

CCFLAGS         += -I$(INC_DIR)
LDFLAGS         += -T$(LINKER_SCRIPT) -nostdlib

# --------------------------------------------------
# Source and object files
# --------------------------------------------------

C_SRCS          := $(shell find $(SRC_DIR) -type f -name '*.c')
ASM_SRCS        := $(shell find $(SRC_DIR) -type f -name '*.S')

C_OBJS          := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(C_SRCS))
ASM_OBJS        := $(patsubst $(SRC_DIR)/%.S,$(BUILD_DIR)/%.o,$(ASM_SRCS))

OBJS            := $(C_OBJS) $(ASM_OBJS)
DEPS            := $(OBJS:.o=.d)

# --------------------------------------------------
# Build rules
# --------------------------------------------------

all: $(TARGET)

$(TARGET): $(OBJS) $(LINKER_SCRIPT)
	$(CC) $(LDFLAGS) -o $@ $(OBJS)

# Compile C files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CCFLAGS) -c $< -o $@

# Assemble preprocessed assembly files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.S
	@mkdir -p $(dir $@)
	$(CC) $(CCFLAGS) $(ASFLAGS) -c $< -o $@

# Include automatically generated header dependencies
-include $(DEPS)

# --------------------------------------------------
# Utilities
# --------------------------------------------------

run: $(TARGET)
	qemu-system-aarch64 \
		-machine virt \
		-cpu cortex-a57 \
		-nographic \
		-kernel $(TARGET) \
		-d int -D qemu.log -no-reboot

gdb: $(TARGET)
	qemu-system-aarch64 \
		-machine virt \
		-cpu cortex-a57 \
		-nographic \
		-s -S \
		-kernel $(TARGET)

sym: $(TARGET)
	$(RE) -s $(TARGET)

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all clean run gdb sym

