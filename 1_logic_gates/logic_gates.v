module logic_gates (
    input wire A, B,
    output wire y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor
);

    assign y_and = A&B;
    assign y_or = A|B;
    assign y_not = ~A;
    assign y_nand = ~(A&B);
    assign y_nor = ~(A|B);
    assign y_xor = A^B;
    assign y_xnor = ~(A^B);


endmodule