module mux_8to1 (
    input wire [7:0] I,
    input wire [2:0] Sel,
    output wire y_out
);
assign y_out = I[Sel];
 endmodule
 




