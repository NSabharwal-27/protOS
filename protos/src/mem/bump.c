#include <mem/memmory.h>
#include <arm64/sections.h>
#include <dev/uart/uart.h>

static char *bump_ptr;

void heap_init(void) {
	bump_ptr = __heap_start;
}

void kmalloc(size_t size) {
	if (size == 0) {
		return;
	}

	if (bump_ptr + size > __heap_end) {
		kprintf("[heap] malloc past __heap_end\n");
		return;
	}

	bump_ptr += size;
	return;
}
