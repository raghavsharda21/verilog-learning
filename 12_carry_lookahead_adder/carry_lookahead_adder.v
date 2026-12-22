module carry_lookahead_adder (
    input wire [3:0] A, B,
    input wire Cin,
    output wire [3:0] Sum,
    output wire Cout
);

    wire [3:0] G, P;
    wire [4:0] C;

    assign G = A & B;
    assign P = A ^ B;
    assign C[0] = Cin;
    assign C[1] = G[0] | (P[0] & C[0]);

    assign C[2] = G[1] | (P[1] & G[0]) | ((&P[1:0]) & C[0]);

    assign C[3] = G[2] | (P[2] & G[1]) | ((&P[2:1]) & G[0]) | ((&P[2:0]) & C[0]);

    assign C[4] = G[3] | (P[3] & G[2]) | ((&P[3:2]) & G[1]) | ((&P[3:1]) & G[0]) | ((&P[3:0]) & C[0]);

    assign Sum = P ^ C[3:0];
    assign Cout = C[4];

endmodule