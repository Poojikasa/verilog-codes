Question: Design a Multi-Bank Memory System
Specifications
- Implement a memory system consisting of 4 banks, each with 256 × 8 bits.
- Inputs: addr[9:0], din[7:0], we, clk.
- Output: dout[7:0].
- Bank select: addr[9:8] chooses which bank (0–3).
- Word select: addr[7:0] chooses the location within the bank.
- Perform write/read operations synchronously on the rising edge of the clock.
- Testbench: Verify that each bank stores data independently and that switching banks does not overwrite data stored in other banks.

module mem_bank(input clk,input we ,input [9:0]addr,input[7:0]din,
                output reg[7:0]dout);
  reg[7:0]mem[0:3][0:255];
  wire[1:0]bank_sel=addr[9:8];
  wire [7:0]word_sel=addr[7:0];
  always@(posedge clk)
  begin
  if(we)
    mem[bank_sel][word_sel]<=din;
  else
    dout<= mem[bank_sel][word_sel];
  end
endmodule

//tb
module tb();
  reg clk,we;
  reg [9:0]addr;
  reg [7:0]din;
  wire [7:0]dout;
 
  mem_bank dut(clk,we,addr,din,dout);
      
      always #5 clk=~clk;
  initial
    begin
      clk=0;we=0;
      we=1;addr=10'b00_00000101;din=8'hAA;@(negedge clk);
      $display("addr=%0b,din=%0h",addr,din);
      addr=10'b01_00000101;din=8'hBB;@(negedge clk);
      $display("addr=%0b,din=%0h",addr,din);
      addr=10'b10_00000101;din=8'hCC;@(negedge clk);
      $display("addr=%0b,din=%0h",addr,din);
      addr=10'b11_00000101;din=8'hDD;@(negedge clk);
      $display("addr=%0b,din=%0h",addr,din);
      we=0;addr=10'b00_00000101;@(negedge clk);
      #1;
      $display("bank0[5]=%0h",dout);
      addr=10'b01_00000101;@(negedge clk);
      #1;
      $display("bank1[5]=%0h",dout);
      addr=10'b10_00000101;@(negedge clk);
      #1;
      $display("bank2[5]=%0h",dout);
      addr=10'b11_00000101;@(negedge clk);
      #1;
      $display("bank3[5]=%0h",dout);
      $finish;
    end
endmodule
      
      
      
      
