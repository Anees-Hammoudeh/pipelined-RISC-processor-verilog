// Module to read the Instruction Memory from a file
module InstructionMemory(address, inst);
  input [31:0] address;
  output reg [31:0] inst;
  reg [31:0] ROM [0:65535]; //  ROM = Read Only Memory, we can only Read instructions not modify them
  initial 
    $readmemh("InstructionMemoryFile.dat",ROM);	   // The file that we`re reading the instructions from
  always @(*)  
    inst = ROM[address];  // ROM[PC]
endmodule
// Module to test if we read the Instructions from the file correctly
module InstructionMemory_tb; 
	reg [31:0] address;
	wire [31:0] inst;
	InstructionMemory DUT(address, inst);
	initial begin
		address = 0;
		$monitor("time = %0d,		Address = %h ===> 		MEM[address] = Instruction = %h",$time, address, inst);
		repeat(9) begin
			#(10);
			address = address + 1;
		end	
	end	   
endmodule