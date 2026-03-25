// Module to generate the HazardControlUnit (Stall + Forwarding) Unit
module HazardControlUnit(MEM_RExecute,ForwardA, ForwardB,stallSignal, WEExecute, WEMemory, WEWriteBack,RA, RB, RdExecute, RdMemory, RdWriteBack);
input MEM_RExecute, WEExecute, WEMemory, WEWriteBack;
output reg [1:0] ForwardA, ForwardB;
input [4:0] RA,RB, RdExecute, RdMemory, RdWriteBack;
output reg stallSignal;	

  Stall DUT_S(MEM_RExecute, ForwardA, ForwardB, stallSignal); 
  ForwardingUnit DUT_FA (WEExecute, MEM_RExecute, WEMemory, WEWriteBack,RA, RdExecute, RdMemory, RdWriteBack,ForwardA);	
  ForwardingUnit DUT_FB (WEExecute, MEM_RExecute, WEMemory, WEWriteBack,RB, RdExecute, RdMemory, RdWriteBack,ForwardB);
endmodule  