# Verilog HDL Learning

A collection of digital circuit designs, testbenches and RTL projects focused on developing practical hardware design and verification skills.

## Objectives

- Learn Verilog HDL, RTL design and hierarchical modelling.
- Design combinational and sequential circuits.
- Develop automated verification and debugging skills.
- Build complex digital systems using reusable hardware modules.

## Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave
- Git and GitHub

## Implemented Designs

### 01. Logic Gates

**Directory:** `1_logic_gates/`

- Implemented seven fundamental logic gates using gate-level, dataflow and behavioural modelling.
- Verified all four binary input combinations for each modelling style.

### 02. Half Adder

**Directory:** `2_half_adder/`

- Implemented using dataflow modelling.
- Developed conventional and loop-based self-checking testbenches.
- Explored concatenation, bit widths and case equality.
- Verification: 4/4 test cases passed.

### 03. Full Adder

**Directory:** `3_full_adder/`

- Hierarchical design using two reusable half adders and an OR gate.
- Explored module instantiation, named port mapping and internal signal connections.
- Verification: 8/8 test cases passed.

### 04. 4-bit Ripple Carry Adder

**Directory:** `4_ripple_carry_adder/`

- Structural design using four reusable full adders.
- Explored multi-bit vectors, bit indexing and carry propagation.
- Implemented automated pass/fail counting.
- Verification: 512/512 test cases passed.

## Project Roadmap

| No. | Project | Status |
| --- | --- | --- |
| 01 | Logic Gates | Completed |
| 02 | Half Adder | Completed |
| 03 | Full Adder | Completed |
| 04 | 4-bit Ripple Carry Adder | Completed |

## Verification Approach

- Exhaustive binary input testing.
- Loop-based self-checking testbenches.
- Automatic expected-output calculation and error counting.
- Waveform analysis using GTKWave.

## References

- *Verilog HDL: A Guide to Digital Design and Synthesis* — Samir Palnitkar
- *Digital Design* — M. Morris Mano and Michael D. Ciletti

Continuously updated with new digital designs and RTL projects.
