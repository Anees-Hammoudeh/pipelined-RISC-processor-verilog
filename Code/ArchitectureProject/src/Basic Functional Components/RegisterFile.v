module RegFile(RA, RB, RP,RW, PC, isCall, BusW, RegWr, clk, BusA, BusB, BusP);
    input  [4:0] RA, RB, RP, RW;
    input  [31:0] BusW, PC;
    input  RegWr, clk, isCall;
    output reg [31:0] BusA, BusB, BusP;
    reg [31:0] Registers [31:0];  
	
	// Reading at Negative Edge Clock :)
	always @(negedge clk) begin	
		if (RA == 0 ) BusA = 32'd0;		 // Hardwired to 0
		else if (RA == 30) BusA = PC;	// Hardwired to PC
		else BusA = Registers[RA];
									   
		if (RB == 0 ) BusB = 32'd0;
		else if (RB == 30) BusB = PC;
		else BusB = Registers[RB];
			
		if (RP == 0 ) BusP = 32'd0;
		else if (RP == 30) BusP = PC;
		else BusP = Registers[RP];
	end
	
	integer i;
    initial
        for (i = 0; i < 32; i = i + 1)
            Registers[i] = 0;

    always @(posedge clk) begin
        if (RegWr && RW != 0 && RW != 30 && RW != 31) // Can`t modify the value of registers 0, 30, and 31
            Registers[RW] = BusW; 
			if (isCall)			// Special case for CALL instruction
				Registers[31] = PC + 1;
	end

endmodule
//test Register File
module RegFile_tb;
    reg  [4:0]  RA, RB, RP, RW;
    reg  [31:0] BusW, PC;
    reg         RegWr, clk, isCall;
    wire [31:0] BusA, BusB, BusP;

    RegFile DUT (RA, RB, RP, RW, PC, isCall, BusW, RegWr, clk, BusA, BusB, BusP);
    always #5 clk = ~clk;
    initial begin 
		
		clk = 0;
        RegWr = 0; isCall = 0;
        RA = 0; RB = 0; RP = 0;

        // write R22
        RW = 5'd22; BusW = 32'hAAAABCF5; RegWr = 1;
        #10;

        // write R26
        RW = 5'd26; BusW = 32'h12345678;
        #10;

        RegWr = 0;   // start reading

        // read R22, R26, R0
        RA = 5'd22;
        RB = 5'd26;
        RP = 5'd0;
        #10;
        $display("R22 = %h", BusA);
        $display("R26 = %h", BusB);
        $display("R0  = %h", BusP);


        $finish;
    end
endmodule
  