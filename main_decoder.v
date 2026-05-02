module main_decoder (
input [5:0] Opcode ,
output reg Memtoreg , Memwrite , Branch , ALUSrc , RegDst , RegWrite , Jump
output reg [1:0] ALUOp
);

always @(*) begin 
Memtoreg = 0 ; Memwrite = 0 ; Branch = 0 ; ALUSrc = 0 ;
 RegDst = 0 ; RegWrite = 0 ; ALUOp = 2'b00 ; Jump = 0;

case (Opcode)
    6'b000000: begin
        Memtoreg = 0 ; Memwrite = 0 ; Branch = 0 ; ALUSrc = 0 ;
         RegDst = 1 ; RegWrite = 1 ; ALUOp = 2'b10 ; //r-type 
    end
    6'b100011: begin
        Memtoreg = 1 ; Memwrite = 0 ; Branch = 0 ; ALUSrc = 1 ;
         RegDst = 0 ; RegWrite = 1 ; ALUOp = 2'b00 ; //lw
    end
    6'b101011: begin
        Memtoreg = 0 ; Memwrite = 1 ; Branch = 0 ; ALUSrc = 1 ;
         RegDst = 0 ; RegWrite = 0 ; ALUOp = 2'b00 ; //sw
    end
    6'b000100: begin
        Memtoreg = 0 ; Memwrite = 0 ; Branch = 1 ; ALUSrc = 0 ;
         RegDst = 0 ; RegWrite = 0 ; ALUOp = 2'b01 ; //beq
         
    end
    6'b001000: begin 
                RegWrite = 1 ; ALUSrc = 1 ;  // addi
               
            end

    6'b000010: begin 
        Jump = 1 ; // jump
    end
endcase 
end

endmodule