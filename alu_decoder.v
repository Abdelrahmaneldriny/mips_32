module alu_decoder (
    input [5:0] Funct,
    input [1:0] ALUOp,
    output reg [2:0] ALUControl
);

    always @(*) begin
        casex ({ALUOp, Funct})
            8'b00_xxxxxx : ALUControl = 3'b010;
            8'bx1_xxxxxx : ALUControl = 3'b110;
            
            8'b1x_100000 : ALUControl = 3'b010;
            8'b1x_100010 : ALUControl = 3'b110;
            8'b1x_100100 : ALUControl = 3'b000;
            8'b1x_100101 : ALUControl = 3'b001;
            8'b1x_101010 : ALUControl = 3'b111;
            
            default      : ALUControl = 3'b000; 
        endcase
    end

endmodule