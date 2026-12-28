Week 2 – 4-Bit ALU Implementation

Objective

Design and simulate a 4-bit Arithmetic Logic Unit (ALU) using Verilog.

Operations Implemented

Opcode| Operation
000| Addition
001| Subtraction
010| AND
011| OR
100| XOR
101| Left Shift
110| Right Shift
111| Reserved

ALU Inputs

- A: 4-bit input
- B: 4-bit input
- Opcode: 3-bit operation selector

ALU Outputs

- Result: 4-bit output
- Zero Flag
- Carry Flag
- Overflow Flag

Design Files

- "alu.v" – ALU Verilog implementation
- "block_diagram.png" – ALU architecture diagram

Simulation

- Simulator: Icarus Verilog
- Waveform viewer: EPWave
- Simulation completed successfully for the selected test cases.

Sample Verification Results

Operation| A| B| Result
ADD| 0101| 0011| 1000
SUB| 0101| 0011| 0010
AND| 1010| 1100| 1000
OR| 1010| 1100| 1110
XOR| 1010| 1100| 0110
Left Shift| 1101| 0000| 1010
Right Shift| 1100| 0000| 0110

Learning Outcomes

- Understood ALU architecture and opcode selection.
- Implemented arithmetic and logical operations using Verilog.
- Learned 2's complement subtraction.
- Implemented Zero, Carry, and Overflow flags.
- Simulated and checked ALU operations using Icarus Verilog and EPWave.
