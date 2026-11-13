
#ifndef AIFES_MAC_ACCEL_H
#define AIFES_MAC_ACCEL_H


/****************** Include Files ********************/
#include "xil_types.h"
#include "xstatus.h"

#define AIFES_MAC_ACCEL_S00_AXI_SLV_REG0_OFFSET 0
#define AIFES_MAC_ACCEL_S00_AXI_SLV_REG1_OFFSET 4
#define AIFES_MAC_ACCEL_S00_AXI_SLV_REG2_OFFSET 8
#define AIFES_MAC_ACCEL_S00_AXI_SLV_REG3_OFFSET 12
#define AIFES_MAC_ACCEL_S00_AXI_SLV_REG4_OFFSET 16
#define AIFES_MAC_ACCEL_S00_AXI_SLV_REG5_OFFSET 20


/**************************** Type Definitions *****************************/
/**
 *
 * Write a value to a AIFES_MAC_ACCEL register. A 32 bit write is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is written.
 *
 * @param   BaseAddress is the base address of the AIFES_MAC_ACCELdevice.
 * @param   RegOffset is the register offset from the base to write to.
 * @param   Data is the data written to the register.
 *
 * @return  None.
 *
 * @note
 * C-style signature:
 * 	void AIFES_MAC_ACCEL_mWriteReg(u32 BaseAddress, unsigned RegOffset, u32 Data)
 *
 */
#define AIFES_MAC_ACCEL_mWriteReg(BaseAddress, RegOffset, Data) \
  	Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))

/**
 *
 * Read a value from a AIFES_MAC_ACCEL register. A 32 bit read is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is read from the register. The most significant data
 * will be read as 0.
 *
 * @param   BaseAddress is the base address of the AIFES_MAC_ACCEL device.
 * @param   RegOffset is the register offset from the base to write to.
 *
 * @return  Data is the data from the register.
 *
 * @note
 * C-style signature:
 * 	u32 AIFES_MAC_ACCEL_mReadReg(u32 BaseAddress, unsigned RegOffset)
 *
 */
#define AIFES_MAC_ACCEL_mReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))

/************************** Function Prototypes ****************************/
/**
 *
 * Run a self-test on the driver/device. Note this may be a destructive test if
 * resets of the device are performed.
 *
 * If the hardware system is not built correctly, this function may never
 * return to the caller.
 *
 * @param   baseaddr_p is the base address of the AIFES_MAC_ACCEL instance to be worked on.
 *
 * @return
 *
 *    - XST_SUCCESS   if all self-test code passed
 *    - XST_FAILURE   if any self-test code failed
 *
 * @note    Caching must be turned off for this function to work.
 * @note    Self test may fail if data memory and device are not on the same bus.
 *
 */
XStatus AIFES_MAC_ACCEL_Reg_SelfTest(void * baseaddr_p);

#define AIFES_MAC_ACCEL_BASEADDR 0x43C00000U

#define AIFES_MAC_REG_A       AIFES_MAC_ACCEL_S00_AXI_SLV_REG0_OFFSET
#define AIFES_MAC_REG_B       AIFES_MAC_ACCEL_S00_AXI_SLV_REG1_OFFSET
#define AIFES_MAC_REG_C       AIFES_MAC_ACCEL_S00_AXI_SLV_REG2_OFFSET
#define AIFES_MAC_REG_RESULT  AIFES_MAC_ACCEL_S00_AXI_SLV_REG3_OFFSET
#define AIFES_MAC_REG_START   AIFES_MAC_ACCEL_S00_AXI_SLV_REG4_OFFSET
#define AIFES_MAC_REG_DONE    AIFES_MAC_ACCEL_S00_AXI_SLV_REG5_OFFSET

int AIFES_MAC_ACCEL_Compute(
    float a,
    float b,
    float c,
    float *result
);

#endif // AIFES_MAC_ACCEL_H
