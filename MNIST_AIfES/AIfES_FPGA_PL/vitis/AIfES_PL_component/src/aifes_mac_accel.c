

/***************************** Include Files *******************************/
#include "aifes_mac_accel.h"

/************************** Function Definitions ***************************/



#include "aifes_mac_accel.h"
#include "xil_io.h"

#include <stdint.h>
#include <string.h>

#define AIFES_MAC_TIMEOUT 1000000U

static uint32_t float_to_bits(float value)
{
    uint32_t bits;
    memcpy(&bits, &value, sizeof(bits));
    return bits;
}

static float bits_to_float(uint32_t bits)
{
    float value;
    memcpy(&value, &bits, sizeof(value));
    return value;
}

int AIFES_MAC_ACCEL_Compute(
    float a,
    float b,
    float c,
    float *result
)
{
    uint32_t timeout = AIFES_MAC_TIMEOUT;

    if (result == NULL) {
        return -1;
    }

    // Reset START before a new operation
    AIFES_MAC_ACCEL_mWriteReg(
        AIFES_MAC_ACCEL_BASEADDR,
        AIFES_MAC_REG_START,
        0U
    );

    // Write operands
    AIFES_MAC_ACCEL_mWriteReg(
        AIFES_MAC_ACCEL_BASEADDR,
        AIFES_MAC_REG_A,
        float_to_bits(a)
    );

    AIFES_MAC_ACCEL_mWriteReg(
        AIFES_MAC_ACCEL_BASEADDR,
        AIFES_MAC_REG_B,
        float_to_bits(b)
    );

    AIFES_MAC_ACCEL_mWriteReg(
        AIFES_MAC_ACCEL_BASEADDR,
        AIFES_MAC_REG_C,
        float_to_bits(c)
    );

    // Start operation
    AIFES_MAC_ACCEL_mWriteReg(
        AIFES_MAC_ACCEL_BASEADDR,
        AIFES_MAC_REG_START,
        1U
    );

    // Wait until DONE = 1
    while (
        (AIFES_MAC_ACCEL_mReadReg(
            AIFES_MAC_ACCEL_BASEADDR,
            AIFES_MAC_REG_DONE
        ) & 1U) == 0U
    ) {
        if (--timeout == 0U) {
            AIFES_MAC_ACCEL_mWriteReg(
                AIFES_MAC_ACCEL_BASEADDR,
                AIFES_MAC_REG_START,
                0U
            );
            return -2;
        }
    }

    // Read Float32 result
    uint32_t result_bits =
        AIFES_MAC_ACCEL_mReadReg(
            AIFES_MAC_ACCEL_BASEADDR,
            AIFES_MAC_REG_RESULT
        );

    *result = bits_to_float(result_bits);

    // Re-arm controller
    AIFES_MAC_ACCEL_mWriteReg(
        AIFES_MAC_ACCEL_BASEADDR,
        AIFES_MAC_REG_START,
        0U
    );

    return 0;
}
