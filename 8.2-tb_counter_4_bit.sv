module tb;

    logic clk;
    logic [3:0] out;

    ctr4 dut (
        .clk(clk),
        .out(out)
    );

    initial begin
        clk = 0;

        repeat (20) begin
            #5 clk = 1;
            #5 clk = 0;

            $display("Count = %d", out);
        end

        $finish;
    end

endmodule




