`timescale 1ns/1ps

module tb_alu #(parameter width = 8)();

    reg [width-1:0] A, B;
    reg [2:0] opcode;

    wire [width-1:0] result;
    wire carry, overflow, negative, zero;

    reg [width-1:0] e_result;
    reg e_carry, e_overflow, e_negative, e_zero;

    integer signed_A, signed_B, signed_result;

    localparam integer MAX_SIGNED = (2**(width-1)) - 1;
    localparam integer MIN_SIGNED = -(2**(width-1));
    
    integer i, pass_count, fail_count;

    alu #(.width(width)) DUT (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .overflow(overflow),
        .negative(negative),
        .zero(zero)
    );

    initial begin

        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

        pass_count = 0;
        fail_count = 0;
        
        for (i = 0; i < 2**(2*width+3); i = i + 1) begin

            {A, B, opcode} = i;

            signed_A = $signed(A);
            signed_B = $signed(B);

            e_carry = 0;
            e_overflow = 0;

            case (opcode)

                3'b000: begin
                    {e_carry, e_result} = A + B;

                    signed_result = signed_A + signed_B;

                    e_overflow = (signed_result > MAX_SIGNED) ||
                                 (signed_result < MIN_SIGNED);
                end

                3'b001: begin
                    e_result = A - B;

                    e_carry = (A >= B);

                    signed_result = signed_A - signed_B;

                    e_overflow = (signed_result > MAX_SIGNED) ||
                                 (signed_result < MIN_SIGNED);
                end

                3'b010: e_result = A & B;

                3'b011: e_result = A | B;

                3'b100: e_result = A ^ B;

                3'b101: e_result = ~A;

                3'b110: begin
                    {e_carry, e_result} = {A, 1'b0};
                end

                3'b111: begin
                    {e_result, e_carry} = {1'b0, A};
                end

                default: e_result = {width{1'b0}};

            endcase

            e_zero = (e_result == 0);
            e_negative = e_result[width-1];

            #10;

            if ((result === e_result)   &&
                (carry === e_carry)    &&
                (overflow === e_overflow) &&
                (negative === e_negative) &&
                (zero === e_zero))

                pass_count = pass_count + 1;

            else begin

                fail_count = fail_count + 1;

                $display("FAIL: A=%b B=%b opcode=%b",
                         A, B, opcode);

                $display("Expected: Result=%b C=%b V=%b N=%b Z=%b",
                         e_result, e_carry, e_overflow,
                         e_negative, e_zero);

                $display("Actual:   Result=%b C=%b V=%b N=%b Z=%b",
                         result, carry, overflow,
                         negative, zero);

            end

        end

        $display("ALU Width = %0d", width);
        $display("Total tests = %0d", i);
        $display("Passed = %0d", pass_count);
        $display("Failed = %0d", fail_count);

        $finish;

    end

endmodule