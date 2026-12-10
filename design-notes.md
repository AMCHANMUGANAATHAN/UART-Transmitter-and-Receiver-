# Design Notes

## Frame format
The implementation uses an 8-N-1 UART frame:
- Idle line: logic 1
- Start bit: logic 0
- Data: 8 bits, least-significant bit first
- Stop bit: logic 1

## Transmitter
The TX FSM has IDLE, START, DATA, and STOP states. It latches the input byte when `tx_start` is accepted, shifts through the bit positions using an index, and asserts `tx_done` for one clock cycle after the stop interval.

## Receiver
The RX FSM detects a low start level, checks near the middle of the start interval, samples eight data bits at one-bit intervals, and then asserts `rx_valid` after the stop interval.

## Limitations
This is a compact learning implementation. It does not include input synchronizer stages, parity, configurable data width, FIFO buffering, break detection, framing-error flags, or baud-rate mismatch tolerance. The receiver is simplified and should be strengthened and tested for asynchronous input timing before practical use.

## Portfolio transparency
This is a recreated portfolio implementation, not recovered original project source. Do not claim simulation or hardware verification until you have run the testbench or performed the corresponding hardware tests and retained the actual results.
