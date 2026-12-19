module mux_4to1_structural (
    input wire A , B, C, D, 
    input wire [1:0] Sel,
    output wire y_out
);
 wire w0, w1;

 mux_2to1 m0 (
    .A(A),
    .B(B),
    .Sel(Sel[0]),
    .y_out(w0)
 );
  mux_2to1 m1 (
    .A(C),
    .B(D),
    .Sel(Sel[0]),
    .y_out(w1)
 );
  mux_2to1 m2 (
    .A(w0),
    .B(w1),
    .Sel(Sel[1]),
    .y_out(y_out)
 );

 endmodule