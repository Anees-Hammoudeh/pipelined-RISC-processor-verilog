//module to decode the Instruction
module decodeInst(Instruction,Opcode, Rp, Rd,Rs, Rt,Imm12, Offset);
  input [31:0] Instruction;
  output [4:0] Opcode;
  output [4:0] Rp, Rd,Rs, Rt;
  output [11:0] Imm12;
  output [21:0] Offset; 
  assign Opcode = Instruction[31:27]; // Most 5 bits of each instruction are Opcode
  assign Rp = Instruction[26:22]; 	  // Second most 5 bits of each instruction are Rp
  assign Offset = Instruction[21:0];  // Least 22 bits in J-Type are Offset
  assign Rd = Instruction[21:17];	  // Bits from 21 to 17 in both R-Type and I-Type are Rd
  assign Rs = Instruction[16:12];	  // Bits from 16 to 12 in both R-Type and I-Type are Rs
  assign Imm12 = Instruction[11:0];	  // Least 12 bits in I-Type are Immediate
  assign Rt = Instruction[11:7];	  // Bits from 11 to 7 in R-Type are Rt, the remaining 7 bits are unused
endmodule	   
// module to test the decoding of the instruction
module decodeInst_tb;
    reg  [31:0] Instruction;
    wire [4:0]  Opcode, Rp, Rd, Rs, Rt;
    wire [11:0] Imm12;
    wire [21:0] Offset;
    decodeInst DUT (Instruction,Opcode, Rp, Rd,Rs, Rt,Imm12, Offset);
    initial begin
        // R-Type
        Instruction = 32'b00000_00001_00010_00011_00100_0000000;
        #10;
        $display("Instruction = %b", Instruction);
        if (Opcode <= 4 || Opcode == 14)
            $display("R-Type | Op=%0d Rp=%0d Rd=%0d Rs=%0d Rt=%0d Unused=%b",
                     Opcode, Rp, Rd, Rs, Rt, Instruction[6:0]);
		$display("");
        // I-Type
        Instruction = 32'b00101_00001_00010_00011_000000001010;
        #10;
        $display("Instruction = %b", Instruction);
        if (Opcode >= 5 && Opcode <= 11)
            $display("I-Type | Op=%0d Rp=%0d Rd=%0d Rs=%0d Imm12=%0d",
                     Opcode, Rp, Rd, Rs, Imm12);
		$display("");
        // J-Type 
        Instruction = 32'b01100_00001_0000000000000000000001;
        #10;
        $display("Instruction = %b", Instruction);
        if (Opcode == 12 || Opcode == 13)
            $display("J-Type | Op=%0d Rp=%0d Offset=%0d",
                     Opcode, Rp, Offset);
        $finish;
    end
endmodule
  
	  