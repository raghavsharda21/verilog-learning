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

    $dumpfile("Half_adder_selfchecking.vcd");
    $dumpvars (0,testbench);
  $monitor("Time=%0t A=%b B=%b Sum=%b Carry=%b",
         $time, A, B, y_sum, y_carry);

{A, B} = 2'b0;  #10;
if (y_sum==0 && y_carry==0)
$display("Test 00: PASS");
else 
$display("Test 00: FAIL");


{A, B} = 2'b01; #10;
if (y_sum==1 && y_carry==0)
$display("Test 01: PASS");
else 
$display("Test 01: FAIL");


{A, B} = 2'b10; #10;
if (y_sum==1 && y_carry==0)
$display("Test 10: PASS");
else 
$display("Test 10: FAIL");

{A, B} = 2'b11;  #10;
if (y_sum==0 && y_carry==1)
$display("Test 11: PASS");
else 
$display("Test 11: FAIL");
$finish;
end
 endmodule