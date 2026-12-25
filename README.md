# Verilog HDL Learning

A collection of digital circuit designs, testbenches and RTL projects focused on developing practical hardware design and verification skills.

## Objectives

- Learn Verilog HDL, RTL design and hierarchical modelling.
- Design combinational and sequential circuits.
- Develop automated verification and debugging skills.
- Build scalable and reusable hardware modules.

## Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave
- Git and GitHub

## Implemented Designs

### 01. Logic Gates

**Directory:** [01_logic_gates](./01_logic_gates/)

- Seven fundamental logic gates using gate-level, dataflow and behavioural modelling.
- Exhaustive verification of all four binary input combinations.

### 02. Half Adder

**Directory:** [02_half_adder](./02_half_adder/)

- Dataflow modelling and loop-based self-checking testbenches.
- Concatenation, bit widths and case equality.
- Verification: 4/4 test cases passed.

### 03. Full Adder

**Directory:** [03_full_adder](./03_full_adder/)

- Hierarchical design using two reusable half adders and an OR gate.
- Module instantiation, named port mapping and internal signal connections.
- Verification: 8/8 test cases passed.

### 04. 4-bit Ripple Carry Adder

**Directory:** [04_ripple_carry_adder](./04_ripple_carry_adder/)

- Structural design using four reusable full adders.
- Multi-bit vectors, carry propagation and automated pass/fail counting.
- Verification: 512/512 test cases passed.

### 05. 4-bit Adder-Subtractor

**Directory:** [05_adder_subtractor](./05_adder_subtractor/)

- Combined addition and subtraction using a reusable ripple carry adder.
- Two's complement arithmetic, XOR-controlled operands and replication operator.
- Exhaustive verification covering 512 input combinations.

### 06. Multiplexers and Demultiplexer

**Directory:** [06_mux_demux](./06_mux_demux/)

- 2:1, 4:1 and 8:1 multiplexers and a 1:4 demultiplexer.
- Dataflow, behavioural and structural modelling.
- Variable bit indexing, conditional operators and default assignments.
- Common self-checking testbench for multiple implementations.

### 07. Encoder and Priority Encoder

**Directory:** [07_encoder](./07_encoder/)

- Implemented 4:2 binary and priority encoders.
- One-hot encoding, priority logic and valid output signals.
- Explored `case` and `casez` statements with wildcard matching.
- Exhaustive verification of all 16 binary input combinations per design.

### 08. Decoders

**Directory:** [08_decoder](./08_decoder/)

- Implemented 2:4 and 3:8 decoders with active-high enable signals.
- Behavioural and dataflow modelling.
- Variable bit indexing, conditional and left shift operators.
- Self-checking verification of all 8 and 16 input combinations respectively.

### 09. Parameterized Magnitude Comparator

**Directory:** [09_comparator](./09_comparator/)

- Configurable-width unsigned magnitude comparator.
- Relational operators and parameter overriding.
- Parameterized self-checking testbench.
- Exhaustive verification of 4-bit and 8-bit configurations.

### 10. Parity Generator and Checker

**Directory:** [10_parity](./10_parity/)

- Parameterized even and odd parity generation and checking.
- Configurable parity mode using reduction XOR and XNOR operators.
- Automated single-bit and double-bit error injection using nested loops.
- Demonstrated the limitations of parity-based error detection.
- Verification: 23,552/23,552 test cases passed for 8-bit data.

### 11. Binary and Gray Code Converters

**Directory:** [11_gray_code](./11_gray_code/)

- Implemented parameterized Binary-to-Gray and Gray-to-Binary converters.
- Implemented Gray-to-Binary conversion using both behavioural and generate-based modelling.
- Explored bitwise XOR, shift operators, procedural loops, `generate`, `genvar` and parameter overriding.
- Verified both implementations using a common self-checking testbench.
- Exhaustive verification for 4-bit and 8-bit configurations (272/272 test cases passed).

### 12. Carry Lookahead Adder

**Directory:** [12_carry_lookahead_adder](./12_carry_lookahead_adder/)

- Implemented a 4-bit Carry Lookahead Adder using dataflow modelling.
- Explored carry generation, propagation and reduction AND operators.
- Implemented expanded carry equations to eliminate intermediate carry dependencies.
- Exhaustively verified all 512 input combinations using a self-checking testbench.

### 13. Parameterized Arithmetic Logic Unit (ALU)

**Directory:** [13_alu](13_alu/)

- Implemented a parameterized ALU supporting eight arithmetic, logical and shift operations.
- Implemented Carry, Overflow, Negative and Zero status flags.
- Explored signed arithmetic, sign extension, reduction operators and local parameters.
- Developed a self-checking testbench with independent overflow and borrow verification.
- Exhaustively verified all 524,288 input combinations for the 8-bit configuration.
- 
## Project Roadmap

| No. | Project | Status |
| --- | --- | --- |
| 01 | Logic Gates | Completed |
| 02 | Half Adder | Completed |
| 03 | Full Adder | Completed |
| 04 | Ripple Carry Adder | Completed |
| 05 | Adder-Subtractor | Completed |
| 06 | Multiplexers and Demultiplexer | Completed |
| 07 | Encoder and Priority Encoder | Completed |
| 08 | Decoders | Completed |
| 09 | Parameterized Magnitude Comparator | Completed |
| 10 | Parity Generator and Checker | Completed |
| 11 | Binary and Gray Code Converter | Completed |
| 12 | Carry Lookahead Adder | Completed |
| 13 | Arithmetic Logic Unit | Completed |
| 14 | Flip-Flops | Upcoming |
| 14 | Flip-Flops | Upcoming |
| 15 | Parameterized Registers | Upcoming |
| 16 | Shift Registers | Upcoming |
| 17 | Synchronous Counters | Upcoming |
| 18 | Asynchronous Counters | Upcoming |
| 19 | Finite State Machines (FSM) | Upcoming |
| 20 | Traffic Light Controller | Upcoming |

## Verification Approach

- Exhaustive binary input testing for small combinational circuits.
- Loop-based self-checking testbenches.
- Independent expected-output calculation where applicable.
- Automated pass/fail counting.
- Parameterized verification across different bit widths.
- Error injection and functional validation.
- Waveform analysis using GTKWave.

## Running Simulations

Example using the half adder:

```powershell
cd 02_half_adder
iverilog -o simulation.out half_adder.v tb_half_adder_loop.v
vvp simulation.out
gtkwave half_adder_loop.vcd
