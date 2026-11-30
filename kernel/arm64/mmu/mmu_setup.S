#include "include/mmu_defs.h"

.global mmu_settings
.extern mmu_init
mmu_settings:

	//ensure the mmu is disabled
	//and also the caches
	mrs    x9, sctlr_el1
	bic    x9, x9, #(1 << 0)        //mmu
	bic    x9, x9, #(1 << 2)        //D-Cache L1-L2 --unified.
	bic    x9, x9, #(1 << 12)       //I-Cache
	msr    sctlr_el1, x9
	isb

	//now query and read the cache geometry


	movz   x9, #0xFF00
	msr    mair_el1, x9
	ret
