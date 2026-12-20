`timescale 1ns/1ps

module tb_mux_2to1();
reg A,B,Sel;
wire y_out;
integer i, pass_count, fail_count;
reg  expected;

mux_2to1 m1 (
    .A(A),
    .B(B),
    .Sel(Sel),
    .y_out(y_out)
);

 initial begin 
        $dumpfile("mux_2to1.vcd");
        $dumpvars(0, tb_mux_2to1);
pass_count = 0;
fail_count = 0;

for (i = 0 ; i <8; i= i+1) begin
  {A, B, Sel} =i;
if (Sel == 0)
    expected = A;
else
    expected = B;
#10;

if (y_out === expected)
pass_count = pass_count + 1;

else begin
fail_count = fail_count +1;

$display("FAIL: A=%b B=%b Sel=%b Expected=%b Actual=%b",
              A, B, Sel, expected, y_out);
end 
end
$display("Total tests: %0d", i);
$display("Passed: %0d", pass_count);
$display("Failed: %0d", fail_count);
$finish;
end 
endmodule 
