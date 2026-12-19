`timescale 1ns/1ps

module tb_encoder_4to2 ();

    reg [3:0] I;
    wire [1:0] Y;
    wire Valid;

    reg [1:0] expected_Y;
    reg expected_Valid;

    integer i, pass_count, fail_count;

    encoder_4to2 E (
        .I(I),
        .Y(Y),
        .Valid(Valid)
    );

    initial begin

        $dumpfile("encoder_4to2.vcd");
        $dumpvars(0, tb_encoder_4to2);

        pass_count = 0;
        fail_count = 0;

        for (i = 0; i < 16; i = i + 1) begin

            I = i;

            case (I)
                4'b0001: begin
                    expected_Y = 2'b00;
                    expected_Valid = 1'b1;
                end

                4'b0010: begin
                    expected_Y = 2'b01;
                    expected_Valid = 1'b1;
                end

                4'b0100: begin
                    expected_Y = 2'b10;
                    expected_Valid = 1'b1;
                end

                4'b1000: begin
                    expected_Y = 2'b11;
                    expected_Valid = 1'b1;
                end

                default: begin
                    expected_Y = 2'b00;
                    expected_Valid = 1'b0;
                end
            endcase

            #10;

            if ((Y === expected_Y) &&
                (Valid === expected_Valid))
                pass_count = pass_count + 1;

            else begin
                fail_count = fail_count + 1;

                $display("FAIL: I=%b Expected_Y=%b Actual_Y=%b Expected_Valid=%b Actual_Valid=%b",
                         I, expected_Y, Y, expected_Valid, Valid);
            end

        end

        $display("Total number of cases=%0d", i);
        $display("Cases passed=%0d", pass_count);
        $display("Cases failed=%0d", fail_count);

        $finish;

    end

endmodule