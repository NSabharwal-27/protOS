#include <arm64/mmu.h>

#define IN_VA_RANGE(x, y)                   ((phys_addr >= x) & (phys_addr <= y))

/*-- linker symbols for section perm mappings -- */
extern char __text_start[];
extern char __text_end[];
extern char __data_start[];
extern char __data_end[];
extern char __rodata_start[];
extern char __rodata_end[];
extern char __bss_start[];
extern char __bss_end[];
extern char __stack_top[];
extern char __stack_end[];

/*-- 4-level page tables --*/
static uint64_t l0_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l1_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l2_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l2_page_dev_t[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l3_page_uart_[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l3_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));

/**
 * Even though we clear the bss section, do this anyways.
 * Peace of mind right?
 */
static inline __attribute__((always_inline))
void clear_tables(void) {
	for (int i = 0; i < PAGE_ENTRIES; i++) {
		l0_page_table[i] = 0;
		l1_page_table[i] = 0;
		l2_page_table[i] = 0;
		l2_page_dev_t[i] = 0;
		l3_page_uart_[i] = 0;
		l3_page_table[i] = 0;
	}
}

/*
 * Set the tables, we make use of 4KiB paging
 */
static void set_tables() {

	uintptr_t text_start = (uintptr_t)__text_start;

	/*
			       --l0_page_table setup--
		every entry in l0 covers 512 gigs, setup only the 1st
		entry because not much more than that is needed at this
		time.
	 */
	l0_page_table[0] = ((uint64_t)l1_page_table | PTE_TABLE | PTE_VALID);

	/*
				--l1_page_table setup--
		every entry in l1 covers a 1 gig entry, here we set aside
		a gig for kernel and another for our nGnRnE devices i.e. PL011
	*/
	l1_page_table[1] = ((uint64_t)l2_page_table | PTE_TABLE | PTE_VALID);
	l1_page_table[0] = ((uint64_t)l2_page_dev_t | PTE_TABLE | PTE_VALID);

	/*
				--l2 page_table setup--
		rinse, repeat, rinse, repeat, rinse, repeat, rinse, repeat.
	*/
	l2_page_table[0] = ((uint64_t)l3_page_table | PTE_TABLE | PTE_VALID);
	l2_page_dev_t[72] = ((uint64_t)l3_page_uart_ | PTE_TABLE | PTE_VALID);

	for(uint64_t i = 0; i < PAGE_ENTRIES; i++) {
		 uint64_t phys_addr = UART_OFFSET + i * MAP_SIZE;
		l3_page_uart_[i] = phys_addr | PTE_TABLE | BLOCK_DEVICE;
	}

	for(uint64_t i = 0; i < PAGE_ENTRIES; i++) {
		uint64_t phys_addr = RAM_OFFSET + i * MAP_SIZE;
		l3_page_table[i] = phys_addr | PTE_TABLE | BLOCK_NORMAL;
		if (IN_VA_RANGE(__text_start, __text_end)) {
			l3_page_table[i] |= AP_NA_RO | PXN_EN | UXN_EN;
		} else if (IN_VA_RANGE(__data_start, __data_end)
				|| IN_VA_RANGE(__bss_start, __bss_end)) {
			l3_page_table[i] |= AP_NA_RW | PXN_EN | UXN_EN;
		} else if (IN_VA_RANGE(__rodata_start, __rodata_end)) {
			l3_page_table[i] |= AP_NA_RO | PXN_EN | UXN_EN;
		} else {
			l3_page_table[i] |= AP_NA_RW | PXN_EN | UXN_EN;
		}
	}
}

/*
 * Common C entry point, bc some parts
 * are done in asm and others in C.
 *
 * set everything up and initialize!
 * TODO: rename? memory_conductor?
 */
void mmu_init(void) {
	clear_tables();
	mmu_settings(l0_page_table);
	set_tables();
	mmu_enable();
	return;
}
