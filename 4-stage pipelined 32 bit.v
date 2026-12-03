Question: Design a 4-stage pipelined circuit using Verilog RTL for 32-bit input data. The pipeline must perform the following operations sequentially:
1. Stage 1 – Input Processing: Multiply the 32-bit input by a constant value of 2.
2. Stage 2 – Addition: Add a constant value of 10 to the result from Stage 1.
3. Stage 3 – Bitwise AND: Perform a bitwise AND operation with the constant mask 32'hF0F0_F0F0.
4. Stage 4 – Output Processing: Perform a right shift by 4 bits on the result from Stage 3 and provide the final output.
Use a clock and an active-high synchronous reset. Write the Verilog RTL code and a testbench to verify the design.



// Code your design here
module pipe(input clk,input rst,input[31:0]din,output reg[31:0]dout);
  reg[31:0]stage1;
  reg[31:0]stage2;
  reg[31:0]stage3;
  always@(posedge clk)
  begin
    if(rst)
      begin
        dout<=0;
        stage1<=0;
        stage2<=0;
        stage3<=0;
      end
    else
      begin
        stage1<=din*2;
        stage2<=stage1+10;
        stage3<=stage2 && 32'hF0F0_F0F0;
        dout<=stage3>>4;
      end
  end
    endmodule



// Code your testbench here
// or browse Examples
module tb();
  reg clk,rst;
  reg[31:0]din;
  wire[31:0]dout;
  pipe dut(clk,rst,din,dout);
  initial
    begin
      forever #5 clk=~clk;
    end
  initial
    begin
      $monitor("time=%0t ,din=%0d,dout=%0d",$time,din,dout);
    end
  initial
    begin
  rst=1;din=0;
  @(posedge clk);
  #1;
  rst=0;
  @(negedge clk);din=32'd2; #1;
  @(negedge clk);din=32'd5; #1;
  @(negedge clk);din=32'd10; #1;
  @(negedge clk);din=32'd8; #1;
  @(negedge clk);din=0;
  repeat(7)
    @(negedge clk);
  $finish;
  end
endmodule
  
  
  
  
  
  
  
  
  
