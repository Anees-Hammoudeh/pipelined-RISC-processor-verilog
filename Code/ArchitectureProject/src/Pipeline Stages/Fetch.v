// Module for the Fetch Stage
module FetchStage(Clk, Stall, Kill, currentPC, Rs, Immediate12, Offset, PCSelection, Instruction, nextPC);
  
  input Clk, Stall, Kill;
  input [31:0] currentPC, Rs;
  input [11:0] Immediate12;
  input [21:0] Offset;
  input [1:0] PCSelection;
  output reg [31:0] Instruction, nextPC;
  wire [31:0] PC;
  wire [31:0] TempInstruction;										 // currentPC, Offset, Rs, PCSelection, nextPC
  
  InstructionMemory DUT1(currentPC, TempInstruction);
  PCControlUnit DUT2(currentPC,Offset, Rs, PCSelection, PC );
  
	  assign nextPC = (!Stall ? PC : nextPC); // if there`s stall then don`t move
	  assign Instruction = (!Stall & Kill ? 32'h00000000 : TempInstruction);
  always @(posedge Clk) begin
 // 	if (!Stall) begin
   // 	Instruction <= (Kill ? 32'h00000000 : Instruction);
  end


endmodule