`timescale 1ns/1ps

module tb_comparator();

    parameter Width = 4;

    reg [Width-1:0] A, B;
    wire Gt, Eq, Lt;

    reg [2:0] expected;
    integer i, pass_count, fail_count;

    comparator #(
        .Width(Width)
    ) C (
        .A(A),
        .B(B),
        .Gt(Gt),
        .Eq(Eq),
        .Lt(Lt)
    );

    initial begin

        $dumpfile("comparator.vcd");
        $dumpvars(0, tb_comparator);

        pass_count = 0;
        fail_count = 0;

        for (i = 0; i < 2**(2*Width); i = i + 1) begin

            {A, B} = i;

            if (A > B)
                expected = 3'b100;
            else if (A < B)
                expected = 3'b001;
            else
                expected = 3'b010;

            #10;

            if ({Gt, Eq, Lt} === expected)
                pass_count = pass_count + 1;

            else begin
                fail_count = fail_count + 1;

                $display("FAIL: A=%b B=%b Expected=%b Actual=%b",
                         A, B, expected, {Gt, Eq, Lt});
            end

        end

        $display("Comparator width = %0d", Width);
        $display("Total tests = %0d", i);
        $display("Passed = %0d", pass_count);
        $display("Failed = %0d", fail_count);

        $finish;

    end

endmodule