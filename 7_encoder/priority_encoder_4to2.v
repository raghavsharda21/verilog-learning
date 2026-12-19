module priority_encoder_4to2 (
    input wire [3:0] I,
    output reg [1:0] Y,
    output reg Valid
);

    always @(*) begin
        casez (I)

            4'b1???: begin
                Y = 2'b11;
                Valid = 1'b1;
            end

            4'b01??: begin
                Y = 2'b10;
                Valid = 1'b1;
            end

            4'b001?: begin
                Y = 2'b01;
                Valid = 1'b1;
            end

            4'b0001: begin
                Y = 2'b00;
                Valid = 1'b1;
            end

            default: begin
                Y = 2'b00;
                Valid = 1'b0;
            end

        endcase
    end

endmodule