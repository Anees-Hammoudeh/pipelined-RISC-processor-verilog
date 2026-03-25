// Module to check whether we have a stall or not (mainly checking the LW instruction) 
module Stall(MEM_RExecute,ForwardA,ForwardB,stallSignal);
input MEM_RExecute;
input [1:0] ForwardA, ForwardB;
output reg stallSignal;

initial stallSignal = 1'b0;
	
 always @(*) begin 
    if (MEM_RExecute == 1 && ( (ForwardA == 1) || (ForwardB == 1)) )	 // Forward = 1 which means that Load in the Execution stage and we need its result in Decode stage
      	stallSignal = 1; 
	else  stallSignal = 0;
		  
  end  
endmodule 

// Module to test the Stalling unit
module Stall_tb;
  reg MEM_RExecute;
  reg [1:0] ForwardA, ForwardB;
  wire stallSignal;

  Stall DUT (MEM_RExecute,ForwardA,ForwardB,stallSignal);

  initial begin
    // No load -> no stall
    MEM_RExecute = 0; ForwardA = 0; ForwardB = 0; #5;
    $display("    MEM_RExec = %b      ForwardA = %b   ForwardB = %b   |   Stall = %b", MEM_RExecute, ForwardA, ForwardB, stallSignal);
    // Load, but no forwarding -> no stall
    MEM_RExecute = 1; ForwardA = 0; ForwardB = 0; #5;
    $display("    MEM_RExec = %b      ForwardA = %b   ForwardB = %b   |   Stall = %b", MEM_RExecute, ForwardA, ForwardB, stallSignal);
    // Load + ForwardA -> stall
    MEM_RExecute = 1; ForwardA = 1; ForwardB = 0; #5;
    $display("    MEM_RExec = %b      ForwardA = %b   ForwardB = %b   |   Stall = %b", MEM_RExecute, ForwardA, ForwardB, stallSignal);
    // Load + ForwardB -> stall
    MEM_RExecute = 1; ForwardA = 0; ForwardB = 1; #5;
    $display("    MEM_RExec = %b      ForwardA = %b   ForwardB = %b   |   Stall = %b", MEM_RExecute, ForwardA, ForwardB, stallSignal);
    // Load + both -> stall
    MEM_RExecute = 1; ForwardA = 1; ForwardB = 1; #5;
    $display("    MEM_RExec = %b      ForwardA = %b   ForwardB = %b   |   Stall = %b", MEM_RExecute, ForwardA, ForwardB, stallSignal);

    $finish;
  end
endmodule
