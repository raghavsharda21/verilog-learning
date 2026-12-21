module gray_to_binary_generate #(
    parameter Width = 4
)(
    input wire [Width-1:0] G,
    output wire [Width-1:0] B
);

    genvar i;

    assign B[Width-1] = G[Width-1];

    generate

    for (i=Width-1; i>0; i=i-1) begin: binary_to_gray
    assign B[i-1] = B[i]^G[i-1];
    end  

    endgenerate

endmodule