// Module for the buffer between the stages Fetch and Decode Mem/WB :)
module MEM_WB(Clk, WEMemory,RdMemory,DataMemory,WEWriteBack,RdWriteBack,DataWriteBack);
			  
	input Clk, WEMemory;
	input [4:0] RdMemory;
	input [31:0] DataMemory;
	output reg WEWriteBack;
	output reg [4:0] RdWriteBack;
	output reg [31:0] DataWriteBack;
	
  always @(posedge Clk) begin // // buffer the values from the memory stage into the writeback stage
    WEWriteBack <= WEMemory;
    RdWriteBack <= RdMemory;
    DataWriteBack <= DataMemory;
  end
endmodule