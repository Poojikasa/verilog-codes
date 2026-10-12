A CAM is a type of memory that allows searching by content rather than by address. Instead of giving an address to fetch stored data, the user provides a data key, and the CAM returns whether it exists in the memory and, if so, the index of the first match.
Specifications
Parameters:
- Depth = 16: Number of entries.
- Width = 8: Number of bits per entry.
- ADDR_WIDTH = 4: Number of bits needed to index the CAM, since \(2^4 = 16\).
Ports:
- clk: System clock (synchronous write/search).
- rst: Reset signal.
- wr_en: Write enable; when high, write data into memory at wr_addr.
- wr_addr[ADDR_WIDTH-1:0]: Write address.
- din[WIDTH-1:0]: Data input to be written.
- search_en: When high, performs a search operation.
- search_key[WIDTH-1:0]: The data key to search for.
- match: Asserted (1) if at least one entry matches search_key.
- match_index[ADDR_WIDTH-1:0]: The lowest index where a match is found.
Task
Design the CAM in Verilog according to the above specifications. Write a testbench to verify the write and search operations, including cases where the search key exists in multiple memory locations and where it does not exist.


module cam(input clk,rst,wr_en,search_en,
           input[3:0]wr_addr,
           input[7:0]wr_data,
           input[7:0]search_data,
           output reg match,
           output reg[3:0]match_key);
  reg [7:0]mem[15:0];
  reg found;
  integer i;
 // reg [3:0]count;
  always@(posedge clk)
    begin
      if(rst)
        begin
      found=0;
      match<=0;
      match_key<=0;
      for(i=0;i<16;i++)
        begin
          mem[i]<=8'd0;
        end
       end
     else
       begin
      if(wr_en)
        //begin
          mem[wr_addr]<=wr_data;
        end
        
  if(search_en)
    begin
      found=0;
      match_key<=0;
      match<=0;
      for(i=0;i<16;i++)
        begin
          if(!found &&search_data==mem[i])
  begin
    match_key<=i;
    match<=1;
    found=1;
  end
        end
        end
    end
   // end
      endmodule

tb
// Code your testbench here
// or browse Examples
module tb();
  reg clk,rst,wr_en,search_en;
  reg[3:0]wr_addr;
  reg[7:0]wr_data;
  reg[7:0]search_data;
  wire match;
  wire [3:0]match_key;
  integer j;
  cam dut(clk,rst,wr_en,search_en,wr_addr,wr_data,search_data,match,match_key);
  initial
    begin
      clk=0;
      forever #5 clk=~clk;
    end
  task initialize();
    begin
      {wr_en,wr_data,wr_addr,search_en,search_data}=0;
    end
  endtask
  task reset_dut();
    begin
      @(negedge clk);
      rst=1'b1;
      @(negedge clk);
      rst=1'b0;
    end
  endtask
  
    task write(input en,input[3:0]addr,input[7:0]data);
      begin
        @(negedge clk);
        wr_en=en;
        wr_addr=addr;
        wr_data=data;
      end
    endtask
    task search(input en,input[7:0]data);
      begin
        @(negedge clk);
        search_en=en;
        search_data=data;
        //repeat(16)
        @(negedge clk);
        search_en=0;
      end
    endtask
    initial
      begin
        initialize;
        reset_dut();
        write(1,0,0);
        #10;
        for(j=2;j<16;j++)
          begin
            write(1,j,2);
            #10;
          end
        search(1,2);
        #10;
        write(1,3,10);
        #10;
        write(1,5,10);
        #10;
        search(1,10);
        #10;
        write(1,13,15);
        #10;
        write(1,15,13);
        #10;
        search(1,15);
        #10;
      end
  initial $monitor("wr_en=%d,search_en=%d,wr_addr=%d,wr_data=%d,search_data=%d,match=%d,match_key=%d",wr_en,search_en,wr_addr,wr_data,search_data,match,match_key);
 // end
  //end
  initial
  #1000 $finish;
endmodule
        
      
      
      
      
      
      
      
          
    
      
