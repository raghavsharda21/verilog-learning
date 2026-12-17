`timescale 1ns/1ps
module tb_ripple_carry_adder();
reg [3:0] A,B;
reg Cin;
wire [3:0] Sum;
wire Cout;
integer i, pass_count, fail_count;
reg [4:0] expected;

ripple_carry_adder RCA (
    .Cin(Cin),
    .Cout(Cout),
    .Sum(Sum),
    .A(A),
    .B(B)
);

initial begin 
    $dumpfile ("ripple_carry_adder.vcd");
    $dumpvars(0, tb_ripple_carry_adder);

 pass_count =0 ;
  fail_count=0;
for (i = 0; i < 512; i=i+1) begin

    {A,B,Cin}= i;
    expected = A + B + Cin;
    #10;


if ({Cout,Sum} === expected)
pass_count = pass_count +1;

else begin 
fail_count = fail_count + 1;
$display("FAIL: A=%b B=%b Cin=%b Expected=%b Actual=%b",
              A, B, Cin, expected, {Cout, Sum});

end 
end
$display("Total tests: %0d", i);
$display("Passed: %0d", pass_count);
$display("Failed: %0d", fail_count);
$finish;
end 
endmodule 
