#include "mmu.h"
#include <stdint.h>

/*-- 4 level page tables --*/
static uint64_t l0_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l1_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l2_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l2_page_dev_t[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));
static uint64_t l3_page_table[PAGE_ENTRIES] __attribute__((aligned(PAGE_SIZE)));

static inline __attribute__((always_inline))
void clear_tables() {
	for (int i = 0; i < PAGE_ENTRIES; i++) {
		l0_page_table[i] = 0;
		l1_page_table[i] = 0;
		l2_page_table[i] = 0;
		l2_page_dev_t[i] = 0;
		l3_page_table[i] = 0;
	}
}

void mmu_init() {

	clear_tables();

	/*
			       --l0_page_table setup-- 
		every entry in l0 covers 512 gigs, setup only the 1st
		entry because not much more than that is needed at this
		time.
	 */
	l0_page_table[0] = ( (uint64_t)l1_page_table | PTE_TABLE | PTE_VALID );	

	/*
				--l1_page_table setup--
		every entry in l1 covers a 1 gig entry, here we set aside
		a gig for kernel and another for our nGnRnE devices i.e. PL011
	*/
	l1_page_table[1] = ( (uint64_t)l2_page_table | PTE_TABLE | PTE_VALID );
	l1_page_table[0] = ( (uint64_t)l2_page_dev_t | PTE_TABLE | PTE_VALID );

	for(uint64_t i = 0; i < PAGE_ENTRIES; i++) {
		uint64_t phys_addr = i * MAP_SIZE;
		l2_page_dev_t[i] = phys_addr | PTE_BLOCK;
	}

	for(uint64_t i = 0; i < PAGE_ENTRIES; i++) {
		uint64_t phys_addr = RAM_OFFSET + i * MAP_SIZE;
		l2_page_table[i] = phys_addr | PTE_TABLE;
	}

	return;
}
