`timescale 1ns/1ps 

module tb_adder_subtractor();
reg [3:0] A,B;
reg k;
wire Cout;
wire [3:0] Result;
integer i, pass_count, fail_count;
reg [4:0] expected;
   
    adder_subtractor AS (
        .A(A),
        .B(B),
        .k(k),
        .Cout(Cout),
        .Result(Result)
    );

    initial begin 
        $dumpfile("adder_subtractor.vcd");
        $dumpvars(0, tb_adder_subtractor);

    pass_count = 0;
    fail_count = 0;

    for (i = 0 ; i <512; i= i+1) begin
  {A, B, k} =i;
   if (k==0) 
    expected = A + B;
    else 
    expected = A - B + 16; #10;

    if ({Cout, Result}===expected)
    pass_count = pass_count +1;

    else begin 
       fail_count = fail_count +1;
        $display("FAIL: A=%b B=%b k=%b Expected=%b Actual=%b",
              A, B, k, expected, {Cout, Result});
end 
end
$display("Total tests: %0d", i);
$display("Passed: %0d", pass_count);
$display("Failed: %0d", fail_count);
$finish;
end 
endmodule 
