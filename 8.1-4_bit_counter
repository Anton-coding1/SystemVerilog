module ctr4(
    input logic clk,
    output logic [3:0] out
);

logic [3:0] Q;
logic [3:0] S;

ripple_adder4 ra4 (
    .a(Q),
    .b(4'd1),
    .cin(1'd0),
    .s(S),
    .cout()
);

dff4 reg1(
    .D(S),
    .clk(clk),
    .Q(Q)
);
assign out = Q;

endmodule



