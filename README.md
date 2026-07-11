# Sparse-MAC-Unit
Verilog-based sparsity-aware neural network accelerator that skips redundant MAC operations using zero detection logic. Features an LFSR-based pattern generator, bitmask control, and Artix-7 FPGA implementation, achieving ~40% sparsity with Python-based performance analysis.

Overview

This project implements a Sparsity-Aware Neural Network Accelerator in Verilog HDL that optimizes Multiply-Accumulate (MAC) operations by detecting zero-valued operands and skipping redundant computations. Since MAC operations dominate the computation in neural networks, eliminating unnecessary operations can significantly improve computational efficiency and reduce power consumption.

The design achieves approximately 40% sparsity and has been successfully implemented and validated on an Artix-7 FPGA.


Motivation
Neural networks perform millions to billions of Multiply-Accumulate (MAC) operations during inference. However, due to activation functions such as ReLU and techniques like model pruning, a large percentage of inputs or weights become zero.

In conventional hardware, MAC operations are executed regardless of whether an operand is zero, wasting computation cycles and increasing power consumption.

This project addresses this problem by detecting zero operands before multiplication and skipping unnecessary MAC operations.


Why These Modules?
Pattern Generator (LFSR)

Instead of manually providing inputs, an LFSR (Linear Feedback Shift Register) is used to generate pseudo-random input data. This provides repeatable yet realistic test patterns for evaluating sparsity.

Zero Detection Unit (ZDU)

The ZDU checks whether either the input or weight is zero.
If either operand is zero, multiplication is skipped because the result would also be zero.

Skip Logic

The skip signal disables the MAC operation whenever redundant computation is detected.
This is the core optimization of the project.

Bitmask Generator

A bitmask records which MAC operations are enabled or skipped.
It acts as lightweight control logic and can be extended to larger MAC arrays in future versions.

MAC Unit

The MAC performs

Accumulator = Accumulator + (Data × Weight)

only when the enable signal is active.

This prevents unnecessary switching activity, reducing power consumption.

Sparsity Calculator

The sparsity calculator counts

Total inputs
Zero inputs

and computes

Sparsity (%) =
(Number of Zero Inputs / Total Inputs) × 100

The current implementation achieves approximately 40% sparsity.

FPGA Implementation

The complete design was implemented on an Artix-7 FPGA.

Because the FPGA provides a limited number of LEDs, internal signals were mapped as follows:

LEDs Signal
1	Skip Signal
4	Bitmask
8	Accumulator (Lower 8 bits)
3	Zero Counter

This mapping allows real-time visualization of the accelerator's internal operation.


Repository Structure

Sparsity-Aware-Neural-Network-Accelerator
│
├── README.md
│
├── src/
│   ├── top_smac.v
│   ├── top_fpga.v #only for fpga implementation
│   ├── mac_unit.v
│   ├── zdu.v
│   ├── bitmask_gen.v
│   ├── pattern_gen.v          
│   └── sparsity_calc.v
│
├── testbench/
│   └── tb_smac.v
│
├── constraints/
│   └── fpga_constraints.xdc
│
├── python/
│   ├── sparsity_analysis.py   
│        └── run1.txt
│        └── run2.txt
│        └── run3.txt
│
├── images/
│   ├── architecture.jpeg
│   ├── fpga_setup.png
│   ├── waveform.jpeg
│   ├── sparsity_graph.png
│
└── docs/
    ├── Project_Report.pdf