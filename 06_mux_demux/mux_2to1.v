module mux_2to1 (
    input wire A,B,Sel,
    output wire y_out
);

    assign y_out = Sel ? B : A;

endmodule 