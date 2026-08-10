# 4-Bit Up Counter using Verilog

## Description

This project implements a 4-bit synchronous up counter using
Verilog HDL.

The counter increments its value by 1 on every positive edge
of the clock.

The counter has:

- Clock input (clk)
- Reset input (reset)
- 4-bit output (Q)

## Working Principle

When reset is active:

```text
Q = 0000