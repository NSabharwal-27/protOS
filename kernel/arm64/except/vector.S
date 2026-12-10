
.macro vector_entry label
	.balign 128
	b \label
.endm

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
	b .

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

lower_el_a32_sync:
	b .

lower_el_a32_irq:
	b .

lower_el_a32_fiq:
	b .

lower_el_a32_serr:
	b .
