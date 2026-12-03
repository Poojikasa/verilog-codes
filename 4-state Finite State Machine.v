Design a 4-state Finite State Machine (FSM) for a Power Management Unit (PMU) using Verilog.
The FSM has the following states and transition conditions:
1. RESET (2'b00): When reset_n = 0, the FSM remains in RESET. When reset_n = 1, transition to ACTIVE.
2. ACTIVE (2'b01): If wifi = 1 or sleep_time_out = 1, transition to DEEP_SLEEP. Otherwise, remain in ACTIVE.
3. DEEP_SLEEP (2'b10): If interrupt = 1, transition to CONFIG_ACTIVE. Otherwise, remain in DEEP_SLEEP.
4. CONFIG_ACTIVE (2'b11): If active = 1, transition to ACTIVE. Otherwise, remain in CONFIG_ACTIVE.
Inputs: pmuclk, reset_n, wifi, sleep_time_out, interrupt, active
Output: state[1:0]
Your task
- Write the Verilog RTL code for the FSM.
- Write a testbench to verify all four states and their transitions.
- Display the simulation time, state name, and input values using $display.
Interview follow-up: Why do we use state_name = "RESET" in the testbench instead of assigning the string to state?


// Code your design here
module fsm(input pmuclk,
           input reset_n,
           input wifi,
           input sleep_time_out,
           input interrupt,
           input active,
           output reg[1:0]state);
           parameter reset_state=2'b00;
           parameter active_state=2'b01;
           parameter deep_sleep=2'b10;
           parameter config_active_state=2'b11;
           reg[1:0]next_state;
  always@(posedge pmuclk)
           begin
             if(!reset_n)
             state<=reset_state;
           else
             state<=next_state;
           end
           always@(*)
             begin
               case(state)
                 reset_state:begin
                   if(reset_n==1)
                     next_state=active_state;
                   else if(reset_n==0)
                     next_state=reset_state;
                 end
                 active_state:begin
                   if(sleep_time_out || wifi)
                      next_state=deep_sleep;
                   else
                       next_state=active_state;
                 end
                 deep_sleep:begin
                   if(interrupt)
                     next_state=config_active_state;
                   else 
                     next_state=deep_sleep;
                 end
                 config_active_state:begin
                   if(active)
                     next_state=active_state;
                   else 
                    next_state=config_active_state;
                 end
                 default:next_state=reset_state;
                   endcase
                 end
                 endmodule
                   
//tb

// Code your testbench here
// or browse Examples
module tb();
  reg pmuclk;
  reg reset_n;
  reg wifi;
  reg sleep_time_out;
  reg interrupt;
  reg active;
  wire [1:0]state;
  reg[127:0]state_name;
  fsm dut(.pmuclk(pmuclk),.reset_n(reset_n),.wifi(wifi),.sleep_time_out(sleep_time_out),.interrupt(interrupt),.active(active),.state(state));
  always #5 pmuclk=~pmuclk;
  task display_name;
    begin
    case(state)
      2'b00:state_name="reset_state";
      2'b01:state_name="active_state";
      2'b10:state_name="deep_sleep";
      2'b11:state_name="config_active";
    endcase
      $display("%0t | %s | reset_n=%b wifi=%b sleep=%b interrupt=%b active=%b",
           $time, state_name, reset_n, wifi,
           sleep_time_out, interrupt, active);
    end
  endtask
  initial
    begin
      pmuclk=0;
      reset_n=0;
      wifi=0;
      sleep_time_out=0;
      active=0;
      interrupt=0;
      $display("pmu fsm simulation");
     // $display("time|state|inputs");
      @(posedge pmuclk) #1;
      display_name;
      reset_n=1;
      @(posedge pmuclk) #1;
      display_name;
      sleep_time_out=1;wifi=1;
      @(posedge pmuclk) #1;
      display_name;
    sleep_time_out=0;wifi=0;
      @(posedge pmuclk) #1;
      display_name;
      interrupt=1;
      @(posedge pmuclk) #1;
      display_name;
      interrupt=0;
      @(posedge pmuclk) #1;
      display_name;
      active=1;
      @(posedge pmuclk) #1;
      display_name;
      active=0;
      @(posedge pmuclk) #1;
      display_name;
      @(posedge pmuclk);#1;
      display_name;
      $display(" simulation done");
      $finish;
    end
endmodule                 
                   
                   
                   
                   
                   
                   
                   
                   
                   
                   
                   
                 
