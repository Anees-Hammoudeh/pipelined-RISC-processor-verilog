// Module for the Execution Stage 
module ExecutionStage(WEDecode, MemWrDecode, MemRDecode, WBDecode,RdDecode, ALUopDecode,ADecode, BDecode, RegStoreDecode,WE, MemWr, MemR,WB,Rd,RegStore, Result);
  
  input WEDecode, MemWrDecode, MemRDecode, WBDecode;
  input [4:0] RdDecode; 
  input [2:0] ALUopDecode;
  input [31:0] ADecode, BDecode, RegStoreDecode;
  output reg WE, MemWr, MemR, WB; 
  output reg [4:0] Rd;
  output reg [31:0] RegStore, Result;
  
  always @(*) begin
  Rd = RdDecode;
  WE = WEDecode;
  MemR = MemRDecode;
  MemWr = MemWrDecode; 
  RegStore = RegStoreDecode;
  WB = WBDecode;
  end
  
  ALU DUT(ADecode,BDecode,ALUopDecode,Result);
  
endmodule