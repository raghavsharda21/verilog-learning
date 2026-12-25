module alu #(parameter width =8 )
(
    input wire [width-1:0] A,B,
    input wire[2:0] opcode,
    output reg [width-1:0] result,
    output reg carry, overflow,
    output wire negative, zero
);

assign negative = result[width-1];
assign zero = ~|result;

always @(*) begin
    carry = 1'b0;
    overflow = 1'b0;
    case(opcode)
    3'b000: begin
    {carry, result} = A + B;

    overflow = ~(A[width-1] ^ B[width-1]) &
                (A[width-1] ^ result[width-1]);
end

3'b001: begin
    {carry, result} = {1'b0, A} + {1'b0, ~B} + 1'b1;

    overflow = (A[width-1] ^ B[width-1]) &
               (A[width-1] ^ result[width-1]);
end
    3'b010: result = A&B;
    3'b011: result = A|B;
    3'b100: result = A^B;
    3'b101: result = ~A;
    3'b110: begin
    result = A << 1;
    carry = A[width-1];
end
    3'b111: begin
    result = A >> 1;
    carry = A[0];
end
    default: result = {width{1'b0}};
    endcase 

 end 
endmodule 