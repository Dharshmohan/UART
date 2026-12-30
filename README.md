# UART TX and RX using Verilog

This project implements a basic UART transmitter and receiver using Verilog.

## Features
- 8-bit data transmission
- UART Transmitter (TX)
- UART Receiver (RX)
- Start and stop bits
- TX-RX loopback testing
- Verilator simulation
- GTKWave waveform verification

## Simulation Result
Transmitted data: 10100101
Received data: 10100101

Loopback test: PASS

## Files
- tx_design.v - UART Transmitter
- rx_design.v - UART Receiver
- tx_testbench.v - Transmitter testbench
- rx_testbench.v - Receiver testbench
- loopback_tb.v - TX-RX loopback testbench

## Note
This is a basic UART implementation. Each bit is transmitted in one clock cycle without a baud-rate divider.
