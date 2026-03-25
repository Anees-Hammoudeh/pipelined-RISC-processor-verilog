// Module for the buffer between the stages Decode and Execute ID/EX :)
module ID_EX(Clk,Stall,PExecute, WBDecode, ALUopDecode, RegStoreDecode, BDecode, ADecode, Mem_WDecode, Mem_RDecode, WEDecode, RdDecode, RdExecute, WEExecute, Mem_RExecute, Mem_WExecute, AExecute, BExecute, RegStoreExecute, ALUopExecute, WBExecute);
  input Clk, Stall,PExecute, WEDecode, Mem_RDecode, Mem_WDecode, WBDecode;
  input [31:0] ADecode, BDecode, RegStoreDecode; 
  input [2:0] ALUopDecode;
  input [4:0] RdDecode;
  
  output reg WEExecute, Mem_RExecute, Mem_WExecute, WBExecute;
  output reg [31:0] AExecute, BExecute, RegStoreExecute; 
  output reg [2:0] ALUopExecute;
  output reg [4:0] RdExecute;
  																	
  always @(posedge Clk) begin  // buffer the values from the decode stage into the execution stage
      WEExecute <= WEDecode;
      Mem_RExecute <= Mem_RDecode;
      Mem_WExecute <= Mem_WDecode;	
      WBExecute <= WBDecode;
      AExecute <= ADecode;
      BExecute <= BDecode;
      RegStoreExecute <= RegStoreDecode;
      RdExecute <= RdDecode;
      ALUopExecute <= ALUopDecode;  
	  if (Stall) begin	   // if Stall then turn off the important signals such as WE, MEMRd, and MemWr
	  WEExecute = 0;
      Mem_RExecute = 0;
      Mem_WExecute = 0;	
	end
    end
endmodule