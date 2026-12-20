module demux_1to4 (
    input wire I,
    input wire [1:0] Sel,
    output reg [3:0] Y
);

    always @(*) begin
        Y = 4'b0000;
        Y[Sel] = I;
    end

endmodule