`timescale 1ns/1ps

module MIPS_tb;

    reg clk, rst;
    wire MemWrite;
    wire [31:0] ALUResult, WD, WD3;
    reg [47:0] instr_name; 

    wire [5:0] opcode = DUT.Instr[31:26];
    wire [5:0] funct  = DUT.Instr[5:0];

    MIPS DUT (
        .clk(clk), 
        .rst(rst),
        .MemWrite(MemWrite), 
        .ALUResult(ALUResult),
        .WD(WD),
        .WD3(WD3)
    );

    initial begin 
        clk = 0; 
        forever #5 clk = ~clk;
    end

    always @(*) begin
        case(opcode)
            6'b000000: begin // R-type
                case(funct)
                    6'b100000: instr_name = "ADD   ";
                    6'b100010: instr_name = "SUB   ";
                    6'b100100: instr_name = "AND   ";
                    6'b100101: instr_name = "OR    ";
                    6'b101010: instr_name = "SLT   ";
                    default:   instr_name = "R-TYPE";
                endcase
            end
            6'b100011: instr_name = "LW    ";
            6'b101011: instr_name = "SW    ";
            6'b000100: instr_name = "BEQ   ";
            6'b001000: instr_name = "ADDI  ";
            6'b000010: instr_name = "JUMP  ";
            default:   instr_name = "UNKNOWN";
        endcase
    end

 
    initial begin
        $display("\n=========================================================================================");
        $display(" Time(ps) | PC   | Instruction | Name   | ALUOut   | MemW | WD(To Mem) | WD3(To Reg)");
        $display("=========================================================================================");
        
        rst = 1; 
        #10; 
        rst = 0; 
        #120; 
        
        $display("=========================================================================================");
        $display("?? SIMULATION COMPLETED");
        $display("=========================================================================================\n");
        $stop;
    end 

    always @(negedge clk) begin
        if (!rst) begin 
            $display(" %8t | %4h | %8h    | %s | %8h |   %b  |  %8h  |  %8h", 
                     $time, DUT.pc, DUT.Instr, instr_name, ALUResult, MemWrite, WD, WD3);
        end
    end

endmodule