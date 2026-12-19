 module encoder_4to2 (
    input wire [3:0] I,
    output reg [1:0] Y,
    output reg Valid
 );

always @ (*) begin
case(I)
4'b0001: begin
    Y = 2'b00;
    Valid = 1;
      end 
      4'b0010: begin
    Y = 2'b01;
    Valid = 1;
      end
    4'b0100: begin
    Y = 2'b10;
    Valid = 1;
      end
      4'b1000: begin
    Y = 2'b11;
    Valid = 1;
      end
      default :begin 
       Y=2'b00;
      Valid = 0; 
end 

 endcase 
 end 
 

 endmodule