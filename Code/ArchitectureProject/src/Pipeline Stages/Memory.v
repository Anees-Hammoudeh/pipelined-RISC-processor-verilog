// Module for the Memory Stage and the WB Mux stage
module MemoryStage(clk, WE_EX, MemR_EX, MemWr_EX, WB_EX,Rd_EX,RegStore, Result,DATA, WE,Rd);
  input clk, WE_EX, MemR_EX, MemWr_EX, WB_EX;
  input [4:0] Rd_EX;
  input [31:0] RegStore, Result;
  output reg [31:0] DATA; 
  output reg WE; 
  output reg [4:0] Rd;
  wire [31:0] memoryData;
  
  
  always @(*) begin
   Rd = Rd_EX;
   WE = WE_EX;
  end
  
  DataMemory DUT(clk,RegStore,Result,MemWr_EX,MemR_EX, memoryData); // DataMemory(Clk,Data_in,Address,MemWr,MemRd,Data_out)
 
  always @(*)
    if(!WB_EX) DATA = memoryData; // if the signal = 0, read from the memory, else read from the ALU Result :)
    else DATA = Result;
  
endmodule