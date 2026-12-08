`timescale 1ns/1ps

module testbench();
 reg A,B;
 wire y_sum, y_carry;
  integer i;
    reg [1:0] expected;

half_adder testing (
    .A(A),
    .B(B),
    .y_sum(y_sum),
    .y_carry(y_carry)
);

initial begin 

    $dumpfile("half_adder_loop.vcd");
    $dumpvars (0,testbench);
    for (i = 0; i < 4; i = i + 1) begin

            {A, B} = i;
            #10;

            expected = A + B;

            if ({y_carry, y_sum} === expected)
                $display("A=%b B=%b Sum=%b Carry=%b : PASS",
                          A, B, y_sum, y_carry);
            else
                $display("A=%b B=%b Sum=%b Carry=%b : FAIL",
                          A, B, y_sum, y_carry);
end
    $finish;

    end
 endmodule