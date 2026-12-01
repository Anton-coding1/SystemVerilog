module ctr4_w_synchronous_load(
    input logic LD,
    input logic [3:0] D,
    input logic clk,
    output logic [3:0] out
);
 logic [3:0] S;
 logic [3:0] Y;
 logic [3:0] Q;
ripple_adder4 ra4 (
    .a(Q),
    .b(4'd1),
    .cin(1'd0),
    .s(S),
    .cout()
);
mux2x4 mux1(
    .A(S), 
    .B(D),
    .S(LD),
    .Y(Y)
);
dff4 dff(
    .D(Y), 
    .clk(clk), 
    .Q(Q)
);
assign out = Q;
endmodule 

