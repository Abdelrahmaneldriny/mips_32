module instruction_mem (
input [31:0] PC ,
output [31:0] Instr

);

reg [31:0] imem [0:63];

initial begin
    
        imem[0]  = 32'h20020005; // addi $2, $0, 5   | $2 = 5
        imem[1]  = 32'h20030007; // addi $3, $0, 7   | $3 = 7
        imem[2]  = 32'h00432020; // add  $4, $2, $3  | $4 = 5 + 7 = 12
        imem[3]  = 32'h00622822; // sub  $5, $3, $2  | $5 = 7 - 5 = 2
        imem[4]  = 32'h00433024; // and  $6, $2, $3  | $6 = 5 & 7 = 5
        imem[5]  = 32'h00443825; // or   $7, $2, $4  | $7 = 5 | 12 = 13
        imem[6]  = 32'h0083402a; // slt  $8, $4, $3  | $8 = (12 < 7)? 0 : 1 -> $8 = 0
        imem[7]  = 32'h0043482a; // slt  $9, $2, $3  | $9 = (5 < 7)? 1 : 0 -> $9 = 1
        
        imem[8]  = 32'hac090064; // sw   $9, 100($0) | Mem[100] = 1
        imem[9]  = 32'h8c0a0064; // lw   $10, 100($0)| $10 = Mem[100] = 1
        
        imem[10] = 32'h11490002; // beq  $10, $9, 2  | Branch to PC = PC+4 + (2*4) -> ???? ???? 13
        
        imem[11] = 32'h00435820; // add  $11, $2, $3 | (Will be skipped)
        imem[12] = 32'h00435822; // sub  $11, $2, $3 | (Will be skipped)
        
        imem[13] = 32'h0800000f; // j    15          | Jump to instruction index 15
        
        imem[14] = 32'h00436020; // add  $12, $2, $3 | (Will be skipped)
        
        imem[15] = 32'hac040068; // sw   $4, 104($0) | Mem[104] = 12
    end

assign Instr = imem[PC[7:2]];

endmodule