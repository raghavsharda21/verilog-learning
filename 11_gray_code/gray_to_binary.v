module gray_to_binary #(parameter Width = 4)(
    input wire [Width-1:0] G,
    output reg [Width-1:0] B
);

    integer i;

    always @(*) begin

        B[Width-1] = G[Width-1];

        for (i = Width-1; i > 0; i = i-1) begin
            B[i-1] = B[i] ^ G[i-1];
        end

    end

endmodule