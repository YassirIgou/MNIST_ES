#include <stdint.h>
#include <string.h>

#include "xparameters.h"
#include "xil_printf.h"
#include "aifes_mac_accel.h"

static uint32_t float_to_bits(float value)
{
    uint32_t bits;
    memcpy(&bits, &value, sizeof(bits));
    return bits;
}

static int test_mac(float a, float b, float c, float expected)
{
    float result = 0.0f;

    xil_printf("Calling FPGA IP...\r\n");

    int status = AIFES_MAC_ACCEL_Compute(
        a, b, c, &result
    );

    xil_printf("FPGA returned status = %d\r\n", status);

    if (status != 0)
    {
        xil_printf("ERROR: FPGA MAC failed!\r\n");
        return 0;
    }

    uint32_t actual_bits = float_to_bits(result);
    uint32_t expected_bits = float_to_bits(expected);

    xil_printf("Result   : 0x%08x\r\n",
               (unsigned int)actual_bits);

    xil_printf("Expected : 0x%08x\r\n",
               (unsigned int)expected_bits);

    if (actual_bits == expected_bits)
    {
        xil_printf("TEST PASSED\r\n");
        return 1;
    }

    xil_printf("TEST FAILED\r\n");
    return 0;
}

int main(void)
{
    xil_printf("\r\n");
    xil_printf("============================\r\n");
    xil_printf(" AIFES MAC ACCELERATOR TEST\r\n");
    xil_printf("============================\r\n");

    int passed = 0;

    xil_printf("\r\n[TEST 1] 2*3+4\r\n");
    passed += test_mac(2.0f, 3.0f, 4.0f, 10.0f);

    xil_printf("\r\n[TEST 2] 5*2+1\r\n");
    passed += test_mac(5.0f, 2.0f, 1.0f, 11.0f);

    xil_printf("\r\n[TEST 3] -2*3+4\r\n");
    passed += test_mac(-2.0f, 3.0f, 4.0f, -2.0f);

    xil_printf("\r\n[TEST 4] 0.5*4+1\r\n");
    passed += test_mac(0.5f, 4.0f, 1.0f, 3.0f);

    xil_printf("\r\n============================\r\n");
    xil_printf("TESTS PASSED: %d / 4\r\n", passed);
    xil_printf("============================\r\n");

    while (1)
    {
    }

    return 0;
}
