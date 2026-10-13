// Code your design here
Design a 4-stage pipelined multiplier in Verilog that takes two 8-bit unsigned inputs (a and b) and produces a 16-bit output (result = a × b).
The multiplication result should be available exactly 4 clock cycles after the inputs are provided. All pipeline stages must use flip-flops (i.e., be registered).
The design should satisfy the following functional requirements:
1. Stage 1: Register the inputs a and b.
2. Stage 2: Perform multiplication of the registered inputs.
3. Stage 3: Buffer the intermediate multiplication result.
4. Stage 4: Register and output the final result.

module mult(
    input clk,
    input rst,
    input [7:0] a,
    input [7:0] b,
    output reg [15:0] result
);

reg [7:0] a_reg1, b_reg1;
reg [15:0] mul_reg1;
reg [15:0] buff_reg1;

always @(posedge clk) begin
    if (rst) begin
        a_reg1   <= 0;
        b_reg1   <= 0;
        mul_reg1 <= 0;
        buff_reg1 <= 0;
        result   <= 0;
    end
    else begin
        a_reg1   <= a;
        b_reg1   <= b;
        mul_reg1 <= a_reg1 * b_reg1;
        buff_reg1 <= mul_reg1;
        result   <= buff_reg1;
    end
end

endmodule


//tb
// Code your testbench here
// or browse Examples

module tb;

reg clk, rst;
reg [7:0] a, b;
wire [15:0] result;

mult dut (
    .clk(clk),
    .rst(rst),
    .a(a),
    .b(b),
    .result(result)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $monitor("time=%0t, a=%0d, b=%0d, result=%0d",
             $time, a, b, result);
end

initial begin
    rst = 1;
    a = 0;
    b = 0;

    @(posedge clk);
    #1 rst = 0;

    @(negedge clk); a = 2;  b = 3;
    @(negedge clk); a = 10; b = 5;
    @(negedge clk); a = 4;  b = 5;
    @(negedge clk); a = 6;  b = 7;
    @(negedge clk); a = 0;  b = 0;

    repeat (8) @(negedge clk);

    $finish;
end

endmodule
