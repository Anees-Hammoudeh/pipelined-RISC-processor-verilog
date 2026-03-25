// Module for the buffer between the stages Fetch and Decode IF/ID :)
module IF_ID(Clk,InstructionFetch, PCFetch, Stall, Kill, InstructionDecode, PCDecode);
  input Clk,Stall,Kill;
  input [31:0] InstructionFetch,PCFetch;
  output reg [31:0] InstructionDecode, PCDecode;
  
  always@(posedge Clk) begin	 // buffer the instruction and the PC from the fetch stage into the decode stage
    if (~Stall) begin
	  if (Kill) InstructionDecode <= 32'h00000000; // add $0, $0, $0 ,, 0000 0000 0000 0000 0000 0000 0000 0000 00000000 (the NOP that we chose)
	  else InstructionDecode <= InstructionFetch;
      PCDecode <= PCFetch;
    end
  end
endmodule