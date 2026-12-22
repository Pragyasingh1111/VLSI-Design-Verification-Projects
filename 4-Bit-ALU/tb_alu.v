module tb_alu;

reg [3:0] a, b;
reg [2:0] op;
wire [4:0] result;

alu uut (
    .a(a),
    .b(b),
    .op(op),
    .result(result)
);

initial begin
    a = 5; b = 3; op = 3'b000;
    #10;
    $display("Addition: %d", result);

    a = 9; b = 3; op = 3'b001;
    #10;
    $display("Subtraction: %d", result);

    a = 5; b = 3; op = 3'b010;
    #10;
    $display("AND: %d", result);

    a = 5; b = 3; op = 3'b011;
    #10;
    $display("OR: %d", result);

    a = 5; b = 3; op = 3'b100;
    #10;
    $display("XOR: %d", result);

    $finish;
end

endmodule
