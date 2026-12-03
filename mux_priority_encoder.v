// Code your testbench here
// or browse Examples
module tb();
  reg[7:0]d0,d1,d2,d3;
  reg[1:0]s;
  wire [2:0]y;
mux_encoder dut(.d0(d0),.d1(d1),.d2(d2),.d3(d3),.s(s),.y(y));
  initial
    begin
      d0=8'b00001000;
      d1=8'b00010000;
      d2=8'b00100000;
      d3=8'b01000000;
s=2'b00;
      #1;
      $display("s=%0b,y=%0b",s,y);
      s=2'b01;
      #1;
      $display("s=%0b,y=%0b",s,y);
      //#1;
      s=2'b10;
      #1;
      $display("s=%0b,y=%0b",s,y);
      s=2'b11;
      #1;
      $display("s=%0b,y=%0b",s,y);
      $finish;
    end
endmodule
      

// Code your design here
module mux_encoder(input[7:0]d1,
                   input[7:0]d2,
                   input[7:0]d3,
                   input[7:0]d4,
                   input[1:0]s,
                   output reg[2:0]y);
  function [2:0]a;
    input [7:0]data;
    begin
      if(data[7])a=3'b111;
      else if(data[6])a=3'b110;
      else if(data[5])a=3'b101;
      else if(data[4])a=3'b100;
      else if(data[3])a=3'b011;
      else if(data[2])a=3'b010;
      else if(data[1])a=3'b001;
      else if(data[0])a=3'b000;
      else
       a=3'b000;
    end
  endfunction
  always@(*)
    begin
      case(s)
        2'b00:y=a(d0);
        2'b01:y=a(d1);
        2'b10:y=a(d2);
          2'b11:y=a(d3);
        default:y=3'b000;
      endcase
    end
endmodule
    
      
      
      
      
