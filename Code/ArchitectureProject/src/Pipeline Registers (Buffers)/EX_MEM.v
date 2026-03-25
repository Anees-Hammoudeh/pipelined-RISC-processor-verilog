// Module for the buffer between the stages Execute and Memory EX/Mem :)
module EX_Mem(Clk,WEExecute, Mem_RExecute, Mem_WExecute, WBExecute, RdExecute,RegStoreExecute, ResultExecute, WEMemory, Mem_RMemory, Mem_WMemory, WBMemory,RdMemory,RegStoreMemory, ResultMemory);
			 
	input Clk, WEExecute, Mem_RExecute, Mem_WExecute, WBExecute;
	input [4:0] RdExecute;
    input [31:0] RegStoreExecute, ResultExecute;
	output reg WEMemory, Mem_RMemory, Mem_WMemory, WBMemory;	
	output reg [4:0] RdMemory;
	output reg [31:0] RegStoreMemory, ResultMemory;
	
  always @(posedge Clk) begin	  // // buffer the values from the execution stage into the memory stage
    WEMemory <= WEExecute; 
    Mem_RMemory <= Mem_RExecute; 
    Mem_WMemory <= Mem_WExecute;
    WBMemory <= WBExecute;
    RdMemory <= RdExecute;
    RegStoreMemory = RegStoreExecute;
    ResultMemory <= ResultExecute;
  end
endmodule