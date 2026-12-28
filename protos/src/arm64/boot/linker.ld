ENTRY(_start)
SECTIONS {
	/* RAM starts at 0x4000_0000 */
	. = 0x40000000;

	/*
	 * This is news to me, on AARCH64 the registers are
	 * 64 bits, but the instructions themselves are 32 bits
	 * Which really threw me for a loop but wtv.
	 */
	. = ALIGN(4);
	.text : {
		__text_start = .;
		*(.text.boot)
		*(.text .text.*)
		__text_end = .;
	}

	. = ALIGN(4096);
	.data : {
		__data_start = .;
		*(.data)
		__data_end = .;
	}

	. = ALIGN(4096);
	.rodata : {
		__rodata_start = .;
		*(.rodata .rodata.*)
		__rodata_end = .;
	}

	/* 
	 * We align BSS to the largest thing placed
	 * in the section. In our case, the page tables.
	 */
	. = ALIGN(4096);
	.bss : {
		__bss_start = .;
		*(.bss .bss.*)
		*(COMMON)
		. = ALIGN(8);
		__bss_end = .;
	}

	/* Align the stack, 16-byte alignment */
	. = ALIGN(16);

	/* 
	 * Reserve 16KB for the stack, we already
	 * aligned it.
	 */
	.stack : {
		__stack_end = .;
		. += 0x4000;
		__stack_top = .;
	}

	. = ALIGN(16);
	/*
	 * Reserve 1MB for the heap.
	 * Heap grows UP, stack grows DOWN.
	 */
	.heap : {
		__heap_start = .;
		. += 0x100000;
		__heap_end = .;
	}

}
