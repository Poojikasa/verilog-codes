Question 3: Low-Power IoT Sensor Node Using Gray-Coded FSM
Scenario: You are working on an IoT sensor node powered by a coin-cell battery. An FSM controls the system states:
IDLE → MEASURE → PROCESS → TRANSMIT → IDLE
Power is critical, so you must minimize switching activity inside the FSM registers.
Tasks:
a. Implement the FSM using Gray-coded state encoding instead of binary encoding.
b. Add a signal low_power_mode. When it is asserted, the FSM must skip the PROCESS state and go directly to TRANSMIT.
c. Prove using simulation that no more than one bit flips per state transition when low_power_mode = 0.

// Code your design here
module iot_fsm(input clk,input rst,input low_power_mode,output reg [1:0]state);
  parameter idle=2'b00;
  parameter measure=2'b01;
  parameter process=2'b11;
  parameter transmit=2'b10;
  always@(posedge clk or posedge rst);
  begin
    if(rst)
      state<=idle;
    else
      case(state)
      idle:state<=measure;
    measure:state<=if(low_power_mode)
       transmit;
    else
      process;
    process:state<=transmit;
    transmit:state<=idle;
    default:state<=idle;
  end
endmodule
    
      
//tb
// Code your testbench here
// or browse Examples
module tb();
  reg clk,rst,low_power_mode;
  wire [1:0]state;
  reg [1:0]prev_state;
  integer error_count;
  iot_fsm dut(.clk(clk),.rst(rst),.low_power_mode(low_power_mode),.state(state));
  
      always #5 clk = ~clk;
      task check_gray;
        input[1:0]prev,curr;
        reg[1:0]xor_val;
        integer flips;
        xor_val=prev^curr;
        flips=xor_val[0]+xor_val[1];
        $display("prev=%0b,curr=%0b,xor=%0d,result=%s",prev,curr,xor_val,(flips==1)?"pass":"fail");
        if(flips>1)error_count=error_count+1;
        
      endtask
      initial
        begin
          clk=0;rst=1;low_power_mode=0;error_count=0;
          $display("gray code verification");
          @(posedge clk); 
          #1;
          rst=0;
          prev_state=state;
          repeat(8)
            begin
              @(posedge clk);
              #1;
              check_gray(prev_state,state);
              prev_state=state;
            end
          $display("\n Result:%s",(error_count==0)?"pass":"fail");
          $finish;
        end
      endmodule
