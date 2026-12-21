module binary_to_gray #(parameter Width = 4)(
    input wire [Width-1:0] B,
    output wire [Width-1:0] G
);

    assign G = B ^ (B >> 1);

endmodule