#ifndef MMU_DEFS_H
#define MMU_DEFS_H

/*
 * consequences of mixing assembly and C together
 */

/* MAIR slots */
#define MAIR_SLOT_0(x)  (x << (8 * 0))    /* MAIR_D_nGnRnE */
#define MAIR_SLOT_1(x)  (x << (8 * 1))    /* MAIR_D_NORMAL */
#define MAIR_SLOT_2(x)  (x << (8 * 2))   /* available */
#define MAIR_SLOT_3(x)  (x << (8 * 3))   /* available */
#define MAIR_SLOT_4(x)  (x << (8 * 4))   /* available */
#define MAIR_SLOT_5(x)  (x << (8 * 5))   /* available */
#define MAIR_SLOT_6(x)  (x << (8 * 6))   /* available */
#define MAIR_SLOT_7(x)  (x << (8 * 7))   /* available */

/* Memory Types for MAIR */
#define MAIR_D_nGnRnE   (0x00) /* slot 0 */
#define MAIR_D_NORMAL   (0xFF) /* slot 1 */

/* Setting up MAIR */
#define MAIR_SET        (MAIR_SLOT_0(MAIR_D_nGnRnE) | MAIR_SLOT_1(MAIR_D_NORMAL))

/*  System Control */
#define MMU_DISABLE     (1 << 0)

#define DC_DISABLE      (1 << 2)
#define IC_DISABLE      (1 << 12)

/* TCR Setting spec'd in mmu.h */
#define TCR_SETTINGS    0x500803510

#endif
