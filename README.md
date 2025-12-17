FPGA Day 4 – XMAS Word Search

This repository contains my VHDL solution for Advent of Code 2025 – Day 4 (Ceres Search).

The problem is to scan a 2D character grid and count all occurrences of the word XMAS.
Matches are allowed in all directions (horizontal, vertical, diagonal), both forward and backward, and overlapping matches are valid.

Approach

The grid is stored as a fixed 2D array of characters inside the RTL.

The design scans:

each row

each column

all 8 possible directions per cell

Whenever an X is found, the logic checks the next three characters in the selected direction to verify the sequence M-A-S.

One direction is evaluated per clock cycle. After all directions are checked, the logic advances to the next grid cell. When the entire grid has been scanned, the design asserts done and outputs the final count.

RTL Interface

Inputs

clk – system clock

reset_n – active-low reset

start – start scanning

Outputs

done – asserted when scan is complete

total_hits – number of XMAS matches found

Testbench

The testbench:

drives reset and start

waits for the done signal

reports the final value of total_hits

The example grid from the problem statement is used.
Expected result:

XMAS count = 18

Simulation

For a 10×10 grid and 8 directions, the scan requires about 800 clock cycles.
With a 10 ns clock, the simulation should run for at least 8–10 µs to complete.
