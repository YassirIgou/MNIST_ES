#include <stdint.h>

#include "xparameters.h"
#include "xuartps.h"
#include "xuartps_hw.h"
#include "aifes_f32_fnn.h"

#define INPUT_SIZE   784
#define OUTPUT_SIZE  10

#define UART_BASEADDR XPAR_XUARTPS_0_BASEADDR
#define UART_BAUDRATE 115200

static XUartPs Uart;

static float input_data[INPUT_SIZE];
static float output_data[OUTPUT_SIZE];

int main(void)
{
    XUartPs_Config *Config;

    Config = XUartPs_LookupConfig(UART_BASEADDR);

    if (Config == NULL)
    {
        while (1);
    }

    if (XUartPs_CfgInitialize(
            &Uart,
            Config,
            Config->BaseAddress) != XST_SUCCESS)
    {
        while (1);
    }

    if (XUartPs_SetBaudRate(
            &Uart,
            UART_BAUDRATE) != XST_SUCCESS)
    {
        while (1);
    }

    uint8_t error = aifes_f32_fnn_create_model();

    if (error != 0)
    {
        while (1);
    }

    while (XUartPs_RecvByte(UART_BASEADDR) != 0xAB)
    {
    }

    while (XUartPs_IsReceiveData(UART_BASEADDR))
    {
        (void)XUartPs_RecvByte(UART_BASEADDR);
    }

    XUartPs_SendByte(UART_BASEADDR, 0xCD);
    XUartPs_SendByte(UART_BASEADDR, 0x00);

    while (1)
    {
        uint8_t *buffer = (uint8_t *)input_data;

        for (unsigned int i = 0;
             i < sizeof(input_data);
             i++)
        {
            buffer[i] = XUartPs_RecvByte(UART_BASEADDR);
        }

        aifes_f32_fnn_inference(input_data,output_data);

        for (int i = 0; i < OUTPUT_SIZE; i++)
        {
            float value = output_data[i];

            uint8_t result = (uint8_t)(value * 255.0f);

            XUartPs_SendByte(UART_BASEADDR,result);
        }

        while (XUartPs_IsSending(&Uart))
        {
        }
    }

    return 0;
}
