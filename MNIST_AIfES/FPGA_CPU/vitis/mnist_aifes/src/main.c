#include <stdint.h>

#include "xparameters.h"
#include "xuartps_hw.h"
#include "aifes_f32_fnn.h"

#define INPUT_SIZE   784
#define OUTPUT_SIZE  10

#define UART_BASEADDR XPAR_XUARTPS_0_BASEADDR

static float input_data[INPUT_SIZE];
static float output_data[OUTPUT_SIZE];

static uint8_t uart_read_byte(void)
{
    return XUartPs_RecvByte(UART_BASEADDR);
}

static void uart_write_byte(uint8_t data)
{
    XUartPs_SendByte(UART_BASEADDR, data);
}

static void receive_image(void)
{
    uint8_t *buffer = (uint8_t *)input_data;

    for (unsigned int i = 0; i < sizeof(input_data); i++)
    {
        buffer[i] = uart_read_byte();
    }
}

static void send_output(void)
{
    for (int i = 0; i < OUTPUT_SIZE; i++)
    {
        float value = output_data[i];
        uart_write_byte((uint8_t)(value * 255.0f));
    }
}

int main(void)
{
    uint8_t error = aifes_f32_fnn_create_model();

    if (error != 0)
    {
        while (1);
    }

    while (uart_read_byte() != 0xAB)
    {
        
    }

    uart_write_byte(0xCD);
    uart_write_byte(0x00);

    while (1)
    {
        receive_image();

        aifes_f32_fnn_inference(input_data, output_data);

        send_output();
    }

    return 0;
}