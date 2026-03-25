// Module to read/modify the Instruction Memory from a file
module DataMemory(Clk,Data_in,Address,MemWr,MemRd,Data_out);
  input Clk, MemWr, MemRd;
  input [31:0] Data_in, Address;
  output reg [31:0] Data_out;
  reg [31:0] RAM[0:65535];		// RAM = Random Access Memory, we can Read and Modify data
  initial 
    $readmemh("DataMemoryFile.dat",RAM);
  always @(*) begin
	  if (MemRd) Data_out = RAM[Address];	// Read the data at the memory only when the Signal MemRd is 1
	  else Data_out = 32'h00000000;
	end
  always @(posedge Clk) begin	
	if(MemWr) begin
	  RAM[Address] <= Data_in; 				// Modify the data at the memory only when the Signal MemWr is 1
	  end
  end
endmodule
// Module to test if we read/modify the Instructions from the file correctly
module DataMemory_tb; 
	reg Clk, MemWr, MemRd;
	reg [31:0] Address, Data_in;
	wire [31:0] Data_out;
	DataMemory DUT(Clk,Data_in,Address,MemWr,MemRd,Data_out);
	initial begin	  
		Address = 3; Data_in = 32'hFEFE1010; MemWr = 1;
		$monitor("time = %0d, 	Address = %h, Data_in = %h, MemWrite = %b, MemRead = %b, Data_out = %h",$time, Address, Data_in, MemWr, MemRd, Data_out);
		Clk = 0;
		#10; Address = 0; MemWr = 1; MemRd = 0; Data_in = 32'hABCDEF58;
		#15; Address = 0; MemWr = 0; MemRd = 1; Data_in = 32'hxxxxxxxx;
		#15; Address = 5; MemWr = 0; MemRd = 1; Data_in = 32'hxxxxxxxx;
	end	
	always #5 Clk = ~Clk;
		
endmodule