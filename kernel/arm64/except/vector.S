#include "include/except.h"
/*
 * This needs to be aligned on
 * a 16-byte boundary, luckily we
 * have 272 bytes which is 16-byte
 * aligned
 */
#define TRAP_FRAME_SIZE   34 * 8

/*
 * Every vector has the same interface
 * into the handler.
 */
.macro vector_entry label
	.balign 128
	b \label
.endm

/*
 * ARMv8 interrupt handling requires
 * saving all gp regs prior to handling
 * the exception. We also want some
 * additional registers for doing some
 * exception handling.
 */
.macro store_regs
	sub     sp, sp,    #TRAP_FRAME_SIZE
	stp     x0, x1,   [sp, #16 * 0]
	stp     x2, x3,   [sp, #16 * 1]
	stp     x4, x5,   [sp, #16 * 2]
	stp     x6, x7,   [sp, #16 * 3]
	stp     x8, x9,   [sp, #16 * 4]
	stp     x10, x11, [sp, #16 * 5]
	stp     x12, x13, [sp, #16 * 6]
	stp     x14, x15, [sp, #16 * 7]
	stp     x16, x17, [sp, #16 * 8]
	stp     x18, x19, [sp, #16 * 9]
	stp     x20, x21, [sp, #16 * 10]
	stp     x22, x23, [sp, #16 * 11]
	stp     x24, x25, [sp, #16 * 12]
	stp     x26, x27, [sp, #16 * 13]
	stp     x28, x29, [sp, #16 * 14]
	// select 3 gp regs to clobber
	mrs     x20, sp_el0
	mrs     x21, elr_el1
	mrs     x21, spsr_el1
	stp     x30, x20, [sp, #16 * 15]
	stp     x21, x22, [sp, #16 * 16]
.endm

.macro restore_regs
	ldp    x0, x1,    [sp, #16 * 0]
	ldp    x2, x3,    [sp, #16 * 1]
	ldp    x4, x5,    [sp, #16 * 2]
	ldp    x6, x7,    [sp, #16 * 3]
	ldp    x8, x9,    [sp, #16 * 4]
	ldp    x10, x11,  [sp, #16 * 5]
	ldp    x12, x13,  [sp, #16 * 6]
	ldp    x14, x15,  [sp, #16 * 7]
	ldp    x16, x17,  [sp, #16 * 8]
	ldp    x18, x19,  [sp, #16 * 9]
	ldp    x20, x21,  [sp, #16 * 10]
	ldp    x22, x23,  [sp, #16 * 11]
	ldp    x24, x25,  [sp, #16 * 12]
	ldp    x26, x27,  [sp, #16 * 13]
	ldp    x28, x29,  [sp, #16 * 14]
.endm


/*
 * 2KB aligned vector table.
 * This gets installed in startup
 * to vbar_el1.
 */
.section .text.vector, "ax"
.global vector_table
.balign 2048
vector_table:
	/*
	 * Exception from the current EL
	 * while using sp_el0
	 */
	vector_entry curr_el_sp0_sync
	vector_entry curr_el_sp0_irq
	vector_entry curr_el_sp0_fiq
	vector_entry curr_el_sp0_serr

	/*
	 * Exceptions from the current EL
	 * while using sp_elx
	 */
	vector_entry curr_el_spx_sync
	vector_entry curr_el_spx_irq
	vector_entry curr_el_spx_fiq
	vector_entry curr_el_spx_serr

	/*
	 * Exceptions from a lower EL
	 * and at least one lower is AARCH64
	 */
	vector_entry lower_el_a64_sync
	vector_entry lower_el_a64_irq
	vector_entry lower_el_a64_fiq
	vector_entry lower_el_a64_serr

	/*
	 * Exception from a lower EL
	 * and all EL's are AARCH32
	 */
	vector_entry lower_el_a32_sync
	vector_entry lower_el_a32_irq
	vector_entry lower_el_a32_fiq
	vector_entry lower_el_a32_serr

//place holders for now
curr_el_sp0_sync:
	store_regs
	b        sync_handler
	restore_regs 

curr_el_sp0_irq:
	b .

curr_el_sp0_fiq:
	b .

curr_el_sp0_serr:
	b .

curr_el_spx_sync:
	b .

curr_el_spx_irq:
	b .

curr_el_spx_fiq:
	b .

curr_el_spx_serr:
	b .

lower_el_a64_sync:
	b .

lower_el_a64_irq:
	b .

lower_el_a64_fiq:
	b .

lower_el_a64_serr:
	b .

// not sure if these will ever be implemented.
lower_el_a32_sync:
	b .

lower_el_a32_irq:
	b .

lower_el_a32_fiq:
	b .

lower_el_a32_serr:
	b .
