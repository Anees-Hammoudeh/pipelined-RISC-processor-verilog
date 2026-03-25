// To execute an instruction or not
module PredicateComparator (input [31:0] BusP, input [4:0] RP,output reg PExecute);
  
  always @(*) begin
    if(RP == 0 || BusP != 0) PExecute = 1;
    else PExecute = 0; 
  end
endmodule 

// To execute an instruction or not testbench
module PredicateComparator_tb();
	reg [31:0] BusP;
	reg [4 :0] RP;
	wire PExecute;
	
	PredicateComparator DUT(BusP, RP,PExecute);
	
	initial begin
		BusP = 32'hABCDEF58;
		RP = 5'd7;
		$monitor("time = %0d, BusP = %h, RP = %0d ,PExecute = %b",$time, BusP, RP, PExecute);
		#10; BusP = 32'h0;
		#10; BusP = 32'hABCD; RP = 0;
	end			   
endmodule
	