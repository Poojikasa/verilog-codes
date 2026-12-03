//parameterized Verilog code to perform bit reversal of a 3bit address. Validate the same using a tb. Sample results :If input addr_in=110 then the output 011.
module bit_reversal #(parameter WIDTH = 3)(
  input[WIDTH-1:0]addr_in,
  output reg[WIDTH-1:0]addr_out);
  integer i;
  always@(*)
    begin
      for(i=0;i<WIDTH;i=i+1)
        addr_out[i]=addr_in[WIDTH-1-i];
    end
endmodule

//tb
module addr_tb();
  reg[2:0]addr_in;
  wire[2:0]addr_out;
  bit_reversal dut(.addr_in(addr_in),.addr_out(addr_out));
  initial
    begin
      addr_in=110;
      #100;
      addr_in=011;
      #10;
      addr_in=110;
      $monitor("addr_in=%03b",addr_in);
   // $finish;
    end
endmodule
