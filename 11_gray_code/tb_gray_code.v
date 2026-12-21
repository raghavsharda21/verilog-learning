`timescale 1ns/1ps

module tb_gray_code();

    parameter Width = 4;

    reg [Width-1:0] B;
    wire [Width-1:0] G;
    reg [Width-1:0] G_expected;
    wire [Width-1:0] B_behavioural, B_generated;

    integer i, j, pass_count, fail_count;

    // Binary to Gray
    binary_to_gray #(
        .Width(Width)
    ) m1 (
        .B(B),
        .G(G)
    );

    // Gray to Binary - Behavioural
    gray_to_binary #(
        .Width(Width)
    ) m2 (
        .B(B_behavioural),
        .G(G)
    );

    // Gray to Binary - Generate
    gray_to_binary_generate #(
        .Width(Width)
    ) m3 (
        .B(B_generated),
        .G(G)
    );

    initial begin

        $dumpfile("gray_code.vcd");
        $dumpvars(0, tb_gray_code);

        pass_count = 0;
        fail_count = 0;

        // Generate all binary inputs
        for (i = 0; i < 2**Width; i = i+1) begin

            B = i;

            // Calculate expected Gray code
            G_expected[Width-1] = B[Width-1];

            for (j = Width-1; j > 0; j = j-1) begin
                G_expected[j-1] = B[j] ^ B[j-1];
            end

            #10;

            // Verify all three modules
            if ((G_expected === G) &&
                (B_behavioural === B) &&
                (B_generated === B))
                pass_count = pass_count + 1;

            else begin
                fail_count = fail_count + 1;

                $display("FAIL: B=%b Expected_G=%b G=%b B_beh=%b B_gen=%b",
                         B, G_expected, G,
                         B_behavioural, B_generated);
            end

        end

        $display("Width = %0d", Width);
        $display("Total tests = %0d", i);
        $display("Passed = %0d", pass_count);
        $display("Failed = %0d", fail_count);

        $finish;

    end

endmodule