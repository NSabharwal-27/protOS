#include <stdint.h>
#include <dev/uart/uart.h>
#include <arm64/mmu.h>
#include <stddef.h>
#include <mem/memmory.h>

void kmain(void) {
	mmu_init();
	uart_init();

	kprintf("Hello World!\n");
	kprintf("Initializing Heap...\n");

	heap_init();
	kprintf("Heap initialized\n");

	while(1);
}
