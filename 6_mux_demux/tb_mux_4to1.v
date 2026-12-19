`timescale 1ns/1ps

module tb_mux_4to1();

    reg A, B, C, D;
    reg [1:0] Sel;
    wire y_beh, y_struct;
    reg expected;
    integer i, pass_count, fail_count;


    mux_4to1 m0 (
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .Sel(Sel),
        .y_out(y_beh)
    );


    mux_4to1_structural m1 (
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .Sel(Sel),
        .y_out(y_struct)
    );

    initial begin

        $dumpfile("mux_4to1.vcd");
        $dumpvars(0, tb_mux_4to1);

        pass_count = 0;
        fail_count = 0;

        for (i = 0; i < 64; i = i + 1) begin

            {A, B, C, D, Sel} = i;

            if (Sel == 2'b00)
                expected = A;
            else if (Sel == 2'b01)
                expected = B;
            else if (Sel == 2'b10)
                expected = C;
            else
                expected = D;

            #10;

            if ((y_beh === expected) && 
                (y_struct === expected))
                pass_count = pass_count + 1;

            else begin
                fail_count = fail_count + 1;

                $display("FAIL: A=%b B=%b C=%b D=%b Sel=%b Expected=%b Behavioural=%b Structural=%b",
                         A, B, C, D, Sel, expected,
                         y_beh, y_struct);
            end
        end

        $display("Total tests: %0d", i);
        $display("Passed: %0d", pass_count);
        $display("Failed: %0d", fail_count);

        $finish;

    end
endmodule
