`timescale 1ns/1ps
module tb_demux_1to4 ();
wire [3:0] Y;
reg [1:0] Sel ; 
integer i, pass_count , fail_count;
reg I;
reg [3:0] expected;

demux_1to4 D(
    .I(I),
    .Sel(Sel),
    .Y(Y)
);

initial begin 
$dumpfile("demux_1to4.vcd");
$dumpvars (0,tb_demux_1to4);

pass_count = 0;
fail_count = 0;

for (i = 0 ; i <8; i = i +1) begin
 {I, Sel} = i;
case (Sel)
    2'b00: expected = {3'b000, I};
    2'b01: expected = {2'b00, I, 1'b0};
    2'b10: expected = {1'b0, I, 2'b00};
    2'b11: expected = {I, 3'b000};
    default: expected = 4'b0000;
endcase
 #10;

 if (Y === expected)
 pass_count = pass_count +1;

 else begin
    fail_count = fail_count +1;
    $display("I=%b Sel=%b expected=%b actual=%b",I, Sel, expected, Y);
  end 
 end 

 $display("Total number of cases: =%0d", i);
 $display("Pass: =%0d", pass_count);
 $display("Fail: =%0d", fail_count);
$finish;

end 
endmodule 