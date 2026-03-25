// Module to generate a 4X1 MUX
module mux4x1 (A,B,C,D,Selection, Out);
	input [31:0] A,B,C,D;
	input [1:0] Selection;
	output reg [31:0] Out;
	 always @(*)
	case (Selection)
		2'b00:  Out = A;
		2'b01:  Out = B;
		2'b10:  Out = C;
		2'b11:  Out = D;
		default: Out = 0;
		endcase
endmodule
//Module to generate PC control Unit 
module PCControlUnit(currentPC, Offset, Rs, PCSelection, nextPC);	
  input [31:0] currentPC, Rs;
  input [21:0] Offset;
  input [1:0] PCSelection;
  output [31:0]nextPC;	  		// PC + 1, PC + Signed(Offset), Rs, 0
	  mux4x1 DUT2 (currentPC+1, currentPC +	{{10{Offset[21]}},Offset}, Rs, 32'b0, PCSelection, nextPC);	// PC = PC + 1,, PC = [31:22] PC + offset,,, PC = Rs;
endmodule
// Module to test the PC Control Unit
module PCControlUnit_tb;
  reg [31:0] currentPC, PCDecode, Rs;
  reg [21:0] Offset;
  reg [1:0] PCSelection;
  wire [31:0]NextPC;
  
  PCControlUnit DUT(currentPC, Offset, Rs, PCSelection, NextPC); 
  
  initial begin					
	  currentPC = 32'd100; Rs = 32'd27; Offset = 22'd4; PCSelection = 2'b00;
	  
	  $display("Current PC = 100, Rs = 27, and Offset = 4");
	  
	    repeat (4) begin
      #10;
      $display("At time %0t, for Current PC = 100, if PCSelection = %0d -> Next PC = %0d ", $time, PCSelection, NextPC);
      PCSelection = PCSelection + 1;
    end

    $finish;
  end
endmodule
	  
	  
	  
	  