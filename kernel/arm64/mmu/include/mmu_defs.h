#ifndef MMU_DEFS_H
#define MMU_DEFS_H

/*
 * consequences of mixing assembly and C together
 */

/* Setting up MAIR */
#define MAIR_SET        0xFF00

/*  System Control */
#define MMU_CTRL        (1 << 0)
#define DC_CTRL         (1 << 2)
#define IC_CTRL         (1 << 12)

/* TCR Setting spec'd in mmu.h */
#define TCR_SETTINGS    0x500803510

#endif
