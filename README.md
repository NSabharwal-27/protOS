# protos

Welcome to my little hobby OS!

The OS is designed on aarch64, for now, no particular reason other then I want to learn that specific architecture.

It currently works with qemu virt, and a (emulated) cortex-a57, because of this I have taken some liberties and skipped some steps.
 
	1. We don't care to enable SMP *yet*
	2. QEMU virt does not emulate D/I caches so skipped some of that
	3. Hardcoding the IPS size in the MMU becaue we already know the CPU can handle 48-bit VA
	4. Hardcoding addresses of RAM and UART in the mmu initialization code.

To use the toolchain simply run make in the 'cross-compiler' directory. Although this will most likely require some tweaks as paths are 

also hardcoded.

To build the OS in the `kernel` directory run `make`. Everything should work assuming the makefile is pointing to the right location of

the toolchain.
