#include <stdint.h>
#include "dev/uart/uart.h"
#include "arm64/mmu/include/mmu.h"

void kmain(void) {
	mmu_init();
	uart_init();

	kprintf("Hello World!\n");

	while(1);
}
