`timescale 1ns / 1ps

module control_unit_tb;

    reg [5:0] Op, Funct;
    wire MemtoReg, MemWrite, ALUSrc, RegDst, RegWrite, Branch;
    wire [2:0] ALUControl;

    control_unit DUT (
        .Op(Op),
        .Funct(Funct),
        .MemtoReg(MemtoReg),
        .MemWrite(MemWrite),
        .ALUSrc(ALUSrc),
        .RegDst(RegDst),
        .RegWrite(RegWrite),
        .Branch(Branch),
        .ALUControl(ALUControl)
    );

    initial begin
        $display("Time | Opcode | Funct  || RegW | RegD | ALUSrc | Brnc | MemW | Mem2R || ALUCtrl");
        $display("---------------------------------------------------------------------------------");
        $monitor("%0t   | %b | %b ||  %b   |  %b   |   %b    |  %b   |  %b   |   %b   ||   %b", 
                 $time, Op, Funct, RegWrite, RegDst, ALUSrc, Branch, MemWrite, MemtoReg, ALUControl);

        Op = 6'b000000;
        
        Funct = 6'b100000; #10; 
        Funct = 6'b100010; #10; 
        Funct = 6'b100100; #10; 
        Funct = 6'b100101; #10; 
        Funct = 6'b101010; #10; 

        Op = 6'b100011; Funct = 6'bxxxxxx; #10; 
        
        Op = 6'b101011; Funct = 6'b000000; #10;

        Op = 6'b000100; Funct = 6'b111111; #10;

        $stop;
    end

endmodule