// Module for the Decode Stage
module DecodeStage(clk,Instruction, BusWWriteBack, ALUForward, MemForward, PCDecode, WEWriteBack, WE_Execute, WE_Mem, MemR_Execute, Rd_Execute, Rd_Mem, Rd_WriteBack,WB, MemRd, MemWr, WE, ALUop, PCSelection, A, B, RegStore, Stall, kill, Imm12, Offset);

  input clk,WEWriteBack, WE_Execute, WE_Mem, MemR_Execute;
  input [31:0] Instruction, BusWWriteBack, ALUForward, MemForward, PCDecode;
  input [4:0] Rd_Execute, Rd_Mem, Rd_WriteBack;	

  output reg WB, MemRd, MemWr, WE, Stall, kill;
  output reg [1:0] PCSelection;
  output reg [2:0] ALUop;
  output reg [31:0] A, B, RegStore;
  output reg [11:0] Imm12;
  output reg [21:0] Offset;

  wire B_sel, Extend, PExecute, MemWr_temp, isCall;
  wire [4:0] Opcode;
  wire [4:0] Rp, Rd, Rs, Rt;
  reg  [4:0] Ra, Rb;

  wire [31:0] ExtendOut, BusA, BusB, BusP;
  wire [1:0] ForwardA, ForwardB;
  wire WETemp, MemRdTemp;

  wire stallHazard;
  wire killCU;

  decodeInst DUT1(Instruction, Opcode, Rp, Rd, Rs, Rt, Imm12, Offset);

  control_Unit DUT2(Opcode, Extend, B_sel,MemRdTemp, MemWr_temp,WB, WETemp,PCSelection, ALUop,stallHazard,killCU, isCall); 
  
  assign BusPForwarding = (WE_Execute && Rd_Execute == Rp && Rp != 0 && Rp != 30 && Rp !=31) ? ALUForward :
  (WE_Mem && Rd_Mem == Rp && Rp != 0 && Rp != 30 && Rp != 31) ? MemForward :
  (WEWriteBack && Rd_WriteBack == Rp && Rp != 0 && Rp != 30 && Rp != 31) ? BusWWriteBack :
  BusP;
  				

  PredicateComparator DUT3(BusPForwarding, Rp, PExecute);

  always @(*) begin
	  if (Instruction == 32'hFFFFFFFF) begin  // the instruction that ends the programs
		  #53 $finish;	  end // to ensure 5 more cycles
    Ra = Rs;
    if (MemWr_temp) Rb = Rd; // for store, Rb comes from Rd, otherwise from Rt :)
    else            Rb = Rt;
  end

  always @(*) begin				 // turn off the important signals if the predicate test fails
    MemWr = MemWr_temp & PExecute;
    WE    = WETemp     & PExecute;
    MemRd = MemRdTemp  & PExecute;

    // Forwarding muxes for A and B
    case (ForwardA)
      2'b00: A = BusA;
      2'b01: A = ALUForward;
      2'b10: A = MemForward;
      2'b11: A = BusWWriteBack;
    endcase

    case (ForwardB)
      2'b00: B = BusB;
      2'b01: B = ALUForward;
      2'b10: B = MemForward;
      2'b11: B = BusWWriteBack;
    endcase
	
    RegStore = B;
    if (B_sel) B = ExtendOut;

    Stall = stallHazard;
    kill  = killCU;
  end

  Extend DUT4(Extend, Imm12, ExtendOut);

  RegFile DUT5(Ra, Rb, Rp,Rd_WriteBack, PCDecode, isCall, BusWWriteBack,WEWriteBack, clk,BusA, BusB, BusP);	
  
  HazardControlUnit DUT6(MemR_Execute,ForwardA, ForwardB,stallHazard,WE_Execute, WE_Mem, WEWriteBack,Ra, Rb, Rd_Execute, Rd_Mem, Rd_WriteBack);

endmodule
