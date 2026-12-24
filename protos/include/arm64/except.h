#ifndef EXCEPT_H
#define EXCEPT_H

/*
 * The multiplicand needs to be a multiple of 2,
 * This ensures 16-byte alignment with stack.
 */
#define TRAP_FRAME_SIZE   34 * 8


#ifndef __ASSEMBLER__
#include <stdint.h>
/*
 * This struct lets the handler look at
 * the frame. elr, spsr, esr, can be passed
 * in to the handler directly
 */
struct trap_frame {
	uint64_t regs [34];
	uint64_t sp;
	uint64_t pc;
	uint64_t pstate;
};

/*
 * Handlers in handler.c
 * called by vector.S
 */
void sync_handler(struct trap_frame *frame);
#endif /*__ASSEMBLER__*/


#endif /* EXCEPT_H */
