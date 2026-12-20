module parity_checker #(parameter Width = 8) (
    input wire [Width:0] received_data,
    input wire Mode,
    output wire Error
);

    assign Error = Mode ? (^received_data) : (~^received_data);

endmodule