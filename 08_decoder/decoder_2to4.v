module decoder_2to4 (
    input wire [1:0] A,
    input wire En,
    output reg [3:0] Y
);

    always @(*) begin
        Y = 4'b0000;

        if (En)
            Y[A] = 1'b1;
    end

endmodule