#ifndef EXCEPT_H
#define EXCEPT_H

#ifndef __ASEMBLER__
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
#endif /*__ASSEMBLER__*/

/*
 * Handlers in handler.c
 * called by vector.S
 */
void sync_handler(void);

#endif /* EXCEPT_H */
