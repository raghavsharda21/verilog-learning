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

- Seven fundamental logic gates using gate-level, dataflow and behavioural modelling.
- Exhaustive verification of all four binary input combinations.

### 02. Half Adder

**Directory:** `2_half_adder/`

- Dataflow modelling and loop-based self-checking testbenches.
- Concatenation, bit widths and case equality.
- Verification: 4/4 test cases passed.

### 03. Full Adder

**Directory:** `3_full_adder/`

- Hierarchical design using two reusable half adders and an OR gate.
- Module instantiation, named port mapping and internal signal connections.
- Verification: 8/8 test cases passed.

### 04. 4-bit Ripple Carry Adder

**Directory:** `4_ripple_carry_adder/`

- Structural design using four reusable full adders.
- Multi-bit vectors, carry propagation and automated pass/fail counting.
- Verification: 512/512 test cases passed.

### 05. 4-bit Adder-Subtractor

**Directory:** `5_adder_subtractor/`

- Combined addition and subtraction using a reusable ripple carry adder.
- Two's complement arithmetic, XOR-controlled operands and replication operator.
- Exhaustive verification covering 512 input combinations.

### 06. Multiplexers and Demultiplexer

**Directory:** `6_mux_demux/`

- 2:1, 4:1 and 8:1 multiplexers and a 1:4 demultiplexer.
- Dataflow, behavioural and structural modelling.
- Variable bit indexing, conditional operators and default assignments.
- Common self-checking testbench for multiple implementations.

### 07. Encoder and Priority Encoder

**Directory:** `7_encoder/`

- Implemented 4:2 binary and priority encoders.
- One-hot encoding, priority logic and valid output signals.
- Explored `case` and `casez` statements with wildcard matching.
- Exhaustive verification of all 16 binary input combinations per design.

### 08. Decoders

**Directory:** `8_decoder/`

- Implemented 2:4 and 3:8 decoders with active-high enable signals.
- Behavioural and dataflow modelling.
- Variable bit indexing, conditional and left shift operators.
- Self-checking testbenches covering all 8 and 16 input combinations respectively.

### 09. Parameterized Magnitude Comparator

**Directory:** `9_comparator/`

- Implemented a configurable-width unsigned magnitude comparator.
- Explored relational operators and parameter overriding.
- Developed a parameterized self-checking testbench.
- Exhaustive verification for 4-bit and 8-bit configurations.

## Project Roadmap

| No. | Project | Status |
| --- | --- | --- |
| 01 | Logic Gates | Completed |
| 02 | Half Adder | Completed |
| 03 | Full Adder | Completed |
| 04 | 4-bit Ripple Carry Adder | Completed |
| 05 | 4-bit Adder-Subtractor | Completed |
| 06 | Multiplexers and Demultiplexer | Completed |
| 07 | Encoder and Priority Encoder | Completed |
| 08 | Decoders | Completed |
| 09 | Magnitude Comparator | Completed |
| 10 | Parity Generator and Checker | Upcoming |

## Verification Approach

- Exhaustive binary input testing.
- Loop-based self-checking testbenches.
- Independent expected-output calculation where applicable.
- Automated pass/fail counting.
- Waveform analysis using GTKWave.

## References

- *Verilog HDL: A Guide to Digital Design and Synthesis* — Samir Palnitkar
- *Digital Design* — M. Morris Mano and Michael D. Ciletti

Continuously updated with new digital designs and RTL projects.
