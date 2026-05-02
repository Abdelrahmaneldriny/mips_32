module control_unit (
input [5:0] Op , Funct ,
output MemtoReg , MemWrite , ALUSrc , RegDst , RegWrite , Branch ,Jump
output [2:0] ALUControl 

);

wire [1:0] ALUOp ;

main_decoder main_dec (
    .Opcode(Op),
    .Memtoreg(MemtoReg),
    .Memwrite(MemWrite),
    .Branch(Branch),
    .ALUSrc(ALUSrc),
    .RegDst(RegDst),
    .RegWrite(RegWrite),
    .ALUOp(ALUOp)
    .Jump(Jump)
);

alu_decoder alu_dec (
    .Funct(Funct),
    .ALUOp(ALUOp),
    .ALUControl(ALUControl)
);

endmodule