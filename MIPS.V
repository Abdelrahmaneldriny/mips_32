module MIPS (
    input clk , rst,
    output [31:0] ALUResult , WD , WD3 ,
    output MemWrite 
    );

    wire [31re:0] pc;             
    wire [31:0] pc_next;        
    wire [31:0] pc_plus4;       
    wire [31:0] pc_branch;      
    wire [31:0] pc_jump;        
    wire [31:0] pc_next_br;

    wire [31:0] Instr;

    wire mem_to_reg;    
    wire branch;        
    wire alu_src;        
    wire reg_dst;        
    wire reg_write;      
    wire jump;           
    wire [2:0] alu_control;

    wire [4:0]  write_reg;     
    wire [31:0] src_a;          
    wire [31:0] src_b;          
    wire [31:0] sign_imm;  

    wire zero ;
    wire pc_src;

    wire [31:0] read_data; 

assign pc_plus4 = pc + 4 ; 
assign pc_src = branch & zero; 
assign pc_next_br = (pc_src) ? pc_branch : pc_plus4; 
assign pc_jump = {pc_plus4[31:28], Instr[25:0], 2'b00}; 
assign pc_next = (jump) ? pc_jump : pc_next_br;

pc  pc1 (
    .clk(clk),
    .rst(rst),
    .PC(pc),
    .PC_next(pc_next)

);

instruction_mem inst_mem (
    .PC(pc),
    .Instr(Instr)

);

assign write_reg = (reg_dst) ? Instr [15:11] :Instr [20:16] ;

register_file rf (
    .clk(clk),
    .WE3(reg_write),
    .A1(Instr[25:21]), 
    .A2(Instr[20:16]), 
    .A3(write_reg),
    .RD1(src_a),
    .RD2(WD),
    .WD3(WD3)

);

control_unit cu (
        .Op(Instr[31:26]),       
        .Funct(Instr[5:0]),     
        .MemtoReg(mem_to_reg),
        .MemWrite(MemWrite),     
        .Branch(branch),
        .ALUSrc(alu_src),
        .RegDst(reg_dst),
        .RegWrite(reg_write),
        .Jump(jump),
        .ALUControl(alu_control)
    );

assign sign_imm = {{16{Instr[15]}},Instr[15:0]}; 

assign pc_branch = pc_plus4 + (sign_imm << 2);

assign src_b = (alu_src) ? sign_imm : WD ;

alu alu1 (
        .SrcA(src_a), 
        .SrcB(src_b), 
        .ALUControl(alu_control), 
        .ALUResult(ALUResult),   
        .zero(zero)
    );

data_mem data_mem1 (
        .clk(clk), 
        .WE(MemWrite), 
        .A(ALUResult),          
        .WD(WD),                 
        .RD(read_data)
    );

assign WD3 = (mem_to_reg) ? read_data : ALUResult;


endmodule 