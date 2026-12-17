module adder_subtractor (
       input wire [3:0] A, B,
    input wire k,
    output wire [3:0] Result,
    output wire Cout
);

wire [3:0] B_modified;

assign B_modified = B ^ {4{k}};

    ripple_carry_adder RA (
        .Cin(k),
        .A(A),
        .B(B_modified),
        .Cout(Cout),
        .Sum(Result)

    );

    endmodule 