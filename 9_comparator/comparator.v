module comparator #(parameter Width = 4)(
    input wire [Width - 1 : 0] A, B,
    output wire Gt, Eq, Lt
); 

assign Gt = A>B;
assign Eq = (A == B);
assign Lt = A<B;
endmodule