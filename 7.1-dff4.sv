module dff4 (
    input logic [3:0] D,
    input logic clk,
    output logic [3:0] Q
);

always_ff @(posedge clk)
begin
    Q <= D;
end

endmodule

