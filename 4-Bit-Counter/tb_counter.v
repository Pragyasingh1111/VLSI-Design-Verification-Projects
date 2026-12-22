module tb_counter;

reg clk;
reg reset;
wire [3:0] count;

counter uut (
    .clk(clk),
    .reset(reset),
    .count(count)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    reset = 1;
    #10;
    reset = 0;

    repeat (18) begin
        @(posedge clk);
        #1;
        $display("Counter Value: %d", count);
    end

    $finish;
end

endmodule
