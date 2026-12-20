`timescale 1ns/1ps

module tb_parity();

    parameter Width = 8;

    reg [Width-1:0] I;
    reg Mode;

    wire [Width:0] transmitted_data;
    wire [Width:0] received_data;

    wire even_parity, odd_parity;
    wire Error;

    reg [Width:0] error_mask;

    integer i, j, k;
    integer pass_count, fail_count;

    
    parity #(
        .Width(Width)
    ) generator (
        .I(I),
        .Mode(Mode),
        .O(transmitted_data),
        .even_parity(even_parity),
        .odd_parity(odd_parity)
    );

    assign received_data = transmitted_data ^ error_mask;

    parity_checker #(
        .Width(Width)
    ) checker_inst (
        .received_data(received_data),
        .Mode(Mode),
        .Error(Error)
    );

    initial begin

        $dumpfile("parity.vcd");
        $dumpvars(0, tb_parity);

        pass_count = 0;
        fail_count = 0;

        for (i = 0; i < 2**(Width+1); i = i + 1) begin

            {I,Mode} = i;

          
            error_mask = 0;
            #10;

            if (Error === 1'b0)
                pass_count = pass_count + 1;
            else begin
                fail_count = fail_count + 1;
               $display("FAIL: No corruption | Expected Error=0 Actual Error=%b", Error);
            end

           
            for (j = 0; j <= Width; j = j + 1) begin
                error_mask = 0;
                error_mask[j] = 1'b1;
                #10;

                if (Error === 1'b1)
                    pass_count = pass_count + 1;
                else begin
                    fail_count = fail_count + 1;
                    $display("FAIL: Single bit corruption | I=%b Mode=%b Bit=%0d",
                             I, Mode, j);
                end

            end

            
            for (j = 0; j < Width; j = j + 1) begin
                for (k = j + 1; k <= Width; k = k + 1) begin

                    error_mask = 0;
                    error_mask[j] = 1'b1;
                    error_mask[k] = 1'b1;
                    #10;

                    if (Error === 1'b0)
                        pass_count = pass_count + 1;
                    else begin
                        fail_count = fail_count + 1;
                        $display("FAIL: Double bit corruption | I=%b Mode=%b Bits=%0d,%0d",
                                 I, Mode, j, k);
                    end

                end
            end

        end

        $display("Total tests = %0d", pass_count + fail_count);
        $display("Passed = %0d", pass_count);
        $display("Failed = %0d", fail_count);

        $finish;

    end

endmodule