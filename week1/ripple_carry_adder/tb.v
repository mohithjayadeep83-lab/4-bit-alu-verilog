`timescale 1ns/1ps

module tb;

reg [3:0] a, b;
reg cin;

wire [3:0] sum;
wire cout;

integer i, j, k;
integer errors;
reg [4:0] expected;

ripple_carry_adder dut (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, tb);

    errors = 0;

    for (i=0; i<16; i=i+1) begin
        for (j=0; j<16; j=j+1) begin
            for (k=0; k<2; k=k+1) begin

                a = i;
                b = j;
                cin = k;

                expected = a + b + cin;

                #10;

                if ({cout, sum} !== expected) begin
                    errors = errors + 1;
                    $display("FAIL: A=%d B=%d Cin=%b",
                             a, b, cin);
                end

            end
        end
    end

    if (errors == 0)
        $display("PASS: All 512 combinations verified");
    else
        $display("FAIL: Total errors = %0d", errors);

    $finish;

end

endmodule