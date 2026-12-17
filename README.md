# Verilog HDL Learning

A collection of digital circuit designs, testbenches and RTL projects developed as part of my Verilog HDL learning journey.

## Objectives

- Develop a strong understanding of Verilog HDL.
- Design combinational and sequential circuits.
- Learn RTL design and hierarchical modelling.
- Develop automated hardware verification techniques.
- Develop independent hardware design and debugging skills.
- Build progressively complex digital systems using reusable modules.

## Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave
- Git and GitHub

## Implemented Designs

### 01. Logic Gates

**Directory:** `1_logic_gates/`

Implementation of seven fundamental logic gates:

- AND
- OR
- NOT
- NAND
- NOR
- XOR
- XNOR

All seven gates are implemented using three modelling styles:

- Gate-level modelling
- Dataflow modelling
- Behavioural modelling

The designs have been simulated and verified for all four binary input combinations using Icarus Verilog and GTKWave.

### 02. Half Adder

**Directory:** `2_half_adder/`

Implementation of a half adder using dataflow modelling.

**Verification methods:**

- Conventional testbench with manual input generation.
- Waveform verification using GTKWave.
- Self-checking testbench using conditional statements.
- Loop-based self-checking testbench with automatic expected-output calculation.

**Concepts covered:**

- Concatenation and bit-width handling.
- Logical and bitwise operators.
- Conditional statements.
- For loops.
- Case equality operators.
- Automated functional verification.

All four binary input combinations have been successfully verified.

### 03. Full Adder

**Directory:** `3_full_adder/`

Implementation of a full adder using hierarchical modelling by connecting two reusable half-adder modules and an OR gate.

**Design approach:**

- First half adder adds the two primary inputs.
- Second half adder adds the intermediate sum and carry-in.
- An OR gate combines the intermediate carry signals to produce the final carry-out.

**Concepts covered:**

- Hierarchical and structural modelling.
- Multiple module instantiation.
- Named port mapping.
- Internal wire connections.
- Module reusability.
- Compilation of dependent modules across directories.
- Combining structural and gate-level modelling.

**Verification methods:**

- Loop-based self-checking testbench.
- Automatic expected-output calculation.
- Exhaustive testing of all eight binary input combinations.
- Waveform analysis using GTKWave.

All eight test cases passed successfully.

## Project Roadmap

| No. | Project | Status |
| --- | --- | --- |
| 01 | Logic Gates | Completed |
| 02 | Half Adder | Completed |
| 03 | Full Adder | Completed |
| 04 | 4-bit Ripple Carry Adder | In Progress |

## Verification Approach

Each design is verified using appropriate simulation and testing techniques, including:

- Exhaustive input testing for small combinational circuits.
- Waveform analysis using GTKWave.
- Self-checking testbenches.
- Automated input generation using loops.
- Comparison of actual and expected outputs.
- Hierarchical design verification.

## References

- *Verilog HDL: A Guide to Digital Design and Synthesis* — Samir Palnitkar
- *Digital Design* — M. Morris Mano and Michael D. Ciletti

This repository is continuously updated as I progress through Verilog HDL, RTL design, digital hardware architecture and functional verification.
