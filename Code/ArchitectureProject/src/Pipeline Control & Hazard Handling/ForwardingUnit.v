// Module to generate the Forwarding Unit
module ForwardingUnit(WEExecute, MEM_RExecute, WEMemory, WEWriteBack,Rs, RdExecute, RdMemory, RdWriteBack,Forward);  
input WEExecute, MEM_RExecute, WEMemory, WEWriteBack;
input [4:0] Rs, RdExecute, RdMemory, RdWriteBack;
output reg [1:0] Forward;
always @(*) begin
	Forward = 0;
    if(WEExecute === 1'b1 && Rs === RdExecute && RdExecute!=0 && RdExecute!=30 && RdExecute!=31) Forward = 2'b01;
    else if(WEMemory === 1'b1 && Rs === RdMemory && RdMemory !=0 && RdMemory!=30 && RdMemory!=31) Forward = 2'b10;
    else if(WEWriteBack === 1'b1  && Rs === RdWriteBack && RdWriteBack !=0 && RdWriteBack !=30 && RdWriteBack !=31) Forward = 2'b11;
  end
endmodule

// Module to test the Forwarding Unit
module ForwardingUnit_tb;
  reg WEExecute, WEMemory, WEWriteBack, MEM_RExecute;
  reg [4:0] Rs, RdExecute, RdMemory, RdWriteBack;
  wire [1:0] Forward;
  
  ForwardingUnit DUT(WEExecute, MEM_RExecute, WEMemory, WEWriteBack,Rs, RdExecute, RdMemory, RdWriteBack,Forward);

  initial begin
    WEExecute=0; WEMemory=0; WEWriteBack=0;
    Rs=1; RdExecute=2; RdMemory=3; RdWriteBack=4; #5;
    $display(" WEExecute = %d WEMemory = %d WEWriteBack = %d Rs=%d RdE=%d RdM=%d RdW=%d | Forward=%b",WEExecute, WEMemory, WEWriteBack,Rs, RdExecute, RdMemory, RdWriteBack, Forward);
    // Execute stage forwarding
    WEExecute=1; WEMemory=0; WEWriteBack=0;
    Rs=5; RdExecute=5; #5;
    $display(" WEExecute = %d WEMemory = %d WEWriteBack = %d Rs=%d RdE=%d RdM=%d RdW=%d | Forward=%b",WEExecute, WEMemory, WEWriteBack,Rs, RdExecute, RdMemory, RdWriteBack, Forward);
    // Memory stage forwarding
    WEExecute=0; WEMemory=1; WEWriteBack=0;
    Rs=6; RdMemory=6; #5;
    $display(" WEExecute = %d WEMemory = %d WEWriteBack = %d Rs=%d RdE=%d RdM=%d RdW=%d | Forward=%b",WEExecute, WEMemory, WEWriteBack,Rs, RdExecute, RdMemory, RdWriteBack, Forward);
    // Write-back stage forwarding
    WEMemory=0; WEWriteBack=1;
    Rs=7; RdWriteBack=7; #5;
    $display(" WEExecute = %d WEMemory = %d WEWriteBack = %d Rs=%d RdE=%d RdM=%d RdW=%d | Forward=%b",WEExecute, WEMemory, WEWriteBack,Rs, RdExecute, RdMemory, RdWriteBack, Forward);
  end
endmodule



/*
If      
((Rs != 0) and (Rs == Rd2) and (EX.RegWr))  ForwardA = 1
Else if ((Rs != 0) and (Rs == Rd3) and (MEM.RegWr)) ForwardA = 2
Else if ((Rs != 0) and (Rs == Rd4) and (WB.RegWr))  ForwardA = 3
Else    
ForwardA = 0
If      
((Rt != 0) and (Rt == Rd2) and (EX.RegWr))  ForwardB = 1
Else if ((Rt != 0) and (Rt == Rd3) and (MEM.RegWr)) ForwardB = 2
Else if ((Rt != 0) and (Rt == Rd4) and (WB.RegWr)) ForwardB = 3
Else    
ForwardB = 0
*/