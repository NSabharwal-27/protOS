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

//TODO: add the functionality which cleans the
// D/I cache by VA.

.global mmu_enable
mmu_enable:

	mrs    x9, sctlr_el1
	orr    x9, x9, #DC_CTRL
	orr    x9, x9, #IC_CTRL
	orr    x9, x9, #MMU_CTRL
	msr    sctlr_el1, x9
	isb
	ret
