#ifndef SECTIONS_H
#define SECTIONS_H

/*
 * This file contains the symbols from the linker script for each
 * section defined in linker.ld.
 */


/*-- linker symbols for section permission mappings --*/
extern char __text_start[];
extern char __text_end[];
extern char __data_start[];
extern char __data_end[];
extern char __rodata_start[];
extern char __rodata_end[];
extern char __bss_start[];
extern char __bss_end[];
extern char __stack_top[];
extern char __stack_end[];
extern char __heap_start[];
extern char __heap_end[];

#endif /* SECTIONS_H */
