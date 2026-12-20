module parity #( parameter Width = 8) (
    input wire [Width-1:0] I,
    input wire Mode,
    output wire [Width:0] O,
    output wire even_parity, odd_parity
); 

assign even_parity = ^I;
assign odd_parity = ~^I;

assign O = Mode ? {I,even_parity}:{I,odd_parity}; 

endmodule 