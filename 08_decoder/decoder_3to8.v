module decoder_3to8 (
    input wire [2:0] A,
    input wire En,
    output wire [7:0] Y
);

    assign Y = En ? (8'b00000001 << A) : 8'b00000000;

endmodule