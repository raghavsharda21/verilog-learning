`timescale 1ns/1ps
module tb_mux_8to1 ();
reg [7:0] I;
reg [2:0] Sel;
wire y_out;
integer  i, pass_count, fail_count;
reg expected;


mux_8to1 M(
    .I(I),
    .Sel(Sel),
    .y_out(y_out) 
);

initial begin
    $dumpfile("mux_8to1.vcd");
    $dumpvars(0,tb_mux_8to1);

pass_count = 0;
fail_count = 0;

    for (i =0; i < 2048; i = i+1) begin 
     {I,Sel} = i;
    case(Sel)
    3'b000: expected = I[0]; 
    3'b001: expected = I[1]; 
    3'b010: expected = I[2]; 
    3'b011: expected = I[3]; 
    3'b100: expected = I[4]; 
    3'b101: expected = I[5]; 
    3'b110: expected = I[6]; 
    3'b111: expected = I[7]; 
    default: expected = 0;  

    endcase
#10;
    if (y_out === expected)
    pass_count = pass_count +1;

    else begin 
        fail_count = fail_count + 1;
        $display("I=%b Sel=%b expected=%b actual=%b", I, Sel , expected , y_out);
    end 
    end 
    
$display("Total number of cases=%0d", i);   
$display("Cases passed=%0d", pass_count);  
$display("Cases failed=%0d", fail_count);  

$finish;
end
endmodule 