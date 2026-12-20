`timescale 1ns/1ps

module tb_decoder_2to4();

    reg [1:0] A;
    reg En;
    wire [3:0] Y;

    reg [3:0] expected;
    integer i, pass_count, fail_count;

    decoder_2to4 D (
        .A(A),
        .En(En),
        .Y(Y)
    );

    initial begin

        $dumpfile("decoder_2to4.vcd");
        $dumpvars(0, tb_decoder_2to4);

        pass_count = 0;
        fail_count = 0;

        for (i = 0; i < 8; i = i + 1) begin

            {En, A} = i;

            expected[0] = En & ~A[1] & ~A[0];
            expected[1] = En & ~A[1] &  A[0];
            expected[2] = En &  A[1] & ~A[0];
            expected[3] = En &  A[1] &  A[0];

            #10;

            if (Y === expected)
                pass_count = pass_count + 1;

            else begin
                fail_count = fail_count + 1;

                $display("FAIL: En=%b A=%b Expected=%b Actual=%b",
                         En, A, expected, Y);
            end

        end

        $display("Total tests = %0d", i);
        $display("Passed = %0d", pass_count);
        $display("Failed = %0d", fail_count);

        $finish;

    end

endmodule