`timescale 1ns/1ps

module tb;

    reg [3:0] A, B;
    reg [2:0] opcode;

    wire [3:0] result;
    wire zero, carry, overflow;

    reg [3:0] expected_result;
    reg [4:0] expected_temp;

    reg expected_zero;
    reg expected_carry;
    reg expected_overflow;

    integer mismatch_count;
    integer a, b, op;

    // Design Under Test
    alu uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .zero(zero),
        .carry(carry),
        .overflow(overflow)
    );

    initial begin

        mismatch_count = 0;

        $dumpfile("alu.vcd");
        $dumpvars(0, tb);

        $display("Starting ALU Exhaustive Verification...");
        $display("Total combinations: 4096");

        // Exhaustive testing
        for (a = 0; a < 16; a = a + 1) begin
            for (b = 0; b < 16; b = b + 1) begin
                for (op = 0; op < 8; op = op + 1) begin

                    A = a;
                    B = b;
                    opcode = op;

                    #1;

                    // Reference Model
                    expected_result = 4'b0000;
                    expected_temp = 5'b00000;
                    expected_carry = 1'b0;
                    expected_overflow = 1'b0;

                    case (opcode)

                        // Addition
                        3'b000: begin
                            expected_temp =
                                {1'b0, A} + {1'b0, B};

                            expected_result = expected_temp[3:0];
                            expected_carry = expected_temp[4];

                            expected_overflow =
                                (~(A[3] ^ B[3])) &
                                (expected_result[3] ^ A[3]);
                        end

                        // Subtraction
                        3'b001: begin
                            expected_temp =
                                {1'b0, A} + {1'b0, ~B} + 5'b00001;

                            expected_result = expected_temp[3:0];
                            expected_carry = expected_temp[4];

                            expected_overflow =
                                (A[3] ^ B[3]) &
                                (expected_result[3] ^ A[3]);
                        end

                        // AND
                        3'b010: begin
                            expected_result = A & B;
                        end

                        // OR
                        3'b011: begin
                            expected_result = A | B;
                        end

                        // XOR
                        3'b100: begin
                            expected_result = A ^ B;
                        end

                        // Left Shift
                        3'b101: begin
                            expected_result = A << 1;
                            expected_carry = A[3];
                        end

                        // Right Shift
                        3'b110: begin
                            expected_result = A >> 1;
                            expected_carry = A[0];
                        end

                        // Default
                        default: begin
                            expected_result = 4'b0000;
                        end

                    endcase

                    // Zero Flag
                    expected_zero =
                        (expected_result == 4'b0000);

                    // Compare DUT outputs with expected outputs
                    if ((result !== expected_result) ||
                        (zero !== expected_zero) ||
                        (carry !== expected_carry) ||
                        (overflow !== expected_overflow)) begin

                        mismatch_count = mismatch_count + 1;

                        $display("FAIL: A=%b B=%b Opcode=%b",
                                 A, B, opcode);

                        $display("Expected: Result=%b Zero=%b Carry=%b Overflow=%b",
                                 expected_result, expected_zero,
                                 expected_carry, expected_overflow);

                        $display("Actual:   Result=%b Zero=%b Carry=%b Overflow=%b",
                                 result, zero, carry, overflow);
                    end

                end
            end
        end

        // Final Verification Report
        $display("----------------------------------------");
        $display("Total Tests       = 4096");
        $display("Total Mismatches  = %0d", mismatch_count);

        if (mismatch_count == 0) begin
            $display("OVERALL RESULT: PASS");
        end
        else begin
            $display("OVERALL RESULT: FAIL");
        end

        $display("----------------------------------------");

        $finish;

    end

endmodule