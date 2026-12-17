module full_adder (
    input wire  A, B, Cin,
    output wire Sum, Cout
);

wire s1, c1, c2;
half_adder HA1 (
    .A(A),
    .B(B),
    .y_sum(s1),
    .y_carry(c1)
);

half_adder HA2 (
    .A(s1),
    .B(Cin),
    .y_sum(Sum),
    .y_carry(c2)
);

or g1(Cout, c1,c2);

endmodule