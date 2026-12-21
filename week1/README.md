4-bit ALU in Verilog – Week 1

Building Blocks: Full Adder and Ripple Carry Adder

1. Project Objective

The objective of Week 1 is to understand digital arithmetic circuits and implement the fundamental building blocks required for a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

2. Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave Waveform Viewer

3. 1-bit Full Adder

A Full Adder is a combinational logic circuit that adds three single-bit binary inputs and produces two outputs.

Inputs: A, B, Cin

Outputs: Sum, Cout

Boolean Expressions:

- Sum = A XOR B XOR Cin
- Cout = (A AND B) OR (Cin AND (A XOR B))

Truth Table:

A| B| Cin| Sum| Cout
0| 0| 0| 0| 0
0| 0| 1| 1| 0
0| 1| 0| 1| 0
0| 1| 1| 0| 1
1| 0| 0| 1| 0
1| 0| 1| 0| 1
1| 1| 0| 0| 1
1| 1| 1| 1| 1

All eight possible input combinations were simulated and manually verified using the simulation log and EPWave waveforms.

4. 4-bit Ripple Carry Adder

The 4-bit Ripple Carry Adder is implemented by connecting four 1-bit Full Adder instances using structural modeling in Verilog.

Inputs:

- A: 4-bit binary input
- B: 4-bit binary input
- Cin: 1-bit carry input

Outputs:

- Sum: 4-bit binary result
- Cout: Final carry output

5. Carry Propagation

The carry output of each Full Adder is connected to the carry input of the next Full Adder.

The carry propagates from the Least Significant Bit (LSB) to the Most Significant Bit (MSB).

Cin → FA0 → C1 → FA1 → C2 → FA2 → C3 → FA3 → Cout

The internal signals C1, C2 and C3 connect the four Full Adder stages.

The main disadvantage of a Ripple Carry Adder is propagation delay because the carry may need to travel through multiple stages before the final result becomes stable.

6. Exhaustive Verification

A self-checking testbench was developed using nested for loops to test every possible input combination.

Total combinations = 16 × 16 × 2 = 512

The actual 5-bit output, consisting of Cout and Sum, was compared against the expected arithmetic result.

7. Simulation Results

Parameter| Result
Full Adder test cases| 8/8 passed
Ripple Carry Adder test cases| 512/512 passed
Failed RCA test cases| 0
RCA verification success rate| 100%
RCA simulation duration| 5120 ns
Waveform generation| Successful

Final simulation output:

PASS: All 512 combinations verified

8. Waveform Analysis

EPWave was used to observe input signals, output signals and internal carry connections.

Both complete and zoomed RCA waveforms are included in the project folder.

The RTL simulation verifies functional behavior. Physical propagation delay has not yet been measured.

9. EDA Playground Links

- 1-bit Full Adder: https://www.edaplayground.com/x/L6yh
- 4-bit Ripple Carry Adder: https://www.edaplayground.com/x/rG2Y

10. Learning Outcomes

During Week 1, I learned:

- Binary number systems and binary arithmetic
- Signed and unsigned numbers
- One's and two's complement
- Basic logic gates and combinational circuits
- Half Adder and Full Adder operation
- Carry propagation in Ripple Carry Adders
- Verilog module declarations and continuous assignments
- Structural modeling and module instantiation
- Testbench development and nested loops
- Exhaustive self-checking verification
- Simulation debugging and waveform analysis

11. Conclusion

The 1-bit Full Adder and 4-bit Ripple Carry Adder were successfully designed, simulated and verified using Verilog HDL.

These circuits form the arithmetic foundation for the upcoming 4-bit ALU implementation.

12. Next Step – Week 2

Integrate arithmetic and logical operations using opcode-based selection to develop the 4-bit ALU.

Week 1 Status: Design and Verification Completed.