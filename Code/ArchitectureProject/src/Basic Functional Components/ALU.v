//Mdoule For ALU 
module ALU(A,B,ALUOp,Res);
  input [31:0] A, B;
  input [2:0] ALUOp;
  output reg [31:0] Res;
  
  always @(*) begin
    case (ALUOp)
      3'b000: Res = A + B;
      3'b001: Res = A - B;
      3'b010: Res = A | B;
      3'b011: Res = ~(A | B);
      3'b100: Res = A & B;	 
      default: Res = 0;	  // wrong ALUOp would result in a zero result
    endcase
  end
endmodule

//test the ALU component
module ALU_tb();
  reg [31:0] A, B;
  reg [2:0] ALUOp;
  wire [31:0] Res;
  ALU DUT(A, B, ALUOp, Res);
initial begin
    A = 32'd8;B = 32'd4;
    // ADD
    ALUOp = 0;
    #20;
    $display("ADD: A = %0d, B = %0d, Result(in decimal) = %0d, in binary = %0b", A, B, Res, Res);
    // SUB
    ALUOp = 1;
    #20;
    $display("SUB: A = %0d, B = %0d, Result(in decimal) = %0d, in binary = %0b", A, B, Res, Res);
    // OR
    ALUOp = 2;
    #20;
    $display("OR:  A = %0d, B = %0d, Result(in decimal) = %0d, in binary = %0b", A, B, Res, Res);
    // NOR
    ALUOp = 3;
    #20;
    $display("NOR: A = %0d, B = %0d, Result(in decimal) = %0d, in binary = %0b", A, B, Res, Res);
    // AND
    ALUOp = 4;
    #20;
    $display("AND: A = %0d, B = %0d, Result(in decimal) = %0d, in binary = %0b", A, B, Res, Res);
	// No operation with this ALUOp, so it`ll be default with result = 0 :)
    ALUOp = 5;
    #20;
    $display("invalid ALU opcode -> A = %0d, B = %0d, Result = %0d", A, B, Res);
    $finish;
  end
endmodule
