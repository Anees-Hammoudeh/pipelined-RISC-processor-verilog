// Module to generate the Control Unit
module control_Unit(Opcode,Extend, BSel, MemR, MemWr, WB, WE, PCSelection, ALUOp, Stall,kill,isCall); 
	
	input Stall;
	input [4:0] Opcode;
	output reg  Extend, BSel, MemR, MemWr, WB, WE,kill,isCall;
	output reg [1:0] PCSelection;
	output reg [2:0] ALUOp;					
							  // For each instruction, here`s all of its signals values
	always @ (*) begin
    if (Stall == 0) begin
      	case (Opcode)
              5'b00000:begin PCSelection = 2'b00;Extend = 1'bx;BSel=1'b0;ALUOp = 3'b000;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b00001:begin PCSelection = 2'b00;Extend = 1'bx;BSel=1'b0;ALUOp = 3'b001;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b00010:begin PCSelection = 2'b00;Extend = 1'bx;BSel=1'b0;ALUOp = 3'b010;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b00011:begin PCSelection = 2'b00;Extend = 1'bx;BSel=1'b0;ALUOp = 3'b011;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b00100:begin PCSelection = 2'b00;Extend = 1'bx;BSel=1'b0;ALUOp = 3'b100;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b00101:begin PCSelection = 2'b00;Extend = 1'b1;BSel=1'b1;ALUOp = 3'b000;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b00110:begin PCSelection = 2'b00;Extend = 1'b0;BSel=1'b1;ALUOp = 3'b010;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b00111:begin PCSelection = 2'b00;Extend = 1'b0;BSel=1'b1;ALUOp = 3'b011;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b01000:begin PCSelection = 2'b00;Extend = 1'b0;BSel=1'b1;ALUOp = 3'b100;MemR=1'b0;MemWr=1'b0;WB=1'b1;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b01001:begin PCSelection = 2'b00;Extend = 1'b1;BSel=1'b1;ALUOp = 3'b000;MemR=1'b1;MemWr=1'b0;WB=1'b0;WE=1'b1;kill=1'b0;isCall=1'b0;end
			5'b01010:begin PCSelection = 2'b00;Extend = 1'b1;BSel=1'b1;ALUOp = 3'b000;MemR=1'b0;MemWr=1'b1;WB=1'bx;WE=1'b0;kill=1'b0;isCall=1'b0;end
			5'b01011:begin PCSelection = 2'b01;Extend = 1'b1;BSel=1'bx;ALUOp = 3'bxxx;MemR=1'b0;MemWr=1'b0;WB=1'bx;WE=1'b0;kill=1'b1;isCall=1'b0;end
			5'b01100:begin PCSelection = 2'b01;Extend = 1'b1;BSel=1'bx;ALUOp = 3'bxxx;MemR=1'b0;MemWr=1'b0;WB=1'bx;WE=1'b0;kill=1'b1;isCall=1'b1;end
			5'b01101:begin PCSelection = 2'b10;Extend = 1'bx;BSel=1'b0;ALUOp = 3'bxxx;MemR=1'b0;MemWr=1'b0;WB=1'bx;WE=1'b0;kill=1'b1;isCall=1'b0;end
			 default:begin PCSelection = 2'b00;Extend = 1'b0;BSel=1'b0;ALUOp = 3'b000;MemR=1'b0;MemWr=1'b0;WB=1'b0;WE=1'b0;kill=1'b0;isCall=1'b0;end
        endcase
    end
    else
	   	begin PCSelection = 2'b00;Extend = 1'b0;BSel=1'b0;ALUOp = 3'b000;MemR=1'b0;MemWr=1'b0;WB=1'b0;WE=1'b0;kill=1'b0;isCall=1'b0;end
  end 	
endmodule
// Module to test the Main Control Unit
module control_Unit_tb;
  reg [4:0] Opcode;
  reg Stall;
  wire Extend, BSel, MemR, MemWr, WB, WE, kill, isCall;
  wire [1:0] PCSelection;
  wire [2:0] ALUOp;

  control_Unit DUT(Opcode,Extend, BSel, MemR, MemWr, WB, WE, PCSelection, ALUOp, Stall,kill,isCall);

  initial begin
    // ADD
    Stall = 0; Opcode = 5'b00000; #5;
    $display("Opcode=%b Stall=%b | PCSelection=%b Extend=%b BSel=%b ALUOp=%b MemR=%b MemWr=%b WB=%b WE=%b kill=%b isCall=%b",Opcode, Stall, PCSelection, Extend, BSel, ALUOp, MemR, MemWr, WB, WE, kill, isCall);

    // LW
    Stall = 0; Opcode = 5'b01001; #5;
    $display("Opcode=%b Stall=%b | PCSelection=%b Extend=%b BSel=%b ALUOp=%b MemR=%b MemWr=%b WB=%b WE=%b kill=%b isCall=%b",Opcode, Stall, PCSelection, Extend, BSel, ALUOp, MemR, MemWr, WB, WE, kill, isCall);

    // SW
    Opcode = 5'b01010; #5;
    $display("Opcode=%b Stall=%b | PCSelection=%b Extend=%b BSel=%b ALUOp=%b MemR=%b MemWr=%b WB=%b WE=%b kill=%b isCall=%b",Opcode, Stall, PCSelection, Extend, BSel, ALUOp, MemR, MemWr, WB, WE, kill, isCall);

    // J
    Stall = 0; Opcode = 5'b01011; #5;
    $display("Opcode=%b Stall=%b | PCSelection=%b Extend=%b BSel=%b ALUOp=%b MemR=%b MemWr=%b WB=%b WE=%b kill=%b isCall=%b",Opcode, Stall, PCSelection, Extend, BSel, ALUOp, MemR, MemWr, WB, WE, kill, isCall);

    // CALL 
 	Stall = 0; Opcode = 5'b01100; #5;
    $display("Opcode=%b Stall=%b | PCSelection=%b Extend=%b BSel=%b ALUOp=%b MemR=%b MemWr=%b WB=%b WE=%b kill=%b isCall=%b",Opcode, Stall, PCSelection, Extend, BSel, ALUOp, MemR, MemWr, WB, WE, kill, isCall);
	 end
endmodule

