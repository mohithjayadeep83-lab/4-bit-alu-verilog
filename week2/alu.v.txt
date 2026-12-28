module alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] opcode,

    output reg [3:0] result,
    output reg zero,
    output reg carry,
    output reg overflow
);

    reg [4:0] temp;

    always @(*) begin

        // Default values
        result   = 4'b0000;
        carry    = 1'b0;
        overflow = 1'b0;
        temp     = 5'b00000;

        case (opcode)

            // Addition
            3'b000: begin
                temp = {1'b0, A} + {1'b0, B};
                result = temp[3:0];
                carry = temp[4];

                overflow = (~(A[3] ^ B[3])) &
                           (result[3] ^ A[3]);
            end

            // Subtraction using 2's complement
            3'b001: begin
                temp = {1'b0, A} + {1'b0, ~B} + 5'b00001;
                result = temp[3:0];
                carry = temp[4];

                overflow = (A[3] ^ B[3]) &
                           (result[3] ^ A[3]);
            end

            // AND
            3'b010: begin
                result = A & B;
            end

            // OR
            3'b011: begin
                result = A | B;
            end

            // XOR
            3'b100: begin
                result = A ^ B;
            end

            // Left Shift
            3'b101: begin
                result = A << 1;
                carry = A[3];
            end

            // Right Shift
            3'b110: begin
                result = A >> 1;
                carry = A[0];
            end

            // Default
            default: begin
                result = 4'b0000;
            end

        endcase

        // Zero Flag
        zero = (result == 4'b0000);

    end

endmodule