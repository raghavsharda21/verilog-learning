`timescale 1ns/1ps

module tb_decoder_3to8();

    reg [2:0] A;
    reg En;
    wire [7:0] Y;

    reg [7:0] expected;
    integer i, pass_count, fail_count;

    decoder_3to8 D (
        .A(A),
        .En(En),
        .Y(Y)
    );

    initial begin

        $dumpfile("decoder_3to8.vcd");
        $dumpvars(0, tb_decoder_3to8);

        pass_count = 0;
        fail_count = 0;

      for (i = 0; i < 16; i = i + 1) begin

    {En, A} = i;

    expected = 8'b00000000;
    expected[A] = En;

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