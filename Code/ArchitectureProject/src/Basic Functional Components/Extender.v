// Signed/Unsigned Immediate Extender Module
module Extend(Extend,Imm12,out32);
  input Extend;  // Extend signal to check whether to extend the immediate with signed or unsigned bits
  input [11:0] Imm12;
  output reg [31:0] out32;
  
  always @(*) begin
		if (!Extend) out32 = {20'b0, Imm12};
	else out32 = {{20{Imm12[11]}}, Imm12};

  end
  
endmodule
// Signed/Unsigned Immediate Extender Testbench
module Extender_tb;
	reg Extend;
	reg [11:0] Imm12;
	wire [31:0] out32;
	
	Extend DUT(Extend,Imm12,out32);
	
	initial begin	 
		Imm12 = 12'b110101111010;
		Extend = 0;
		$monitor("time = %0d, Extend = %b, Immediate12 = %b, Extender_out32 = %b",
         $time, Extend, Imm12, out32);
		
		#10; Extend = 1; Imm12 = 12'b110101101010;  
		#10; Extend = 0; Imm12 = 12'b110101101010;
		#10; Extend = 1; Imm12 = 12'b010101101010;
		#10; Extend = 1; Imm12 = 12'b110101101010;
		#10; Extend = 0; Imm12 = 12'b010101101010;
	end
endmodule
	