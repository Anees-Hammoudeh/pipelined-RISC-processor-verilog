// Our Pipeline designnnnnnnnnnnnnnnnnnnnnnnnn
module PipelinedProcessor(input Clk);

  reg  [31:0] currentPC;
  wire [31:0] nextPC;

  wire [31:0] InstructionF;

  wire [31:0] InstructionD, PCD;

  wire WB_D, MemRd_D, MemWr_D, WE_D, Stall_D, Kill_D;
  wire [1:0]  PCSel_D;
  wire [2:0]  ALUop_D;
  wire [31:0] A_D, B_D, RegStore_D;
  wire [11:0] Imm12_D;
  wire [21:0] Offset_D;

  wire [4:0]  Opcode_t, Rp_t, Rd_Decoded, Rs_t, Rt_t;
  wire [11:0] Imm12_t;
  wire [21:0] Offset_t;
  
  decodeInst DUTDecode(InstructionD, Opcode_t, Rp_t, Rd_Decoded, Rs_t, Rt_t, Imm12_t, Offset_t);

  wire WE_E, MemR_E, MemW_E, WB_E;
  wire [4:0]  Rd_E;
  wire [2:0]  ALUop_E;
  wire [31:0] A_E, B_E, RegStore_E;

  wire WE_EX, MemR_EX, MemWr_EX, WB_EX;
  wire [4:0]  Rd_EX;
  wire [31:0] RegStore_EX, Result_EX;

  wire WE_M, MemR_M, MemWr_M, WB_M;
  wire [4:0]  Rd_M;
  wire [31:0] RegStore_M, Result_M;

  wire [31:0] DATA_M;
  wire WE_M_out;
  wire [4:0]  Rd_M_out;

  wire  WE_W;
  wire [4:0]  Rd_W;
  wire [31:0] Data_W;

  wire [31:0] ALUForward = Result_EX;  
  wire [31:0] MemForward = DATA_M;    
  wire [31:0] BusWWriteBack = Data_W; 
  
  // FetchStage(Clk, Stall, Kill, currentPC, Rs, Immediate12, Offset, PCSelection, Instruction, nextPC);
  FetchStage DUTS1(Clk, Stall_D, Kill_D,currentPC,A_D,Imm12_D,Offset_D,PCSel_D,InstructionF,nextPC);

  // PC register update (to freeze and not go on and take the next PC value on Stall)
  initial
	  currentPC = 0;
  always @(posedge Clk) begin
    if (!Stall_D) currentPC <= nextPC;
  end
  
  // IF_ID(Clk,InstructionFetch, PCFetch, Stall, Kill, InstructionDecode, PCDecode);
  IF_ID DUTB1(Clk,InstructionF,currentPC,Stall_D,Kill_D,InstructionD,PCD);
  
  // DecodeStage(clk,Instruction, BusWWriteBack, ALUForward, MemForward, PCDecode, WEWriteBack, WE_Execute, WE_Mem, MemR_Execute, Rd_Execute, Rd_Mem, Rd_WriteBack,WB, MemRd, MemWr, WE, ALUop, PCSelection, A, B, RegStore, Stall, kill, Imm12, Offset);
  DecodeStage DUTS2(Clk,InstructionD,BusWWriteBack,ALUForward,MemForward,PCD,WE_W,WE_E,WE_M,MemR_E,Rd_E,Rd_M,Rd_W,WB_D,MemRd_D,MemWr_D,WE_D,ALUop_D,PCSel_D,A_D,B_D,RegStore_D,Stall_D,Kill_D,Imm12_D,Offset_D);

  // PExecute is already enforced in DecodeStage (it gates WE/MemRd/MemWr), so we can choose PExecute = 1 without any harm
  // ID_EX(Clk,Stall,PExecute, WBDecode, ALUopDecode, RegStoreDecode, BDecode, ADecode, Mem_WDecode, Mem_RDecode, WEDecode, RdDecode, RdExecute, WEExecute, Mem_RExecute, Mem_WExecute, AExecute, BExecute, RegStoreExecute, ALUopExecute, WBExecute);
  ID_EX DUTB2(Clk,Stall_D,1'b1,WB_D,ALUop_D,RegStore_D,B_D,A_D,MemWr_D,MemRd_D,WE_D,Rd_Decoded,Rd_E,WE_E,MemR_E,MemW_E,A_E,B_E,RegStore_E,ALUop_E,WB_E);
  
  // ExecutionStage(WEDecode, MemWrDecode, MemRDecode, WBDecode,RdDecode, ALUopDecode,ADecode, BDecode, RegStoreDecode,WE, MemWr, MemR,WB,Rd,RegStore, Result);
  ExecutionStage DUTS3(WE_E,MemW_E,MemR_E,WB_E,Rd_E,ALUop_E,A_E,B_E,RegStore_E,WE_EX,MemWr_EX,MemR_EX,WB_EX,Rd_EX,RegStore_EX,Result_EX);
  
  // EX_Mem(Clk,WEExecute, Mem_RExecute, Mem_WExecute, WBExecute, RdExecute,RegStoreExecute, ResultExecute, WEMemory, Mem_RMemory, Mem_WMemory, WBMemory,RdMemory,RegStoreMemory, ResultMemory);
  EX_Mem DUTB3(Clk,WE_EX,MemR_EX,MemWr_EX,WB_EX,Rd_EX,RegStore_EX,Result_EX,WE_M,MemR_M,MemWr_M,WB_M,Rd_M,RegStore_M,Result_M);
  
  // MemoryStage(clk, WE_EX, MemR_EX, MemWr_EX, WB_EX,Rd_EX,RegStore, Result,DATA, WE,Rd);
  MemoryStage DUTS4(Clk,WE_M,MemR_M,MemWr_M,WB_M,Rd_M,RegStore_M,Result_M,DATA_M,WE_M_out,Rd_M_out);
  
  // MEM_WB(Clk, WEMemory,RdMemory,DataMemory,WEWriteBack,RdWriteBack,DataWriteBack);
  MEM_WB DUTB4(Clk,WE_M_out,Rd_M_out,DATA_M,WE_W,Rd_W,Data_W);

endmodule 

// Module to generate the Clock for the PipelinedProcessor and to run programs on it :)
module run;
	reg Clk;
	
	PipelinedProcessor DUT(Clk);
	
	initial begin
		Clk = 0;
		forever #5 Clk = ~Clk;
	end

	initial begin
		#500 $finish;
	end
endmodule