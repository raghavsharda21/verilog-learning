module logic_gates_behavioral (
    input wire A, B,
    output reg y_and, y_or, y_not,
               y_nand, y_nor, y_xor, y_xnor
);

    always @(*) begin

        y_and  = A & B;
        y_nand = ~(A&B);
        y_nor  = ~(A|B);
        y_not  = ~A;
        y_or   = A|B;
        y_xnor = ~(A^B);
        y_xor  = A^B;
    end

endmodule