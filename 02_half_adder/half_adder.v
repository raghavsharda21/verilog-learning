module half_adder(
    input wire A,B,
    output wire y_sum , y_carry
);

assign y_sum = A^B;
assign y_carry = A&B;
endmodule 