module mux_4to1 (
    input wire A, B, C, D,
    input wire [1:0] Sel,
    output reg y_out
);

always @(*) begin 
case (Sel)
2'b00: y_out = A; 
2'b01: y_out = B; 
2'b10: y_out = C; 
2'b11: y_out = D;
default: y_out = 1'b0; 
endcase 
end 
endmodule 
