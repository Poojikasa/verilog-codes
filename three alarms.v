//There are three sensors attached to a printing device with three alarms attached to the sensors .The first sensor A detects if the device needs ink.The second sensor B detects if the device is jammed.If the device is jammed or needs repair,alarm1 sounds.If the device is jammed or short on ink alarm2 sounds.If two or more problems occur at once,alarm3 sounds.write a synthesizable behavioural rtl code for the given scenario.  
module alarm(a,b,c,alarm1,alarm2,alarm3);
  input a,b,c;
  output reg alarm1,alarm2,alarm3;
  always@(*)
    begin
      case({a,b,c})
        3'b000:{alarm1,alarm2,alarm3}=3'b000;
        3'b001:{alarm1,alarm2,alarm3}=3'b110;
        3'b010:{alarm1,alarm2,alarm3}=3'b100;
        3'b011:{alarm1,alarm2,alarm3}=3'b111;
        3'b100:{alarm1,alarm2,alarm3}=3'b010;
        3'b101:{alarm1,alarm2,alarm3}=3'b111;
        3'b110:{alarm1,alarm2,alarm3}=3'b111;
        3'b111:{alarm1,alarm2,alarm3}=3'b111;
      endcase
    end
endmodule
 

module alarm_tb();
  reg a,b,c;
  wire alarm1,alarm2,alarm3;
  alarm dut(.a(a),.b(b),.c(c),.alarm1(alarm1),.alarm2(alarm2),.alarm3(alarm3));
  initial
    begin
      $display("a|b|c|alarm1|alarm2|alarm3");
      a=0;b=0;c=0; 
      #10;
      $display("a=%0b,b=%0b,c=%0b,alarm1=%0b,alarm2=%0b,alarm3=%0b",a,b,c,alarm1,alarm2,alarm3);
      a=0;b=0;c=1;
      #10;
      $display("a=%0b,b=%0b,c=%0b,alarm1=%0b,alarm2=%0b,alarm3=%0b",a,b,c,alarm1,alarm2,alarm3);
      a=0;b=1;c=0;
     #10; $display("a=%0b,b=%0b,c=%0b,alarm1=%0b,alarm2=%0b,alarm3=%0b",a,b,c,alarm1,alarm2,alarm3);
    
  $finish;
    end
endmodule
         
