module alu (
input [31:0] SrcA , SrcB ,
input [2:0] ALUControl ,
output reg [31:0] ALUResult ,
output reg zero 
);

always @(*) begin

case (ALUControl)
      3'b000 : ALUResult = SrcA & SrcB ;
      3'b001 : ALUResult = SrcA | SrcB ;
      3'b010 : ALUResult = SrcA + SrcB ;
      3'b110 : ALUResult = SrcA - SrcB ;
      3'b111 : ALUResult = (SrcA < SrcB) ? 1 : 0 ; 
      default : ALUResult = 32'b0 ;
      endcase 

      if (ALUResult == 32'b0) begin 
          zero = 1 ;
      end else begin
            zero = 0 ;
      end  

    end

endmodule 