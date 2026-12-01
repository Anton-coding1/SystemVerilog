module ctr4_auto_reload(
    input logic [3:0] value,
    input logic clk,
    output logic [3:0] out
);

 logic [3:0] S;
 logic [3:0] Y;
 logic [3:0] Q;
 logic comparator_result;

ripple_adder4 ra4(
    .a(Q),
    .b(4'b1111),
    .s(S),
    .cin(1'd0),
    .cout()
);
comparator_zero comp(
    .A(Q),
    .equal(comparator_result)
);
mux2x4 mux1(
    .A(S),
    .B(value),
    .S(comparator_result),
    .Y(Y)
);
dff4 dff(
    .D(Y),
    .clk(clk),
    .Q(Q)
);
assign out = Q;
endmodule




