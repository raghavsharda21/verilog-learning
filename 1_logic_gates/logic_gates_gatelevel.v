module logic_gates_gatelevel (
    input wire A, B,
    output wire y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor
);

and g1(y_and, A, B);
or g2(y_or,A, B);
not g3(y_not,A);
nand g4(y_nand, A, B);
nor g5(y_nor, A, B);
xor g6(y_xor,A, B);
xnor g7(y_xnor, A, B);

endmodule