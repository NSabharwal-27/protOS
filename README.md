# protos

Welcome to my little hobby OS!
The OS is designed on aarch64, for now, no particular reason other then I want to learn that specific architecture. \n
It currently works with qemu virt, and a (emulated) cortex-a57, because of this I have taken some liberties and skipped \n
some steps. 
	1. We don't care to enable SMP *yet*
	2. QEMU virt does not emulate D/I caches so skipped some of that
	3. Hardcoding the IPS size in the MMU becaue we already know the CPU can handle 48-bit VA
	4. Hardcoding addresses of RAM and UART in the mmu initialization code. 
