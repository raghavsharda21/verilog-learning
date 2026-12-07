`timescale 1ns/1ps 
module testbench;
reg A, B;
wire y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor;

logic_gates_behavioral testing (
    .A(A),
    .B(B),
    .y_and(y_and),
    .y_or(y_or),
    .y_not(y_not),
    .y_nand(y_nand),
    .y_nor(y_nor),
    .y_xor(y_xor),
    .y_xnor(y_xnor)

);
initial begin

        $dumpfile("behavioral.vcd");
        $dumpvars(0, testbench);
        $monitor("Time=%0t A=%b B=%b AND=%b OR=%b NOT=%b NAND=%b NOR=%b XOR=%b XNOR=%b",
                 $time, A, B, y_and, y_or, y_not,
                 y_nand, y_nor, y_xor, y_xnor);
    A = 0;
    B = 0;

    #10;

    A = 0;
    B = 1;

    #10;

    A = 1;
    B = 0;

    #10;

    A = 1;
    B = 1;

    #10;

    
    $finish;
end
 endmodule