import serial
import numpy as np
import time

PORT = "COM41"
BAUDRATE = 115200
UART_TIMEOUT = 1
INFERENCE_TIMEOUT = 120


def synchronise_UART(serial_port):
    while True:
        serial_port.write(b"\xAB")
        serial_port.flush()
        ret = serial_port.read(1)
        if ret == b"\xCD":
            status = serial_port.read(1)
            if len(status) != 1:
                raise TimeoutError("Octet de statut UART manquant après CD")
            if status != b"\x00":
                raise RuntimeError(f"Statut de synchronisation incorrect : {status.hex()}")
            break


def send_inputs_to_STM32(inputs, serial_port):
    inputs = np.asarray(inputs, dtype="<f4").reshape(-1)
    if inputs.size != 784:
        raise ValueError(f"784 entrées attendues, reçu {inputs.size}")
    serial_port.write(inputs.tobytes())
    serial_port.flush()


def read_output_from_STM32(serial_port):
    output = bytearray()
    deadline = time.monotonic() + INFERENCE_TIMEOUT
    while len(output) < 10:
        if time.monotonic() >= deadline:
            raise TimeoutError(
                f"Réponse incomplète : {len(output)}/10 octets après "
                f"{INFERENCE_TIMEOUT} secondes"
            )
        output.extend(serial_port.read(10 - len(output)))
    return [int(out) / 255 for out in output]


def evaluate_model_on_STM32(iterations, serial_port):
    if iterations <= 0:
        return 0.0
    if iterations > len(X_test) or iterations > len(Y_test):
        raise ValueError("Nombre d'itérations supérieur au nombre d'images disponibles")

    accuracy = 0.0
    for i in range(iterations):
        print(f"----- Iteration {i+1} -----")
        send_inputs_to_STM32(X_test[i], serial_port)
        try:
            output = read_output_from_STM32(serial_port)
        except TimeoutError as exc:
            print(f"Erreur à l'itération {i+1} : {exc}")
            print("Arrêt : vérifier le calcul MAC FPGA et l'état de la carte.")
            raise

        if np.argmax(output) == np.argmax(Y_test[i]):
            accuracy += 1 / iterations

        print(f"   Expected output: {Y_test[i]}")
        print(f"   Received output: {output}")
        print(f"----------------------- Accuracy: {accuracy:.2f}\n")
    return accuracy


if __name__ == '__main__':
    X_test = np.load("MNIST_xtest_NN_C2_16_10.npy")
    Y_test = np.load("MNIST_ytest_NN_C2_16_10.npy")

    with serial.Serial(PORT, BAUDRATE, timeout=UART_TIMEOUT) as ser:
        print("Synchronising...")
        synchronise_UART(ser)
        print("Synchronised")

        print("Evaluating model on ZedBoard...")
        accuracy = evaluate_model_on_STM32(100, ser)
        print(f"Final accuracy: {accuracy:.2f}")
