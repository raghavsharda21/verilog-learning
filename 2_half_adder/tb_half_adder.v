`timescale 1ns/1ps

module testbench();
 reg A,B;
 wire y_sum, y_carry;

half_adder testing (
    .A(A),
    .B(B),
    .y_sum(y_sum),
    .y_carry(y_carry)
);

initial begin 

    $dumpfile("half_adder.vcd");
    $dumpvars (0,testbench);
  $monitor("Time=%0t A=%b B=%b Sum=%b Carry=%b",
         $time, A, B, y_sum, y_carry);

{A, B} = 2'b0;  #10;
{A, B} = 2'b01; #10;
{A, B} = 2'b10; #10;
{A, B} = 2'b11;  #10;

$finish;
end
 endmodule