module Kill(Opcode,killSignal);	
input [4:0] Opcode;
output reg killSignal;	

initial killSignal = 0;
  always @(*) begin
    if(Opcode == 5'b01100 || Opcode == 5'b01101 || Opcode == 5'b01011) killSignal = 1;
    else killSignal = 0; 
  end
endmodule