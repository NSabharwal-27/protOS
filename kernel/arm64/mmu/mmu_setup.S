#include "include/mmu_defs.h"

.global mmu_settings
.extern mmu_init

//x0 -> points to static uint64_t l0_page_table
//      which is loaded into bss section.
mmu_settings:

	//ensure the mmu is disabled
	//and also the caches
	mrs    x9, sctlr_el1
	bic    x9, x9, #MMU_DISABLE        //mmu
	bic    x9, x9, #DC_DISABLE         //D-Cache L1-L2 --unified.
	bic    x9, x9, #IC_DISABLE         //I-Cache
	msr    sctlr_el1, x9
	isb

	//now query and read the cache geometry
	//skip for now...

	//setup mair_el1
	movz   x9, #0xFF00
	msr    mair_el1, x9

	//setup tcr_el1
	ldr    x9, =TCR_SETTINGS
	msr    tcr_el1, x9

	//setup ttbro_el1
	msr    ttbr0_el1, x0
	isb

	ret
