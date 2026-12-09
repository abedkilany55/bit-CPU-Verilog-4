4-bit CPU Design and Verification in Verilog

Project Overview

A 4-bit CPU designed and verified using Verilog. This project demonstrates digital logic design, RTL development, computer architecture, functional verification, FPGA synthesis, and place and route.

CPU Architecture
![CPU RTL Architecture](cpu_architecture.png)
* 4-bit Arithmetic Logic Unit (ALU)


* Control Unit
* Register File
* Program Counter
* 12-bit Instruction Memory
* Data Memory
* Memory-Mapped GPIO
* Simple Bus and Address Decoder
* CPU Top-Level Integration
## ALU RTL Schematic

![ALU RTL Schematic](alu_schematic.png)

Instruction Set

Opcode	Instruction	Description
0000	ADD	Addition
0001	SUB	Subtraction
0010	LOAD	Read data from memory or GPIO
0011	STORE	Write data to memory or GPIO
0100	MOVI	Move immediate value
0101	AND	Bitwise AND
0110	OR	Bitwise OR
0111	XOR	Bitwise XOR
1000	NOT	Bitwise NOT
1111	NOP	No operation

Memory Map

Address	Function
0–3	Data Memory
4	GPIO Data Register
5	GPIO Direction Register
6	GPIO Input Register
7–15	Unmapped Addresses

Functional Verification

The design includes nine Verilog testbenches for module-level and CPU-level verification.

* 2,048 exhaustive ALU test cases.
* 16 instruction memory test cases.
* 17 integrated CPU checks.
* Automated comparison of actual and expected results.
* Pass/fail reporting.
* Reset, memory access, GPIO and program counter verification.

FPGA Implementation Results

The design was synthesized and fitted using Quartus Prime Lite Edition 25.1, targeting a Cyclone V FPGA.

| Metric | Result |
|---|---|
| Synthesis Status | Successful |
| Synthesis Errors | 0 |
| Synthesis Warnings | 7 |
| Place & Route | Successful |
| Logic Utilization | 51 ALMs |
| Total Registers | 40 |
| Total Pins | 34 |
| Block RAM Usage | 0 |

Development Tools

* Verilog HDL
* ModelSim
* Quartus Prime
* Visual Studio Code


Future Improvements

* Static Timing Analysis and timing constraints.
* Performance and area optimization.
* Additional communication peripherals.
* More advanced CPU architecture and verification techniques.

Author

Abed Elhalek Kilany

Computer Engineering Student — Altınbaş University

Interested in RTL Design, ASIC Design, VLSI and Digital Verification.
