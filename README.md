# UART Transmitter and Receiver (Verilog)

A compact, parameterized UART learning implementation containing separate transmitter and receiver modules.

## Features
- 8-bit data
- One start bit and one stop bit
- LSB-first transmission
- Configurable clocks per bit using `CLKS_PER_BIT`
- TX busy and one-cycle TX done indicators
- RX valid indicator
- Loopback testbench

## Files
- `uart.v` — UART TX and RX RTL
- `tb_uart.v` — loopback testbench

## Run with Icarus Verilog
```bash
iverilog -g2012 -o uart_sim uart.v tb_uart.v
vvp uart_sim
gtkwave uart.vcd
```

The testbench sends `8'hA5` from TX to RX through a direct loopback connection. Run the simulation locally and inspect the actual output and waveform before reporting verification results.

## Scope
This is an educational UART implementation, not a complete production UART IP. It uses a simplified receiver without a synchronizer, configurable parity, framing-error reporting, FIFO buffering, or fractional baud-rate generation. The receiver timing assumes the transmitter and receiver use matching `CLKS_PER_BIT` values. Review and extend it before hardware deployment.
