`timescale 1ns/1ps

module tb_full_adder;

    reg A, B, Cin;
    wire Sum, Cout;

    integer i;
    reg [1:0] expected;

   
    full_adder testing (
    .A(A),
    .B(B),
    .Sum(Sum),
    .Cout(Cout),
    .Cin(Cin)
    );

    initial begin

        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_full_adder);

       $monitor("Time=%0t A=%b B=%b Cin=%b Sum=%b Carry=%b ",
         $time, A, B,Cin, Sum, Cout);

    for (i = 0; i < 8; i = i + 1) begin

            {A, B,Cin} = i;
       

            expected = A + B + Cin;
     #10;
            if ({Cout, Sum} === expected)
                $display("Pass");
            else
                $display("FAIL");
end
    $finish;
    end

endmodule