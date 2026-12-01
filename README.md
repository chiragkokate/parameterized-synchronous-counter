# Parameterized Synchronous Up Counter

## 1. Project Overview

This project implements a parameterized 4-bit synchronous binary up-counter using Verilog HDL.

The counter increments its value on every positive edge of the clock when the enable signal is HIGH.

It supports:
- Synchronous active-HIGH reset
- Enable-controlled counting
- Hold functionality
- Automatic overflow and wraparound

The design is simulated using Icarus Verilog, verified using a self-checking testbench, inspected using GTKWave, and synthesized using Yosys.

## 2. Features

- Parameterized counter width.
- Positive-edge-triggered operation.
- Synchronous active-HIGH reset.
- Enable-controlled counting.
- Hold functionality when enable is LOW.
- Automatic overflow and wraparound.
- Self-checking testbench.

## 3. Design Specifications

**Default Counter Width:** 4 bits

**Clock:** Positive edge triggered (posedge)

**Reset:** Synchronous active-HIGH

**Enable:** Active-HIGH

**Counting Direction:** Up counter

**Counting Range:** 0 to 15

**Total Number of States:** 16

For an N-bit counter, the total number of possible states is:

Number of states = 2^N

For a 4-bit counter:

2^4 = 16 states

Binary counting sequence:

0000 -> 0001 -> 0010 -> 0011 -> 0100
0101 -> 0110 -> 0111 -> 1000 -> 1001
1010 -> 1011 -> 1100 -> 1101 -> 1110
1111 -> 0000 (Overflow)

## 4. RTL Architecture

The counter is implemented using positive-edge-triggered sequential logic.

The design follows this priority:

1. If reset is HIGH, the counter becomes zero.
2. Else, if enable is HIGH, the counter increments by one.
3. Otherwise, the counter retains its previous value.

The counter uses a common clock signal, making it a synchronous counter.

## 5. Module Interface

**Inputs:**

- clk: Clock input.
- rst: Synchronous active-HIGH reset.
- en: Enable signal.

**Output:**

- count: N-bit counter output.

**Parameter:**

- WIDTH: Defines the counter width. Default value is 4.

## 6. Verification and Testbench

The design was verified using a self-checking Verilog testbench.

The following test cases were performed:

**Test 1: Reset Test**

Checks whether the counter becomes zero when reset is HIGH.

Result: PASS

**Test 2: Enable Test**

Checks whether the counter increments when enable is HIGH.

Result: PASS

**Test 3: Hold Test**

Checks whether the counter retains its previous value when enable is LOW.

Result: PASS

**Test 4: Overflow Test**

Checks whether the 4-bit counter wraps from 15 back to 0.

Result: PASS

**Test 5: Reset Priority Test**

Checks whether reset takes priority over the enable signal.

Result: PASS

**Final Verification Result: 5/5 TEST CASES PASSED**

## 7. Simulation

Simulation was performed using Icarus Verilog.

**Compilation Command:**

iverilog -g2012 -Wall -s tb_counter -o sim/tb_counter.out rtl/counter.v tb/tb_counter.v

**Simulation Command:**

vvp sim/tb_counter.out

The simulation generated a VCD waveform file.

Waveform file: sim/counter.vcd

The waveform was inspected using GTKWave.

**GTKWave Command:**

gtkwave sim/counter.vcd

The following signals were observed:

- clk
- rst
- en
- count

The waveform verified the reset, counting, hold and overflow behaviour.

## 8. Synthesis Using Yosys

RTL synthesis was performed using Yosys.

**Synthesis Command:**

yosys -p "read_verilog rtl/counter.v; synth -top counter; stat; write_verilog synth/counter_netlist.v"

**Synthesis Results:**

Total Generic Cells: 21

Positive-edge D Flip-Flops: 4

Multiplexers: 3

ANDNOT Cells: 5

NAND Cells: 1

NOT Cells: 4

XOR Cells: 2

XNOR Cells: 2

Yosys reported zero synthesis problems.

Note: These are generic synthesis statistics and not technology-mapped standard-cell area results.

## 9. Tools and Technologies Used

- Verilog HDL
- Icarus Verilog 11.0
- GTKWave 3.3.104
- Yosys 0.9
- Ubuntu 22.04 LTS
- WSL2
- Git and GitHub

## 10. Project Directory Structure

counter/

    rtl/
        counter.v

    tb/
        tb_counter.v

    sim/
        counter.vcd

    synth/
        counter_netlist.v

    README.md
    .gitignore

## 11. Learning Outcomes

Through this project, I gained practical experience with:

- Synchronous sequential logic.
- Positive-edge-triggered flip-flops.
- Parameterized Verilog RTL design.
- Counter architecture and binary counting.
- Self-checking testbench development.
- Functional simulation using Icarus Verilog.
- Waveform analysis using GTKWave.
- RTL synthesis using Yosys.
- Understanding synthesized hardware statistics.

## 12. Project Status

RTL Design: Completed

Functional Verification: Passed

Simulation: Completed

Waveform Analysis: Completed

RTL Synthesis: Completed

Documentation: Completed

GitHub Publication: Pending

---

**Project 01: Parameterized Synchronous Up Counter**

Designed and verified using Verilog HDL.
