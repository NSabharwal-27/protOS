#include "include/mmu_defs.h"

.global mmu_settings
.extern mmu_init

//x0 -> points to static uint64_t l0_page_table
//      which is loaded into bss section.
mmu_settings:

	//ensure the mmu is disabled
	//and also the caches
	mrs    x9, sctlr_el1
	bic    x9, x9, #MMU_CTRL        //mmu
	bic    x9, x9, #DC_CTRL         //D-Cache L1-L2 --unified.
	bic    x9, x9, #IC_CTRL         //I-Cache
	msr    sctlr_el1, x9
	isb

	//Find the LoC so we can see what level of cache
	//needs to be cleaned
	mrs    x12, clidr_el1
	ubfx   x13, x12, #24, #3

	//now query and read the cache geometry
	//for L1...
	mov    x11, #0x0
	msr    csselr_el1, x11
	mrs    x4, ccsidr_el1           //x4 now holds the geometry
	isb

	//extract the sets
	mov    x1, #0x0
	ubfx   x2, x1, #32, #24         //x2 now holds the sets

	//extract the line size
	mov    x1, #0x0
	ubfx   x3, x1, #0, #3           //x3 now holds the line size

	//extract the Associativity (ways)
	mov    x1, #0x0
	ubfx   x4, x1, #3, #21          //x4 now holds the associativity 

	/*
	 * So I go to this point and ran the code in gdb just to see what
	 * values I would be getting, just to see everything is eval to 0
	 * turns out qemu virt doesn't do the D/I caches so it's just noop.
	 *
	 * I will leave the code for now because 1 day we will be on real HW.
	 */

	//setup mair_el1
	ldr    x9, =MAIR_SET
	msr    mair_el1, x9

	//setup tcr_el1
	ldr    x10, =TCR_SETTINGS
	msr    tcr_el1, x10

	//setup ttbr0_el1
	msr    ttbr0_el1, x0
	isb

	ret

.global mmu_enable

mmu_enable:

	mrs    x9, sctlr_el1
	orr    x9, x9, #DC_CTRL
	orr    x9, x9, #IC_CTRL
	orr    x9, x9, #MMU_CTRL
	msr    sctlr_el1, x9
	dsb    sy
	isb
	ret
